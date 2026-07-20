import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balance_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earning_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/repo/customer_balances_repo.dart';

part 'customer_balances_state.dart';

typedef _CustomerListRequest =
    Future<Either<Failure, CustomerBalancesResponseModel>> Function({
      String? query,
      int page,
      int perPage,
    });

class CustomerBalancesCubit extends Cubit<CustomerBalancesState> {
  CustomerBalancesCubit(this._repo) : super(const CustomerBalancesInitial());

  final CustomerBalancesRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = 4;
  static const String defaultEarningsSort = 'desc';

  Timer? _searchDebounce;
  String _query = '';
  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingMore = false;
  final List<CustomerBalanceModel> _customers = [];
  CustomerBalancesTotalsModel? _totals;
  _CustomerListRequest? _activeListRequest;
  String? _statisticsCode;
  int _statisticsPeriod = defaultPeriod;
  String? _statisticsDateFrom;
  String? _statisticsDateTo;

  int _earningsPeriod = defaultPeriod;
  String? _earningsDateFrom;
  String? _earningsDateTo;
  String _earningsSort = defaultEarningsSort;
  int _earningsCurrentPage = 1;
  int _earningsLastPage = 1;
  bool _isLoadingMoreEarnings = false;
  final List<CustomerEarningModel> _earnings = [];

  Future<void> loadCustomerBalances() {
    _activeListRequest = _repo.getCustomerBalances;
    return _loadInitial();
  }

  Future<void> loadCustomerDebtors() {
    _activeListRequest = _repo.getCustomerDebtors;
    return _loadInitial();
  }

  Future<void> loadCustomerCreditors() {
    _activeListRequest = _repo.getCustomerCreditors;
    return _loadInitial();
  }

  Future<void> loadCustomerOverCredit() {
    _activeListRequest = _repo.getCustomerOverCredit;
    return _loadInitial();
  }

  Future<void> loadCustomerEarnings() async {
    _earningsPeriod = defaultPeriod;
    _earningsDateFrom = null;
    _earningsDateTo = null;
    _earningsSort = defaultEarningsSort;
    await _loadEarningsInitial();
  }

  Future<void> changeEarningsPeriod(int period) async {
    _earningsPeriod = period;
    _earningsDateFrom = null;
    _earningsDateTo = null;
    await _loadEarningsInitial();
  }

  Future<void> changeEarningsDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _earningsDateFrom = dateFrom;
    _earningsDateTo = dateTo;
    await _loadEarningsInitial();
  }

  Future<void> changeEarningsSort(String sort) async {
    if (_earningsSort == sort) return;
    _earningsSort = sort;
    await _loadEarningsInitial();
  }

  Future<void> retryCustomerEarnings() => _loadEarningsInitial();

  Future<void> loadMoreEarnings() async {
    if (_isLoadingMoreEarnings) return;
    if (_earningsCurrentPage >= _earningsLastPage) return;
    if (state is! CustomerEarningsSuccess) return;

    _isLoadingMoreEarnings = true;
    final currentState = state as CustomerEarningsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchEarningsPage(page: _earningsCurrentPage + 1, append: true);
    _isLoadingMoreEarnings = false;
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
    if (state is! CustomerBalancesSuccess) return;

    _isLoadingMore = true;
    final currentState = state as CustomerBalancesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchPage(page: _currentPage + 1, append: true);
    _isLoadingMore = false;
  }

  Future<void> loadCustomerStatistics({required String code}) async {
    _statisticsCode = code;
    _statisticsPeriod = defaultPeriod;
    _statisticsDateFrom = null;
    _statisticsDateTo = null;
    await _fetchStatistics();
  }

  Future<void> changeStatisticsPeriod(int period) async {
    _statisticsPeriod = period;
    _statisticsDateFrom = null;
    _statisticsDateTo = null;
    await _fetchStatistics();
  }

  Future<void> changeStatisticsDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _statisticsDateFrom = dateFrom;
    _statisticsDateTo = dateTo;
    await _fetchStatistics();
  }

  Future<void> retryCustomerStatistics() => _fetchStatistics();

  Future<void> _loadInitial() async {
    _currentPage = 1;
    _customers.clear();
    emit(const CustomerBalancesLoading());
    await _fetchPage(page: 1, append: false);
  }

  Future<void> _loadEarningsInitial() async {
    _earningsCurrentPage = 1;
    _earnings.clear();
    emit(const CustomerEarningsLoading());
    await _fetchEarningsPage(page: 1, append: false);
  }

  Future<void> _fetchStatistics() async {
    final code = _statisticsCode;
    if (code == null || code.isEmpty) return;

    emit(const CustomerStatisticsLoading());

    final hasCustomDates =
        _statisticsDateFrom != null &&
        _statisticsDateFrom!.isNotEmpty &&
        _statisticsDateTo != null &&
        _statisticsDateTo!.isNotEmpty;

    final result = await _repo.getCustomerStatistics(
      code: code,
      period: _statisticsPeriod,
      dateFrom: hasCustomDates ? _statisticsDateFrom : null,
      dateTo: hasCustomDates ? _statisticsDateTo : null,
    );

    result.fold(
      (failure) => emit(CustomerStatisticsFailure(failure.message)),
      (statistics) => emit(
        CustomerStatisticsSuccess(
          statistics: statistics,
          period: hasCustomDates ? null : _statisticsPeriod,
          dateFrom: hasCustomDates ? _statisticsDateFrom : null,
          dateTo: hasCustomDates ? _statisticsDateTo : null,
        ),
      ),
    );
  }

  Future<void> _fetchEarningsPage({
    required int page,
    required bool append,
  }) async {
    final hasCustomDates =
        _earningsDateFrom != null &&
        _earningsDateFrom!.isNotEmpty &&
        _earningsDateTo != null &&
        _earningsDateTo!.isNotEmpty;

    final result = await _repo.getCustomerEarnings(
      period: _earningsPeriod,
      dateFrom: hasCustomDates ? _earningsDateFrom : null,
      dateTo: hasCustomDates ? _earningsDateTo : null,
      sort: _earningsSort,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _earnings.isNotEmpty) {
          emit(
            CustomerEarningsSuccess(
              earnings: List.unmodifiable(_earnings),
              period: hasCustomDates ? null : _earningsPeriod,
              dateFrom: hasCustomDates ? _earningsDateFrom : null,
              dateTo: hasCustomDates ? _earningsDateTo : null,
              sort: _earningsSort,
              hasReachedMax: _earningsCurrentPage >= _earningsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerEarningsFailure(failure.message));
      },
      (response) {
        _earningsCurrentPage = response.meta.currentPage;
        _earningsLastPage = response.meta.lastPage;

        if (append) {
          _earnings.addAll(response.data);
        } else {
          _earnings
            ..clear()
            ..addAll(response.data);
        }

        if (_earnings.isEmpty) {
          emit(
            CustomerEarningsEmpty(
              period: hasCustomDates ? null : _earningsPeriod,
              dateFrom: hasCustomDates ? _earningsDateFrom : null,
              dateTo: hasCustomDates ? _earningsDateTo : null,
              sort: _earningsSort,
            ),
          );
          return;
        }

        emit(
          CustomerEarningsSuccess(
            earnings: List.unmodifiable(_earnings),
            period: hasCustomDates ? null : _earningsPeriod,
            dateFrom: hasCustomDates ? _earningsDateFrom : null,
            dateTo: hasCustomDates ? _earningsDateTo : null,
            sort: _earningsSort,
            hasReachedMax: _earningsCurrentPage >= _earningsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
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
        if (append && _customers.isNotEmpty) {
          emit(
            CustomerBalancesSuccess(
              customers: List.unmodifiable(_customers),
              totals: _totals,
              hasReachedMax: _currentPage >= _lastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerBalancesFailure(failure.message));
      },
      (response) {
        _currentPage = response.meta.currentPage;
        _lastPage = response.meta.lastPage;
        _totals = response.totals;

        if (append) {
          _customers.addAll(response.data);
        } else {
          _customers
            ..clear()
            ..addAll(response.data);
        }

        if (_customers.isEmpty) {
          emit(const CustomerBalancesEmpty());
          return;
        }

        emit(
          CustomerBalancesSuccess(
            customers: List.unmodifiable(_customers),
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
