import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balance_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_basic_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earning_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_item_movement_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_detailed_row.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_mode.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_summary_row.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_model.dart';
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
  CustomerBalancesResponseModel? Function()? _cachedListGetter;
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

  int _stagnantPeriod = defaultPeriod;
  String? _stagnantDateFrom;
  String? _stagnantDateTo;
  int _stagnantCurrentPage = 1;
  int _stagnantLastPage = 1;
  bool _isLoadingMoreStagnant = false;
  final List<CustomerBasicModel> _stagnantCustomers = [];

  int _trialBalancePeriod = defaultPeriod;
  String? _trialBalanceDateFrom;
  String? _trialBalanceDateTo;
  int _trialBalanceCurrentPage = 1;
  int _trialBalanceLastPage = 1;
  bool _isLoadingMoreTrialBalance = false;
  final List<CustomerTrialBalanceModel> _trialBalances = [];

  String? _accountMovementCode;
  int _accountMovementPeriod = defaultPeriod;
  String? _accountMovementDateFrom;
  String? _accountMovementDateTo;
  int _accountMovementCurrentPage = 1;
  int _accountMovementLastPage = 1;
  bool _isLoadingMoreAccountMovement = false;
  num _accountMovementOpeningBalance = 0;
  final List<CustomerAccountMovementModel> _accountMovements = [];

  String? _itemMovementCode;
  String? _itemMovementItemCode;
  int _itemMovementPeriod = defaultPeriod;
  String? _itemMovementDateFrom;
  String? _itemMovementDateTo;
  int _itemMovementCurrentPage = 1;
  int _itemMovementLastPage = 1;
  bool _isLoadingMoreItemMovement = false;
  final List<CustomerItemMovementModel> _itemMovements = [];

  String? _lifecycleCustomerCode;
  String? _lifecycleItemCode;
  CustomerLifecycleMode _lifecycleMode = CustomerLifecycleMode.summary;
  int _lifecyclePeriod = defaultPeriod;
  String? _lifecycleDateFrom;
  String? _lifecycleDateTo;
  int _lifecycleCurrentPage = 1;
  int _lifecycleLastPage = 1;
  bool _isLoadingMoreLifecycle = false;
  final List<CustomerLifecycleSummaryRow> _lifecycleSummaryRows = [];
  final List<CustomerLifecycleDetailedRow> _lifecycleDetailedRows = [];

  Future<void> loadCustomerBalances({bool forceRefresh = false}) {
    _activeListRequest = _repo.getCustomerBalances;
    _cachedListGetter = _repo.getCachedCustomerBalances;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadCustomerDebtors({bool forceRefresh = false}) {
    _activeListRequest = _repo.getCustomerDebtors;
    _cachedListGetter = _repo.getCachedCustomerDebtors;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadCustomerCreditors({bool forceRefresh = false}) {
    _activeListRequest = _repo.getCustomerCreditors;
    _cachedListGetter = _repo.getCachedCustomerCreditors;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadCustomerOverCredit({bool forceRefresh = false}) {
    _activeListRequest = _repo.getCustomerOverCredit;
    _cachedListGetter = _repo.getCachedCustomerOverCredit;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadCustomerEarnings({bool forceRefresh = false}) async {
    _earningsPeriod = defaultPeriod;
    _earningsDateFrom = null;
    _earningsDateTo = null;
    _earningsSort = defaultEarningsSort;
    await _loadEarningsInitial(forceRefresh: forceRefresh);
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

  Future<void> retryCustomerEarnings() =>
      _loadEarningsInitial(forceRefresh: true);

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

  Future<void> loadCustomerStagnant({bool forceRefresh = false}) async {
    _stagnantPeriod = defaultPeriod;
    _stagnantDateFrom = null;
    _stagnantDateTo = null;
    await _loadStagnantInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeStagnantPeriod(int period) async {
    _stagnantPeriod = period;
    _stagnantDateFrom = null;
    _stagnantDateTo = null;
    await _loadStagnantInitial();
  }

  Future<void> changeStagnantDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _stagnantDateFrom = dateFrom;
    _stagnantDateTo = dateTo;
    await _loadStagnantInitial();
  }

  Future<void> retryCustomerStagnant() =>
      _loadStagnantInitial(forceRefresh: true);

  Future<void> loadMoreStagnant() async {
    if (_isLoadingMoreStagnant) return;
    if (_stagnantCurrentPage >= _stagnantLastPage) return;
    if (state is! CustomerStagnantSuccess) return;

    _isLoadingMoreStagnant = true;
    final currentState = state as CustomerStagnantSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchStagnantPage(page: _stagnantCurrentPage + 1, append: true);
    _isLoadingMoreStagnant = false;
  }

  Future<void> loadCustomerTrialBalance({bool forceRefresh = false}) async {
    _trialBalancePeriod = defaultPeriod;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial(forceRefresh: forceRefresh);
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

  Future<void> retryCustomerTrialBalance() =>
      _loadTrialBalanceInitial(forceRefresh: true);

  Future<void> loadMoreTrialBalance() async {
    if (_isLoadingMoreTrialBalance) return;
    if (_trialBalanceCurrentPage >= _trialBalanceLastPage) return;
    if (state is! CustomerTrialBalanceSuccess) return;

    _isLoadingMoreTrialBalance = true;
    final currentState = state as CustomerTrialBalanceSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchTrialBalancePage(
      page: _trialBalanceCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreTrialBalance = false;
  }

  Future<void> loadCustomerAccountMovement({required String code}) async {
    _accountMovementCode = code;
    _accountMovementPeriod = defaultPeriod;
    _accountMovementDateFrom = null;
    _accountMovementDateTo = null;
    await _loadAccountMovementInitial();
  }

  Future<void> changeAccountMovementPeriod(int period) async {
    _accountMovementPeriod = period;
    _accountMovementDateFrom = null;
    _accountMovementDateTo = null;
    await _loadAccountMovementInitial();
  }

  Future<void> changeAccountMovementDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _accountMovementDateFrom = dateFrom;
    _accountMovementDateTo = dateTo;
    await _loadAccountMovementInitial();
  }

  Future<void> retryCustomerAccountMovement() => _loadAccountMovementInitial();

  Future<void> loadMoreAccountMovement() async {
    if (_isLoadingMoreAccountMovement) return;
    if (_accountMovementCurrentPage >= _accountMovementLastPage) return;
    if (state is! CustomerAccountMovementSuccess) return;

    _isLoadingMoreAccountMovement = true;
    final currentState = state as CustomerAccountMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchAccountMovementPage(
      page: _accountMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreAccountMovement = false;
  }

  Future<void> loadCustomerItemMovement({
    required String code,
    String? itemCode,
  }) async {
    _itemMovementCode = code;
    _itemMovementItemCode = itemCode;
    _itemMovementPeriod = defaultPeriod;
    _itemMovementDateFrom = null;
    _itemMovementDateTo = null;
    await _loadItemMovementInitial();
  }

  Future<void> changeItemMovementPeriod(int period) async {
    _itemMovementPeriod = period;
    _itemMovementDateFrom = null;
    _itemMovementDateTo = null;
    await _loadItemMovementInitial();
  }

  Future<void> changeItemMovementDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _itemMovementDateFrom = dateFrom;
    _itemMovementDateTo = dateTo;
    await _loadItemMovementInitial();
  }

  Future<void> retryCustomerItemMovement() => _loadItemMovementInitial();

  Future<void> loadMoreItemMovement() async {
    if (_isLoadingMoreItemMovement) return;
    if (_itemMovementCurrentPage >= _itemMovementLastPage) return;
    if (state is! CustomerItemMovementSuccess) return;

    _isLoadingMoreItemMovement = true;
    final currentState = state as CustomerItemMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchItemMovementPage(
      page: _itemMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreItemMovement = false;
  }

  Future<void> loadCustomerLifecycle({
    required String customerCode,
    required String itemCode,
    CustomerLifecycleMode mode = CustomerLifecycleMode.summary,
  }) async {
    _lifecycleCustomerCode = customerCode;
    _lifecycleItemCode = itemCode;
    _lifecycleMode = mode;
    _lifecyclePeriod = defaultPeriod;
    _lifecycleDateFrom = null;
    _lifecycleDateTo = null;
    await _loadLifecycleInitial();
  }

  Future<void> changeLifecycleMode(CustomerLifecycleMode mode) async {
    if (_lifecycleMode == mode) return;
    _lifecycleMode = mode;
    await _loadLifecycleInitial();
  }

  Future<void> changeLifecyclePeriod(int period) async {
    _lifecyclePeriod = period;
    _lifecycleDateFrom = null;
    _lifecycleDateTo = null;
    await _loadLifecycleInitial();
  }

  Future<void> changeLifecycleDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _lifecycleDateFrom = dateFrom;
    _lifecycleDateTo = dateTo;
    await _loadLifecycleInitial();
  }

  Future<void> retryCustomerLifecycle() => _loadLifecycleInitial();

  Future<void> loadMoreLifecycle() async {
    if (_isLoadingMoreLifecycle) return;
    if (_lifecycleCurrentPage >= _lifecycleLastPage) return;
    if (state is! CustomerLifecycleSuccess) return;

    _isLoadingMoreLifecycle = true;
    final currentState = state as CustomerLifecycleSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchLifecyclePage(
      page: _lifecycleCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreLifecycle = false;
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

  Future<void> loadCustomerStatistics({
    required String code,
    bool forceRefresh = false,
  }) async {
    _statisticsCode = code;
    _statisticsPeriod = defaultPeriod;
    _statisticsDateFrom = null;
    _statisticsDateTo = null;
    await _fetchStatistics(forceRefresh: forceRefresh);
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

  Future<void> retryCustomerStatistics() =>
      _fetchStatistics(forceRefresh: true);

  Future<void> _loadInitial({
    bool forceRefresh = false,
    bool revalidateInBackground = false,
  }) async {
    _currentPage = 1;
    _customers.clear();

    final hasSearchQuery = _query.trim().isNotEmpty;
    final cachedGetter = _cachedListGetter;
    if (!forceRefresh && cachedGetter != null && !hasSearchQuery) {
      final cached = cachedGetter();
      if (cached != null) {
        _currentPage = cached.meta.currentPage;
        _lastPage = cached.meta.lastPage;
        _totals = cached.totals;
        _customers.addAll(cached.data);

        if (_customers.isEmpty) {
          emit(const CustomerBalancesEmpty());
        } else {
          emit(
            CustomerBalancesSuccess(
              customers: List.unmodifiable(_customers),
              totals: _totals,
              hasReachedMax: _currentPage >= _lastPage,
              isLoadingMore: false,
            ),
          );
        }

        if (!revalidateInBackground) {
          return;
        }

        await _fetchPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const CustomerBalancesLoading());
    await _fetchPage(page: 1, append: false);
  }

  Future<void> _loadEarningsInitial({bool forceRefresh = false}) async {
    _earningsCurrentPage = 1;
    _earnings.clear();

    final hasCustomDates =
        _earningsDateFrom != null &&
        _earningsDateFrom!.isNotEmpty &&
        _earningsDateTo != null &&
        _earningsDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates &&
        _earningsPeriod == defaultPeriod &&
        _earningsSort == defaultEarningsSort;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedCustomerEarnings();
      if (cached != null) {
        _earningsCurrentPage = cached.meta.currentPage;
        _earningsLastPage = cached.meta.lastPage;
        _earnings.addAll(cached.data);

        if (_earnings.isEmpty) {
          emit(
            CustomerEarningsEmpty(
              period: _earningsPeriod,
              dateFrom: null,
              dateTo: null,
              sort: _earningsSort,
            ),
          );
        } else {
          emit(
            CustomerEarningsSuccess(
              earnings: List.unmodifiable(_earnings),
              period: _earningsPeriod,
              dateFrom: null,
              dateTo: null,
              sort: _earningsSort,
              hasReachedMax: _earningsCurrentPage >= _earningsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchEarningsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const CustomerEarningsLoading());
    await _fetchEarningsPage(page: 1, append: false);
  }

  Future<void> _loadStagnantInitial({bool forceRefresh = false}) async {
    _stagnantCurrentPage = 1;
    _stagnantCustomers.clear();

    final hasCustomDates =
        _stagnantDateFrom != null &&
        _stagnantDateFrom!.isNotEmpty &&
        _stagnantDateTo != null &&
        _stagnantDateTo!.isNotEmpty;
    final canUseCache = !hasCustomDates && _stagnantPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedCustomerStagnant();
      if (cached != null) {
        _stagnantCurrentPage = cached.meta.currentPage;
        _stagnantLastPage = cached.meta.lastPage;
        _stagnantCustomers.addAll(cached.data);

        if (_stagnantCustomers.isEmpty) {
          emit(
            CustomerStagnantEmpty(
              period: _stagnantPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            CustomerStagnantSuccess(
              customers: List.unmodifiable(_stagnantCustomers),
              period: _stagnantPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _stagnantCurrentPage >= _stagnantLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchStagnantPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const CustomerStagnantLoading());
    await _fetchStagnantPage(page: 1, append: false);
  }

  Future<void> _loadTrialBalanceInitial({bool forceRefresh = false}) async {
    _trialBalanceCurrentPage = 1;
    _trialBalances.clear();

    final hasCustomDates =
        _trialBalanceDateFrom != null &&
        _trialBalanceDateFrom!.isNotEmpty &&
        _trialBalanceDateTo != null &&
        _trialBalanceDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _trialBalancePeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedCustomerTrialBalance();
      if (cached != null) {
        _trialBalanceCurrentPage = cached.meta.currentPage;
        _trialBalanceLastPage = cached.meta.lastPage;
        _trialBalances.addAll(cached.data);

        if (_trialBalances.isEmpty) {
          emit(
            CustomerTrialBalanceEmpty(
              period: _trialBalancePeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            CustomerTrialBalanceSuccess(
              items: List.unmodifiable(_trialBalances),
              period: _trialBalancePeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _trialBalanceCurrentPage >= _trialBalanceLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchTrialBalancePage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const CustomerTrialBalanceLoading());
    await _fetchTrialBalancePage(page: 1, append: false);
  }

  Future<void> _loadAccountMovementInitial() async {
    _accountMovementCurrentPage = 1;
    _accountMovementOpeningBalance = 0;
    _accountMovements.clear();
    emit(const CustomerAccountMovementLoading());
    await _fetchAccountMovementPage(page: 1, append: false);
  }

  Future<void> _loadItemMovementInitial() async {
    _itemMovementCurrentPage = 1;
    _itemMovements.clear();
    emit(const CustomerItemMovementLoading());
    await _fetchItemMovementPage(page: 1, append: false);
  }

  Future<void> _loadLifecycleInitial() async {
    _lifecycleCurrentPage = 1;
    _lifecycleSummaryRows.clear();
    _lifecycleDetailedRows.clear();
    emit(const CustomerLifecycleLoading());
    await _fetchLifecyclePage(page: 1, append: false);
  }

  Future<void> _fetchStatistics({bool forceRefresh = false}) async {
    final code = _statisticsCode;
    if (code == null || code.isEmpty) return;

    final hasCustomDates =
        _statisticsDateFrom != null &&
        _statisticsDateFrom!.isNotEmpty &&
        _statisticsDateTo != null &&
        _statisticsDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _statisticsPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedCustomerStatistics(code);
      if (cached != null) {
        emit(
          CustomerStatisticsSuccess(
            statistics: cached,
            period: _statisticsPeriod,
            dateFrom: null,
            dateTo: null,
          ),
        );
        return;
      }
    }

    emit(const CustomerStatisticsLoading());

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
    bool keepCurrentOnFailure = false,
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
        if (keepCurrentOnFailure &&
            (state is CustomerEarningsSuccess ||
                state is CustomerEarningsEmpty)) {
          return;
        }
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

  Future<void> _fetchStagnantPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _stagnantDateFrom != null &&
        _stagnantDateFrom!.isNotEmpty &&
        _stagnantDateTo != null &&
        _stagnantDateTo!.isNotEmpty;

    final result = await _repo.getCustomerStagnant(
      period: _stagnantPeriod,
      dateFrom: hasCustomDates ? _stagnantDateFrom : null,
      dateTo: hasCustomDates ? _stagnantDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is CustomerStagnantSuccess ||
                state is CustomerStagnantEmpty)) {
          return;
        }
        if (append && _stagnantCustomers.isNotEmpty) {
          emit(
            CustomerStagnantSuccess(
              customers: List.unmodifiable(_stagnantCustomers),
              period: hasCustomDates ? null : _stagnantPeriod,
              dateFrom: hasCustomDates ? _stagnantDateFrom : null,
              dateTo: hasCustomDates ? _stagnantDateTo : null,
              hasReachedMax: _stagnantCurrentPage >= _stagnantLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerStagnantFailure(failure.message));
      },
      (response) {
        _stagnantCurrentPage = response.meta.currentPage;
        _stagnantLastPage = response.meta.lastPage;

        if (append) {
          _stagnantCustomers.addAll(response.data);
        } else {
          _stagnantCustomers
            ..clear()
            ..addAll(response.data);
        }

        if (_stagnantCustomers.isEmpty) {
          emit(
            CustomerStagnantEmpty(
              period: hasCustomDates ? null : _stagnantPeriod,
              dateFrom: hasCustomDates ? _stagnantDateFrom : null,
              dateTo: hasCustomDates ? _stagnantDateTo : null,
            ),
          );
          return;
        }

        emit(
          CustomerStagnantSuccess(
            customers: List.unmodifiable(_stagnantCustomers),
            period: hasCustomDates ? null : _stagnantPeriod,
            dateFrom: hasCustomDates ? _stagnantDateFrom : null,
            dateTo: hasCustomDates ? _stagnantDateTo : null,
            hasReachedMax: _stagnantCurrentPage >= _stagnantLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchTrialBalancePage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _trialBalanceDateFrom != null &&
        _trialBalanceDateFrom!.isNotEmpty &&
        _trialBalanceDateTo != null &&
        _trialBalanceDateTo!.isNotEmpty;

    final result = await _repo.getCustomerTrialBalance(
      period: _trialBalancePeriod,
      dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
      dateTo: hasCustomDates ? _trialBalanceDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is CustomerTrialBalanceSuccess ||
                state is CustomerTrialBalanceEmpty)) {
          return;
        }
        if (append && _trialBalances.isNotEmpty) {
          emit(
            CustomerTrialBalanceSuccess(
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
        emit(CustomerTrialBalanceFailure(failure.message));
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
            CustomerTrialBalanceEmpty(
              period: hasCustomDates ? null : _trialBalancePeriod,
              dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
              dateTo: hasCustomDates ? _trialBalanceDateTo : null,
            ),
          );
          return;
        }

        emit(
          CustomerTrialBalanceSuccess(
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

  Future<void> _fetchAccountMovementPage({
    required int page,
    required bool append,
  }) async {
    final code = _accountMovementCode;
    if (code == null || code.isEmpty) return;

    final hasCustomDates =
        _accountMovementDateFrom != null &&
        _accountMovementDateFrom!.isNotEmpty &&
        _accountMovementDateTo != null &&
        _accountMovementDateTo!.isNotEmpty;

    final result = await _repo.getCustomerAccountMovement(
      code: code,
      period: _accountMovementPeriod,
      dateFrom: hasCustomDates ? _accountMovementDateFrom : null,
      dateTo: hasCustomDates ? _accountMovementDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _accountMovements.isNotEmpty) {
          emit(
            CustomerAccountMovementSuccess(
              movements: List.unmodifiable(_accountMovements),
              openingBalance: _accountMovementOpeningBalance,
              period: hasCustomDates ? null : _accountMovementPeriod,
              dateFrom: hasCustomDates ? _accountMovementDateFrom : null,
              dateTo: hasCustomDates ? _accountMovementDateTo : null,
              hasReachedMax:
                  _accountMovementCurrentPage >= _accountMovementLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerAccountMovementFailure(failure.message));
      },
      (response) {
        _accountMovementCurrentPage = response.meta.currentPage;
        _accountMovementLastPage = response.meta.lastPage;
        _accountMovementOpeningBalance = response.openingBalance;

        if (append) {
          _accountMovements.addAll(response.data);
        } else {
          _accountMovements
            ..clear()
            ..addAll(response.data);
        }

        if (_accountMovements.isEmpty) {
          emit(
            CustomerAccountMovementEmpty(
              openingBalance: _accountMovementOpeningBalance,
              period: hasCustomDates ? null : _accountMovementPeriod,
              dateFrom: hasCustomDates ? _accountMovementDateFrom : null,
              dateTo: hasCustomDates ? _accountMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          CustomerAccountMovementSuccess(
            movements: List.unmodifiable(_accountMovements),
            openingBalance: _accountMovementOpeningBalance,
            period: hasCustomDates ? null : _accountMovementPeriod,
            dateFrom: hasCustomDates ? _accountMovementDateFrom : null,
            dateTo: hasCustomDates ? _accountMovementDateTo : null,
            hasReachedMax:
                _accountMovementCurrentPage >= _accountMovementLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchItemMovementPage({
    required int page,
    required bool append,
  }) async {
    final code = _itemMovementCode;
    if (code == null || code.isEmpty) return;

    final hasCustomDates =
        _itemMovementDateFrom != null &&
        _itemMovementDateFrom!.isNotEmpty &&
        _itemMovementDateTo != null &&
        _itemMovementDateTo!.isNotEmpty;

    final result = _itemMovementItemCode == null ||
            _itemMovementItemCode!.isEmpty
        ? await _repo.getCustomerItemMovement(
            code: code,
            period: _itemMovementPeriod,
            dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
            dateTo: hasCustomDates ? _itemMovementDateTo : null,
            page: page,
            perPage: _perPage,
          )
        : await _repo.getCustomerItemMovementByItem(
            code: code,
            itemCode: _itemMovementItemCode!,
            period: _itemMovementPeriod,
            dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
            dateTo: hasCustomDates ? _itemMovementDateTo : null,
            page: page,
            perPage: _perPage,
          );

    result.fold(
      (failure) {
        if (append && _itemMovements.isNotEmpty) {
          emit(
            CustomerItemMovementSuccess(
              movements: List.unmodifiable(_itemMovements),
              period: hasCustomDates ? null : _itemMovementPeriod,
              dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemMovementDateTo : null,
              hasReachedMax: _itemMovementCurrentPage >= _itemMovementLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerItemMovementFailure(failure.message));
      },
      (response) {
        _itemMovementCurrentPage = response.meta.currentPage;
        _itemMovementLastPage = response.meta.lastPage;

        if (append) {
          _itemMovements.addAll(response.data);
        } else {
          _itemMovements
            ..clear()
            ..addAll(response.data);
        }

        if (_itemMovements.isEmpty) {
          emit(
            CustomerItemMovementEmpty(
              period: hasCustomDates ? null : _itemMovementPeriod,
              dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          CustomerItemMovementSuccess(
            movements: List.unmodifiable(_itemMovements),
            period: hasCustomDates ? null : _itemMovementPeriod,
            dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
            dateTo: hasCustomDates ? _itemMovementDateTo : null,
            hasReachedMax: _itemMovementCurrentPage >= _itemMovementLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchLifecyclePage({
    required int page,
    required bool append,
  }) async {
    final customerCode = _lifecycleCustomerCode;
    final itemCode = _lifecycleItemCode;
    if (customerCode == null ||
        customerCode.isEmpty ||
        itemCode == null ||
        itemCode.isEmpty) {
      return;
    }

    final hasCustomDates =
        _lifecycleDateFrom != null &&
        _lifecycleDateFrom!.isNotEmpty &&
        _lifecycleDateTo != null &&
        _lifecycleDateTo!.isNotEmpty;

    final result = await _repo.getCustomerLifecycle(
      customerCode: customerCode,
      itemCode: itemCode,
      mode: _lifecycleMode,
      period: _lifecyclePeriod,
      dateFrom: hasCustomDates ? _lifecycleDateFrom : null,
      dateTo: hasCustomDates ? _lifecycleDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        final hasData =
            _lifecycleSummaryRows.isNotEmpty ||
            _lifecycleDetailedRows.isNotEmpty;
        if (append && hasData) {
          emit(
            CustomerLifecycleSuccess(
              mode: _lifecycleMode,
              summaryRows: List.unmodifiable(_lifecycleSummaryRows),
              detailedRows: List.unmodifiable(_lifecycleDetailedRows),
              period: hasCustomDates ? null : _lifecyclePeriod,
              dateFrom: hasCustomDates ? _lifecycleDateFrom : null,
              dateTo: hasCustomDates ? _lifecycleDateTo : null,
              hasReachedMax: _lifecycleCurrentPage >= _lifecycleLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(CustomerLifecycleFailure(failure.message));
      },
      (response) {
        _lifecycleCurrentPage = response.meta.currentPage;
        _lifecycleLastPage = response.meta.lastPage;

        if (append) {
          _lifecycleSummaryRows.addAll(response.summaryRows);
          _lifecycleDetailedRows.addAll(response.detailedRows);
        } else {
          _lifecycleSummaryRows
            ..clear()
            ..addAll(response.summaryRows);
          _lifecycleDetailedRows
            ..clear()
            ..addAll(response.detailedRows);
        }

        final isEmpty =
            _lifecycleSummaryRows.isEmpty && _lifecycleDetailedRows.isEmpty;
        if (isEmpty) {
          emit(
            CustomerLifecycleEmpty(
              mode: _lifecycleMode,
              period: hasCustomDates ? null : _lifecyclePeriod,
              dateFrom: hasCustomDates ? _lifecycleDateFrom : null,
              dateTo: hasCustomDates ? _lifecycleDateTo : null,
            ),
          );
          return;
        }

        emit(
          CustomerLifecycleSuccess(
            mode: _lifecycleMode,
            summaryRows: List.unmodifiable(_lifecycleSummaryRows),
            detailedRows: List.unmodifiable(_lifecycleDetailedRows),
            period: hasCustomDates ? null : _lifecyclePeriod,
            dateFrom: hasCustomDates ? _lifecycleDateFrom : null,
            dateTo: hasCustomDates ? _lifecycleDateTo : null,
            hasReachedMax: _lifecycleCurrentPage >= _lifecycleLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final request = _activeListRequest;
    if (request == null) return;

    final result = await request(
      query: _query.isEmpty ? null : _query,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is CustomerBalancesSuccess ||
                state is CustomerBalancesEmpty)) {
          return;
        }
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
