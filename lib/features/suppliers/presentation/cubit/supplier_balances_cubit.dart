import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balance_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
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

  Timer? _searchDebounce;
  String _query = '';
  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingMore = false;
  final List<SupplierBalanceModel> _suppliers = [];
  SupplierBalancesTotalsModel? _totals;
  _SupplierListRequest? _activeListRequest;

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

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
