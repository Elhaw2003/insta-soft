import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_account_movement_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balance_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_item_movement_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_detailed_row.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_mode.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_summary_row.dart';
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
  SupplierBalancesResponseModel? Function()? _cachedListGetter;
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

  String? _accountMovementCode;
  int _accountMovementPeriod = defaultPeriod;
  String? _accountMovementDateFrom;
  String? _accountMovementDateTo;
  int _accountMovementCurrentPage = 1;
  int _accountMovementLastPage = 1;
  bool _isLoadingMoreAccountMovement = false;
  num _accountMovementOpeningBalance = 0;
  final List<SupplierAccountMovementModel> _accountMovements = [];

  String? _itemMovementCode;
  String? _itemMovementItemCode;
  int _itemMovementPeriod = defaultPeriod;
  String? _itemMovementDateFrom;
  String? _itemMovementDateTo;
  int _itemMovementCurrentPage = 1;
  int _itemMovementLastPage = 1;
  bool _isLoadingMoreItemMovement = false;
  final List<SupplierItemMovementModel> _itemMovements = [];

  String? _lifecycleSupplierCode;
  String? _lifecycleItemCode;
  SupplierLifecycleMode _lifecycleMode = SupplierLifecycleMode.summary;
  int _lifecyclePeriod = defaultPeriod;
  String? _lifecycleDateFrom;
  String? _lifecycleDateTo;
  int _lifecycleCurrentPage = 1;
  int _lifecycleLastPage = 1;
  bool _isLoadingMoreLifecycle = false;
  final List<SupplierLifecycleSummaryRow> _lifecycleSummaryRows = [];
  final List<SupplierLifecycleDetailedRow> _lifecycleDetailedRows = [];

  Future<void> loadSupplierBalances({bool forceRefresh = false}) {
    _activeListRequest = _repo.getSupplierBalances;
    _cachedListGetter = _repo.getCachedSupplierBalances;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadSupplierDebtors({bool forceRefresh = false}) {
    _activeListRequest = _repo.getSupplierDebtors;
    _cachedListGetter = _repo.getCachedSupplierDebtors;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadSupplierCreditors({bool forceRefresh = false}) {
    _activeListRequest = _repo.getSupplierCreditors;
    _cachedListGetter = _repo.getCachedSupplierCreditors;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadSupplierOverCredit({bool forceRefresh = false}) {
    _activeListRequest = _repo.getSupplierOverCredit;
    _cachedListGetter = _repo.getCachedSupplierOverCredit;
    return _loadInitial(
      forceRefresh: forceRefresh,
      revalidateInBackground: true,
    );
  }

  Future<void> loadSupplierTrialBalance({bool forceRefresh = false}) async {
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

  Future<void> retrySupplierTrialBalance() =>
      _loadTrialBalanceInitial(forceRefresh: true);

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

  Future<void> loadSupplierAccountMovement({required String code}) async {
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

  Future<void> retrySupplierAccountMovement() => _loadAccountMovementInitial();

  Future<void> loadMoreAccountMovement() async {
    if (_isLoadingMoreAccountMovement) return;
    if (_accountMovementCurrentPage >= _accountMovementLastPage) return;
    if (state is! SupplierAccountMovementSuccess) return;

    _isLoadingMoreAccountMovement = true;
    final currentState = state as SupplierAccountMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchAccountMovementPage(
      page: _accountMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreAccountMovement = false;
  }

  Future<void> loadSupplierItemMovement({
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

  Future<void> retrySupplierItemMovement() => _loadItemMovementInitial();

  Future<void> loadMoreItemMovement() async {
    if (_isLoadingMoreItemMovement) return;
    if (_itemMovementCurrentPage >= _itemMovementLastPage) return;
    if (state is! SupplierItemMovementSuccess) return;

    _isLoadingMoreItemMovement = true;
    final currentState = state as SupplierItemMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchItemMovementPage(
      page: _itemMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreItemMovement = false;
  }

  Future<void> loadSupplierLifecycle({
    required String supplierCode,
    required String itemCode,
    SupplierLifecycleMode mode = SupplierLifecycleMode.summary,
  }) async {
    _lifecycleSupplierCode = supplierCode;
    _lifecycleItemCode = itemCode;
    _lifecycleMode = mode;
    _lifecyclePeriod = defaultPeriod;
    _lifecycleDateFrom = null;
    _lifecycleDateTo = null;
    await _loadLifecycleInitial();
  }

  Future<void> changeLifecycleMode(SupplierLifecycleMode mode) async {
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

  Future<void> retrySupplierLifecycle() => _loadLifecycleInitial();

  Future<void> loadMoreLifecycle() async {
    if (_isLoadingMoreLifecycle) return;
    if (_lifecycleCurrentPage >= _lifecycleLastPage) return;
    if (state is! SupplierLifecycleSuccess) return;

    _isLoadingMoreLifecycle = true;
    final currentState = state as SupplierLifecycleSuccess;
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
    if (state is! SupplierBalancesSuccess) return;

    _isLoadingMore = true;
    final currentState = state as SupplierBalancesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchPage(page: _currentPage + 1, append: true);
    _isLoadingMore = false;
  }

  Future<void> _loadInitial({
    bool forceRefresh = false,
    bool revalidateInBackground = false,
  }) async {
    _currentPage = 1;
    _suppliers.clear();

    final hasSearchQuery = _query.trim().isNotEmpty;
    final cachedGetter = _cachedListGetter;
    if (!forceRefresh && cachedGetter != null && !hasSearchQuery) {
      final cached = cachedGetter();
      if (cached != null) {
        _currentPage = cached.meta.currentPage;
        _lastPage = cached.meta.lastPage;
        _totals = cached.totals;
        _suppliers.addAll(cached.data);

        if (_suppliers.isEmpty) {
          emit(const SupplierBalancesEmpty());
        } else {
          emit(
            SupplierBalancesSuccess(
              suppliers: List.unmodifiable(_suppliers),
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

    emit(const SupplierBalancesLoading());
    await _fetchPage(page: 1, append: false);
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
      final cached = _repo.getCachedSupplierTrialBalance();
      if (cached != null) {
        _trialBalanceCurrentPage = cached.meta.currentPage;
        _trialBalanceLastPage = cached.meta.lastPage;
        _trialBalances.addAll(cached.data);

        if (_trialBalances.isEmpty) {
          emit(
            SupplierTrialBalanceEmpty(
              period: _trialBalancePeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SupplierTrialBalanceSuccess(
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

    emit(const SupplierTrialBalanceLoading());
    await _fetchTrialBalancePage(page: 1, append: false);
  }

  Future<void> _loadAccountMovementInitial() async {
    _accountMovementCurrentPage = 1;
    _accountMovementOpeningBalance = 0;
    _accountMovements.clear();
    emit(const SupplierAccountMovementLoading());
    await _fetchAccountMovementPage(page: 1, append: false);
  }

  Future<void> _loadItemMovementInitial() async {
    _itemMovementCurrentPage = 1;
    _itemMovements.clear();
    emit(const SupplierItemMovementLoading());
    await _fetchItemMovementPage(page: 1, append: false);
  }

  Future<void> _loadLifecycleInitial() async {
    _lifecycleCurrentPage = 1;
    _lifecycleSummaryRows.clear();
    _lifecycleDetailedRows.clear();
    emit(const SupplierLifecycleLoading());
    await _fetchLifecyclePage(page: 1, append: false);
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
            (state is SupplierBalancesSuccess ||
                state is SupplierBalancesEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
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
        if (keepCurrentOnFailure &&
            (state is SupplierTrialBalanceSuccess ||
                state is SupplierTrialBalanceEmpty)) {
          return;
        }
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

    final result = await _repo.getSupplierAccountMovement(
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
            SupplierAccountMovementSuccess(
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
        emit(SupplierAccountMovementFailure(failure.message));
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
            SupplierAccountMovementEmpty(
              openingBalance: _accountMovementOpeningBalance,
              period: hasCustomDates ? null : _accountMovementPeriod,
              dateFrom: hasCustomDates ? _accountMovementDateFrom : null,
              dateTo: hasCustomDates ? _accountMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          SupplierAccountMovementSuccess(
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

    final result =
        _itemMovementItemCode == null || _itemMovementItemCode!.isEmpty
        ? await _repo.getSupplierItemMovement(
            code: code,
            period: _itemMovementPeriod,
            dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
            dateTo: hasCustomDates ? _itemMovementDateTo : null,
            page: page,
            perPage: _perPage,
          )
        : await _repo.getSupplierItemMovementByItem(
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
            SupplierItemMovementSuccess(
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
        emit(SupplierItemMovementFailure(failure.message));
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
            SupplierItemMovementEmpty(
              period: hasCustomDates ? null : _itemMovementPeriod,
              dateFrom: hasCustomDates ? _itemMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          SupplierItemMovementSuccess(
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
    final supplierCode = _lifecycleSupplierCode;
    final itemCode = _lifecycleItemCode;
    if (supplierCode == null ||
        supplierCode.isEmpty ||
        itemCode == null ||
        itemCode.isEmpty) {
      return;
    }

    final hasCustomDates =
        _lifecycleDateFrom != null &&
        _lifecycleDateFrom!.isNotEmpty &&
        _lifecycleDateTo != null &&
        _lifecycleDateTo!.isNotEmpty;

    final result = await _repo.getSupplierLifecycle(
      supplierCode: supplierCode,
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
        if (append &&
            (_lifecycleSummaryRows.isNotEmpty ||
                _lifecycleDetailedRows.isNotEmpty)) {
          emit(
            SupplierLifecycleSuccess(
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
        emit(SupplierLifecycleFailure(failure.message));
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
            SupplierLifecycleEmpty(
              mode: _lifecycleMode,
              period: hasCustomDates ? null : _lifecyclePeriod,
              dateFrom: hasCustomDates ? _lifecycleDateFrom : null,
              dateTo: hasCustomDates ? _lifecycleDateTo : null,
            ),
          );
          return;
        }

        emit(
          SupplierLifecycleSuccess(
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

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
