import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balance_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_trial_balance_model.dart';
import 'package:insta_soft_app/features/suppliers/data/repo/supplier_balances_repo.dart';

part 'supplier_balances_state.dart';

typedef _SupplierListRequest =
    Future<Either<Failure, SupplierBalancesResponseModel>> Function({
      String? query,
      int page,
      int perPage,
    });

class SupplierBalancesCubit extends Cubit<SupplierBalancesState> {
  SupplierBalancesCubit(this._repo) : super(const SupplierBalancesInitial());

  final SupplierBalancesRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = CustomerPeriodHelper.defaultPeriod;

  Timer? _searchDebounce;
  String _query = '';
  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingMore = false;
  final List<SupplierBalanceModel> _suppliers = [];
  SupplierBalancesTotalsModel? _totals;
  _SupplierListRequest? _activeListRequest;

  int _trialBalancePeriod = defaultPeriod;
  String? _trialBalanceDateFrom;
  String? _trialBalanceDateTo;
  int _trialBalanceCurrentPage = 1;
  int _trialBalanceLastPage = 1;
  bool _isLoadingMoreTrialBalance = false;
  final List<SupplierTrialBalanceModel> _trialBalances = [];

  Future<void> loadSupplierBalances() {
    _activeListRequest = _repo.getSupplierBalances;
    return _loadInitial();
  }

  Future<void> loadSupplierDebtors() {
    _activeListRequest = _repo.getSupplierDebtors;
    return _loadInitial();
  }

  Future<void> loadSupplierCreditors() {
    _activeListRequest = _repo.getSupplierCreditors;
    return _loadInitial();
  }

  Future<void> loadSupplierOverCredit() {
    _activeListRequest = _repo.getSupplierOverCredit;
    return _loadInitial();
  }

  Future<void> loadSupplierTrialBalance() async {
    _trialBalancePeriod = defaultPeriod;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial();
  }

  Future<void> changeTrialBalancePeriod(int period) async {
    _trialBalancePeriod = period;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial();
  }

  Future<void> changeTrialBalanceDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _trialBalanceDateFrom = dateFrom;
    _trialBalanceDateTo = dateTo;
    await _loadTrialBalanceInitial();
  }

  Future<void> retrySupplierTrialBalance() => _loadTrialBalanceInitial();

  Future<void> loadMoreTrialBalance() async {
    if (_isLoadingMoreTrialBalance) return;
    if (_trialBalanceCurrentPage >= _trialBalanceLastPage) return;
    if (state is! SupplierTrialBalanceSuccess) return;

    _isLoadingMoreTrialBalance = true;
    final currentState = state as SupplierTrialBalanceSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchTrialBalancePage(
      page: _trialBalanceCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreTrialBalance = false;
  }

  void onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(AppDurations.searchDebounce, () {
      _query = value.trim();
      _loadInitial();
    });
  }

  void clearSearch() {
    _searchDebounce?.cancel();
    _query = '';
    _loadInitial();
  }

  Future<void> loadMore() async {
    if (_isLoadingMore) return;
    if (_currentPage >= _lastPage) return;
    if (state is! SupplierBalancesSuccess) return;

    _isLoadingMore = true;
    final currentState = state as SupplierBalancesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchPage(page: _currentPage + 1, append: true);
    _isLoadingMore = false;
  }

  Future<void> _loadInitial() async {
    _currentPage = 1;
    _suppliers.clear();
    emit(const SupplierBalancesLoading());
    await _fetchPage(page: 1, append: false);
  }

  Future<void> _loadTrialBalanceInitial() async {
    _trialBalanceCurrentPage = 1;
    _trialBalances.clear();
    emit(const SupplierTrialBalanceLoading());
    await _fetchTrialBalancePage(page: 1, append: false);
  }

  Future<void> _fetchPage({required int page, required bool append}) async {
    final request = _activeListRequest;
    if (request == null) return;

    final result = await request(
      query: _query.isEmpty ? null : _query,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _suppliers.isNotEmpty) {
          emit(
            SupplierBalancesSuccess(
              suppliers: List.unmodifiable(_suppliers),
              totals: _totals,
              hasReachedMax: _currentPage >= _lastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(SupplierBalancesFailure(failure.message));
      },
      (response) {
        _currentPage = response.meta.currentPage;
        _lastPage = response.meta.lastPage;
        _totals = response.totals;

        if (append) {
          _suppliers.addAll(response.data);
        } else {
          _suppliers
            ..clear()
            ..addAll(response.data);
        }

        if (_suppliers.isEmpty) {
          emit(const SupplierBalancesEmpty());
          return;
        }

        emit(
          SupplierBalancesSuccess(
            suppliers: List.unmodifiable(_suppliers),
            totals: _totals,
            hasReachedMax: _currentPage >= _lastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchTrialBalancePage({
    required int page,
    required bool append,
  }) async {
    final hasCustomDates =
        _trialBalanceDateFrom != null &&
        _trialBalanceDateFrom!.isNotEmpty &&
        _trialBalanceDateTo != null &&
        _trialBalanceDateTo!.isNotEmpty;

    final result = await _repo.getSupplierTrialBalance(
      period: _trialBalancePeriod,
      dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
      dateTo: hasCustomDates ? _trialBalanceDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _trialBalances.isNotEmpty) {
          emit(
            SupplierTrialBalanceSuccess(
              items: List.unmodifiable(_trialBalances),
              period: hasCustomDates ? null : _trialBalancePeriod,
              dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
              dateTo: hasCustomDates ? _trialBalanceDateTo : null,
              hasReachedMax:
                  _trialBalanceCurrentPage >= _trialBalanceLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(SupplierTrialBalanceFailure(failure.message));
      },
      (response) {
        _trialBalanceCurrentPage = response.meta.currentPage;
        _trialBalanceLastPage = response.meta.lastPage;

        if (append) {
          _trialBalances.addAll(response.data);
        } else {
          _trialBalances
            ..clear()
            ..addAll(response.data);
        }

        if (_trialBalances.isEmpty) {
          emit(
            SupplierTrialBalanceEmpty(
              period: hasCustomDates ? null : _trialBalancePeriod,
              dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
              dateTo: hasCustomDates ? _trialBalanceDateTo : null,
            ),
          );
          return;
        }

        emit(
          SupplierTrialBalanceSuccess(
            items: List.unmodifiable(_trialBalances),
            period: hasCustomDates ? null : _trialBalancePeriod,
            dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
            dateTo: hasCustomDates ? _trialBalanceDateTo : null,
            hasReachedMax: _trialBalanceCurrentPage >= _trialBalanceLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
