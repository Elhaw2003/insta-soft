import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';
import 'package:insta_soft_app/features/stores/data/repo/stores_repo.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';

part 'stores_state.dart';

class StoresCubit extends Cubit<StoresState> {
  StoresCubit(this._repo) : super(const StoresInitial());

  final StoresRepo _repo;

  static const int _perPage = 25;

  // ─── Inventory Count state ───────────────────────────────────────────────
  List<StockStoreModel> _stores = const [];
  String? _selectedStoreCode;
  InventoryReportType _reportType = InventoryReportType.detailed;
  InventoryUnit _unit = InventoryUnit.small;
  bool _includeZero = false;
  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingMore = false;
  final List<InventoryItemModel> _items = [];

  // ─── Inventory Cost state ────────────────────────────────────────────────
  List<StockStoreModel> _costStores = const [];
  String? _costSelectedStoreCode;
  InventoryReportType _costReportType = InventoryReportType.detailed;
  InventoryUnit _costUnit = InventoryUnit.small;
  bool _costIncludeZero = false;
  int _costCurrentPage = 1;
  int _costLastPage = 1;
  bool _isCostLoadingMore = false;
  final List<InventoryCostItemModel> _costItems = [];
  String _costSum = '';

  // ─── Inventory Count ─────────────────────────────────────────────────────

  Future<void> loadStores() async {
    emit(
      StoreInventoryLoading(
        stores: const [],
        selectedStoreCode: null,
        reportType: _reportType,
        unit: _unit,
        includeZero: _includeZero,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreInventoryFailure(
            stores: const [],
            selectedStoreCode: null,
            reportType: _reportType,
            unit: _unit,
            includeZero: _includeZero,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _stores = List.unmodifiable(response.data);
        _selectedStoreCode =
            _stores.isNotEmpty ? _stores.first.code : null;

        if (_selectedStoreCode == null) {
          emit(_inventoryFilterState());
          return;
        }

        await submitInventoryReport();
      },
    );
  }

  void selectStore(String? code) {
    _selectedStoreCode = code;
    emit(_inventoryFilterState());
  }

  void changeReportType(InventoryReportType type) {
    _reportType = type;
    final s = state;
    if (s is StoreInventorySuccess) {
      emit(s.copyWithSuccess(reportType: type));
    } else {
      emit(_inventoryFilterState());
    }
  }

  void changeUnit(InventoryUnit unit) {
    _unit = unit;
    final s = state;
    if (s is StoreInventorySuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_inventoryFilterState());
    }
  }

  void changeIncludeZero(bool value) {
    _includeZero = value;
    final s = state;
    if (s is StoreInventorySuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_inventoryFilterState());
    }
  }

  Future<void> submitInventoryReport() async {
    if (_selectedStoreCode == null || _selectedStoreCode!.isEmpty) {
      emit(
        StoreInventoryFailure(
          stores: _stores,
          selectedStoreCode: _selectedStoreCode,
          reportType: _reportType,
          unit: _unit,
          includeZero: _includeZero,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _currentPage = 1;
    _items.clear();
    emit(
      StoreInventoryLoading(
        stores: _stores,
        selectedStoreCode: _selectedStoreCode,
        reportType: _reportType,
        unit: _unit,
        includeZero: _includeZero,
      ),
    );

    await _fetchInventoryPage(page: 1, append: false);
  }

  Future<void> retryInventoryReport() => submitInventoryReport();

  Future<void> loadMoreInventory() async {
    if (_isLoadingMore) return;
    if (_currentPage >= _lastPage) return;
    final s = state;
    if (s is! StoreInventorySuccess) return;

    _isLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchInventoryPage(page: _currentPage + 1, append: true);
    _isLoadingMore = false;
  }

  Future<void> _fetchInventoryPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getInventoryCount(
      storeCode: _selectedStoreCode!,
      unit: _unit.apiValue,
      includeZero: _includeZero,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _items.isNotEmpty) {
          emit(
            StoreInventorySuccess(
              stores: _stores,
              selectedStoreCode: _selectedStoreCode,
              reportType: _reportType,
              unit: _unit,
              includeZero: _includeZero,
              items: List.unmodifiable(_items),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreInventoryFailure(
            stores: _stores,
            selectedStoreCode: _selectedStoreCode,
            reportType: _reportType,
            unit: _unit,
            includeZero: _includeZero,
            message: failure.message,
          ),
        );
      },
      (response) {
        _currentPage = response.meta.currentPage;
        _lastPage = response.meta.lastPage;

        if (append) {
          _items.addAll(response.data);
        } else {
          _items
            ..clear()
            ..addAll(response.data);
        }

        if (_items.isEmpty) {
          emit(
            StoreInventoryEmpty(
              stores: _stores,
              selectedStoreCode: _selectedStoreCode,
              reportType: _reportType,
              unit: _unit,
              includeZero: _includeZero,
            ),
          );
          return;
        }

        emit(
          StoreInventorySuccess(
            stores: _stores,
            selectedStoreCode: _selectedStoreCode,
            reportType: _reportType,
            unit: _unit,
            includeZero: _includeZero,
            items: List.unmodifiable(_items),
            hasReachedMax: _currentPage >= _lastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreFilterState _inventoryFilterState() => StoreFilterState(
    stores: _stores,
    selectedStoreCode: _selectedStoreCode,
    reportType: _reportType,
    unit: _unit,
    includeZero: _includeZero,
  );

  // ─── Inventory Cost ───────────────────────────────────────────────────────

  Future<void> loadCostStores() async {
    emit(
      StoreInventoryCostLoading(
        stores: const [],
        selectedStoreCode: null,
        reportType: _costReportType,
        unit: _costUnit,
        includeZero: _costIncludeZero,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreInventoryCostFailure(
            stores: const [],
            selectedStoreCode: null,
            reportType: _costReportType,
            unit: _costUnit,
            includeZero: _costIncludeZero,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _costStores = List.unmodifiable(response.data);
        _costSelectedStoreCode =
            _costStores.isNotEmpty ? _costStores.first.code : null;

        if (_costSelectedStoreCode == null) {
          emit(_costFilterState());
          return;
        }

        await submitCostReport();
      },
    );
  }

  void selectCostStore(String? code) {
    _costSelectedStoreCode = code;
    emit(_costFilterState());
  }

  void changeCostReportType(InventoryReportType type) {
    _costReportType = type;
    final s = state;
    if (s is StoreInventoryCostSuccess) {
      emit(s.copyWithSuccess(reportType: type));
    } else {
      emit(_costFilterState());
    }
  }

  void changeCostUnit(InventoryUnit unit) {
    _costUnit = unit;
    final s = state;
    if (s is StoreInventoryCostSuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_costFilterState());
    }
  }

  void changeCostIncludeZero(bool value) {
    _costIncludeZero = value;
    final s = state;
    if (s is StoreInventoryCostSuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_costFilterState());
    }
  }

  Future<void> submitCostReport() async {
    if (_costSelectedStoreCode == null || _costSelectedStoreCode!.isEmpty) {
      emit(
        StoreInventoryCostFailure(
          stores: _costStores,
          selectedStoreCode: _costSelectedStoreCode,
          reportType: _costReportType,
          unit: _costUnit,
          includeZero: _costIncludeZero,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _costCurrentPage = 1;
    _costItems.clear();
    _costSum = '';
    emit(
      StoreInventoryCostLoading(
        stores: _costStores,
        selectedStoreCode: _costSelectedStoreCode,
        reportType: _costReportType,
        unit: _costUnit,
        includeZero: _costIncludeZero,
      ),
    );

    await _fetchCostPage(page: 1, append: false);
  }

  Future<void> retryCostReport() => submitCostReport();

  Future<void> loadMoreCost() async {
    if (_isCostLoadingMore) return;
    if (_costCurrentPage >= _costLastPage) return;
    final s = state;
    if (s is! StoreInventoryCostSuccess) return;

    _isCostLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchCostPage(page: _costCurrentPage + 1, append: true);
    _isCostLoadingMore = false;
  }

  Future<void> _fetchCostPage({required int page, required bool append}) async {
    final result = await _repo.getInventoryCost(
      storeCode: _costSelectedStoreCode!,
      unit: _costUnit.apiValue,
      includeZero: _costIncludeZero,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _costItems.isNotEmpty) {
          emit(
            StoreInventoryCostSuccess(
              stores: _costStores,
              selectedStoreCode: _costSelectedStoreCode,
              reportType: _costReportType,
              unit: _costUnit,
              includeZero: _costIncludeZero,
              items: List.unmodifiable(_costItems),
              costSum: _costSum,
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreInventoryCostFailure(
            stores: _costStores,
            selectedStoreCode: _costSelectedStoreCode,
            reportType: _costReportType,
            unit: _costUnit,
            includeZero: _costIncludeZero,
            message: failure.message,
          ),
        );
      },
      (response) {
        _costCurrentPage = response.meta.currentPage;
        _costLastPage = response.meta.lastPage;
        _costSum = response.totals.costSum;

        if (append) {
          _costItems.addAll(response.data);
        } else {
          _costItems
            ..clear()
            ..addAll(response.data);
        }

        if (_costItems.isEmpty) {
          emit(
            StoreInventoryCostEmpty(
              stores: _costStores,
              selectedStoreCode: _costSelectedStoreCode,
              reportType: _costReportType,
              unit: _costUnit,
              includeZero: _costIncludeZero,
            ),
          );
          return;
        }

        emit(
          StoreInventoryCostSuccess(
            stores: _costStores,
            selectedStoreCode: _costSelectedStoreCode,
            reportType: _costReportType,
            unit: _costUnit,
            includeZero: _costIncludeZero,
            items: List.unmodifiable(_costItems),
            costSum: _costSum,
            hasReachedMax: _costCurrentPage >= _costLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreCostFilterState _costFilterState() => StoreCostFilterState(
    stores: _costStores,
    selectedStoreCode: _costSelectedStoreCode,
    reportType: _costReportType,
    unit: _costUnit,
    includeZero: _costIncludeZero,
  );

  // ─── Inventory Dated Count ────────────────────────────────────────────────

  List<StockStoreModel> _datedStores = const [];
  String? _datedSelectedStoreCode;
  InventoryReportType _datedReportType = InventoryReportType.detailed;
  InventoryUnit _datedUnit = InventoryUnit.small;
  bool _datedIncludeZero = false;
  int _datedPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _datedDateFrom;
  String? _datedDateTo;
  int _datedCurrentPage = 1;
  int _datedLastPage = 1;
  bool _isDatedLoadingMore = false;
  final List<InventoryItemModel> _datedItems = [];

  Future<void> loadDatedStores() async {
    emit(
      StoreInventoryDatedLoading(
        stores: const [],
        selectedStoreCode: null,
        reportType: _datedReportType,
        unit: _datedUnit,
        includeZero: _datedIncludeZero,
        period: _datedPeriod,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreInventoryDatedFailure(
            stores: const [],
            selectedStoreCode: null,
            reportType: _datedReportType,
            unit: _datedUnit,
            includeZero: _datedIncludeZero,
            period: _datedPeriod,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _datedStores = List.unmodifiable(response.data);
        _datedSelectedStoreCode =
            _datedStores.isNotEmpty ? _datedStores.first.code : null;

        if (_datedSelectedStoreCode == null) {
          emit(_datedFilterState());
          return;
        }

        emit(
          StoreInventoryDatedLoading(
            stores: _datedStores,
            selectedStoreCode: _datedSelectedStoreCode,
            reportType: _datedReportType,
            unit: _datedUnit,
            includeZero: _datedIncludeZero,
            period: _datedPeriod,
          ),
        );
        await submitDatedReport();
      },
    );
  }

  void selectDatedStore(String? code) {
    _datedSelectedStoreCode = code;
    emit(_datedFilterState());
  }

  void changeDatedReportType(InventoryReportType type) {
    _datedReportType = type;
    final s = state;
    if (s is StoreInventoryDatedSuccess) {
      emit(s.copyWithSuccess(reportType: type));
    } else {
      emit(_datedFilterState());
    }
  }

  void changeDatedUnit(InventoryUnit unit) {
    _datedUnit = unit;
    final s = state;
    if (s is StoreInventoryDatedSuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_datedFilterState());
    }
  }

  void changeDatedIncludeZero(bool value) {
    _datedIncludeZero = value;
    final s = state;
    if (s is StoreInventoryDatedSuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_datedFilterState());
    }
  }

  void selectDatedPeriod(int period) {
    _datedPeriod = period;
    _datedDateFrom = null;
    _datedDateTo = null;
    final s = state;
    if (s is StoreInventoryDatedSuccess) {
      emit(s.copyWithSuccess(period: period, clearCustomDates: true));
    } else {
      emit(_datedFilterState());
    }
  }

  void selectDatedCustomRange(String dateFrom, String dateTo) {
    _datedDateFrom = dateFrom;
    _datedDateTo = dateTo;
    final s = state;
    if (s is StoreInventoryDatedSuccess) {
      emit(s.copyWithSuccess(dateFrom: dateFrom, dateTo: dateTo));
    } else {
      emit(_datedFilterState());
    }
  }

  Future<void> submitDatedReport() async {
    if (_datedSelectedStoreCode == null || _datedSelectedStoreCode!.isEmpty) {
      emit(
        StoreInventoryDatedFailure(
          stores: _datedStores,
          selectedStoreCode: _datedSelectedStoreCode,
          reportType: _datedReportType,
          unit: _datedUnit,
          includeZero: _datedIncludeZero,
          period: _datedPeriod,
          dateFrom: _datedDateFrom,
          dateTo: _datedDateTo,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _datedCurrentPage = 1;
    _datedItems.clear();
    emit(
      StoreInventoryDatedLoading(
        stores: _datedStores,
        selectedStoreCode: _datedSelectedStoreCode,
        reportType: _datedReportType,
        unit: _datedUnit,
        includeZero: _datedIncludeZero,
        period: _datedPeriod,
        dateFrom: _datedDateFrom,
        dateTo: _datedDateTo,
      ),
    );

    await _fetchDatedPage(page: 1, append: false);
  }

  Future<void> retryDatedReport() => submitDatedReport();

  Future<void> loadMoreDated() async {
    if (_isDatedLoadingMore) return;
    if (_datedCurrentPage >= _datedLastPage) return;
    final s = state;
    if (s is! StoreInventoryDatedSuccess) return;

    _isDatedLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchDatedPage(page: _datedCurrentPage + 1, append: true);
    _isDatedLoadingMore = false;
  }

  Future<void> _fetchDatedPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getInventoryDatedCount(
      storeCode: _datedSelectedStoreCode!,
      unit: _datedUnit.apiValue,
      includeZero: _datedIncludeZero,
      period: (_datedDateFrom != null && _datedDateTo != null)
          ? null
          : _datedPeriod,
      dateFrom: _datedDateFrom,
      dateTo: _datedDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _datedItems.isNotEmpty) {
          emit(
            StoreInventoryDatedSuccess(
              stores: _datedStores,
              selectedStoreCode: _datedSelectedStoreCode,
              reportType: _datedReportType,
              unit: _datedUnit,
              includeZero: _datedIncludeZero,
              period: _datedPeriod,
              dateFrom: _datedDateFrom,
              dateTo: _datedDateTo,
              items: List.unmodifiable(_datedItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreInventoryDatedFailure(
            stores: _datedStores,
            selectedStoreCode: _datedSelectedStoreCode,
            reportType: _datedReportType,
            unit: _datedUnit,
            includeZero: _datedIncludeZero,
            period: _datedPeriod,
            dateFrom: _datedDateFrom,
            dateTo: _datedDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _datedCurrentPage = response.meta.currentPage;
        _datedLastPage = response.meta.lastPage;

        if (append) {
          _datedItems.addAll(response.data);
        } else {
          _datedItems
            ..clear()
            ..addAll(response.data);
        }

        if (_datedItems.isEmpty) {
          emit(
            StoreInventoryDatedEmpty(
              stores: _datedStores,
              selectedStoreCode: _datedSelectedStoreCode,
              reportType: _datedReportType,
              unit: _datedUnit,
              includeZero: _datedIncludeZero,
              period: _datedPeriod,
              dateFrom: _datedDateFrom,
              dateTo: _datedDateTo,
            ),
          );
          return;
        }

        emit(
          StoreInventoryDatedSuccess(
            stores: _datedStores,
            selectedStoreCode: _datedSelectedStoreCode,
            reportType: _datedReportType,
            unit: _datedUnit,
            includeZero: _datedIncludeZero,
            period: _datedPeriod,
            dateFrom: _datedDateFrom,
            dateTo: _datedDateTo,
            items: List.unmodifiable(_datedItems),
            hasReachedMax: _datedCurrentPage >= _datedLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreDatedFilterState _datedFilterState() => StoreDatedFilterState(
    stores: _datedStores,
    selectedStoreCode: _datedSelectedStoreCode,
    reportType: _datedReportType,
    unit: _datedUnit,
    includeZero: _datedIncludeZero,
    period: _datedPeriod,
    dateFrom: _datedDateFrom,
    dateTo: _datedDateTo,
  );

  // ─── Inventory Dated Cost ─────────────────────────────────────────────────

  List<StockStoreModel> _datedCostStores = const [];
  String? _datedCostSelectedStoreCode;
  InventoryReportType _datedCostReportType = InventoryReportType.detailed;
  InventoryUnit _datedCostUnit = InventoryUnit.small;
  bool _datedCostIncludeZero = false;
  int _datedCostPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _datedCostDateFrom;
  String? _datedCostDateTo;
  int _datedCostCurrentPage = 1;
  int _datedCostLastPage = 1;
  bool _isDatedCostLoadingMore = false;
  final List<InventoryCostItemModel> _datedCostItems = [];
  String _datedCostSum = '';

  Future<void> loadDatedCostStores() async {
    emit(
      StoreInventoryDatedCostLoading(
        stores: const [],
        selectedStoreCode: null,
        reportType: _datedCostReportType,
        unit: _datedCostUnit,
        includeZero: _datedCostIncludeZero,
        period: _datedCostPeriod,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreInventoryDatedCostFailure(
            stores: const [],
            selectedStoreCode: null,
            reportType: _datedCostReportType,
            unit: _datedCostUnit,
            includeZero: _datedCostIncludeZero,
            period: _datedCostPeriod,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _datedCostStores = List.unmodifiable(response.data);
        _datedCostSelectedStoreCode =
            _datedCostStores.isNotEmpty ? _datedCostStores.first.code : null;

        if (_datedCostSelectedStoreCode == null) {
          emit(_datedCostFilterState());
          return;
        }

        emit(
          StoreInventoryDatedCostLoading(
            stores: _datedCostStores,
            selectedStoreCode: _datedCostSelectedStoreCode,
            reportType: _datedCostReportType,
            unit: _datedCostUnit,
            includeZero: _datedCostIncludeZero,
            period: _datedCostPeriod,
          ),
        );
        await submitDatedCostReport();
      },
    );
  }

  void selectDatedCostStore(String? code) {
    _datedCostSelectedStoreCode = code;
    emit(_datedCostFilterState());
  }

  void changeDatedCostReportType(InventoryReportType type) {
    _datedCostReportType = type;
    final s = state;
    if (s is StoreInventoryDatedCostSuccess) {
      emit(s.copyWithSuccess(reportType: type));
    } else {
      emit(_datedCostFilterState());
    }
  }

  void changeDatedCostUnit(InventoryUnit unit) {
    _datedCostUnit = unit;
    final s = state;
    if (s is StoreInventoryDatedCostSuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_datedCostFilterState());
    }
  }

  void changeDatedCostIncludeZero(bool value) {
    _datedCostIncludeZero = value;
    final s = state;
    if (s is StoreInventoryDatedCostSuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_datedCostFilterState());
    }
  }

  void selectDatedCostPeriod(int period) {
    _datedCostPeriod = period;
    _datedCostDateFrom = null;
    _datedCostDateTo = null;
    final s = state;
    if (s is StoreInventoryDatedCostSuccess) {
      emit(s.copyWithSuccess(period: period, clearCustomDates: true));
    } else {
      emit(_datedCostFilterState());
    }
  }

  void selectDatedCostCustomRange(String dateFrom, String dateTo) {
    _datedCostDateFrom = dateFrom;
    _datedCostDateTo = dateTo;
    final s = state;
    if (s is StoreInventoryDatedCostSuccess) {
      emit(s.copyWithSuccess(dateFrom: dateFrom, dateTo: dateTo));
    } else {
      emit(_datedCostFilterState());
    }
  }

  Future<void> submitDatedCostReport() async {
    if (_datedCostSelectedStoreCode == null ||
        _datedCostSelectedStoreCode!.isEmpty) {
      emit(
        StoreInventoryDatedCostFailure(
          stores: _datedCostStores,
          selectedStoreCode: _datedCostSelectedStoreCode,
          reportType: _datedCostReportType,
          unit: _datedCostUnit,
          includeZero: _datedCostIncludeZero,
          period: _datedCostPeriod,
          dateFrom: _datedCostDateFrom,
          dateTo: _datedCostDateTo,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _datedCostCurrentPage = 1;
    _datedCostItems.clear();
    _datedCostSum = '';
    emit(
      StoreInventoryDatedCostLoading(
        stores: _datedCostStores,
        selectedStoreCode: _datedCostSelectedStoreCode,
        reportType: _datedCostReportType,
        unit: _datedCostUnit,
        includeZero: _datedCostIncludeZero,
        period: _datedCostPeriod,
        dateFrom: _datedCostDateFrom,
        dateTo: _datedCostDateTo,
      ),
    );

    await _fetchDatedCostPage(page: 1, append: false);
  }

  Future<void> retryDatedCostReport() => submitDatedCostReport();

  Future<void> loadMoreDatedCost() async {
    if (_isDatedCostLoadingMore) return;
    if (_datedCostCurrentPage >= _datedCostLastPage) return;
    final s = state;
    if (s is! StoreInventoryDatedCostSuccess) return;

    _isDatedCostLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchDatedCostPage(page: _datedCostCurrentPage + 1, append: true);
    _isDatedCostLoadingMore = false;
  }

  Future<void> _fetchDatedCostPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getInventoryDatedCost(
      storeCode: _datedCostSelectedStoreCode!,
      unit: _datedCostUnit.apiValue,
      includeZero: _datedCostIncludeZero,
      period: (_datedCostDateFrom != null && _datedCostDateTo != null)
          ? null
          : _datedCostPeriod,
      dateFrom: _datedCostDateFrom,
      dateTo: _datedCostDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _datedCostItems.isNotEmpty) {
          emit(
            StoreInventoryDatedCostSuccess(
              stores: _datedCostStores,
              selectedStoreCode: _datedCostSelectedStoreCode,
              reportType: _datedCostReportType,
              unit: _datedCostUnit,
              includeZero: _datedCostIncludeZero,
              period: _datedCostPeriod,
              dateFrom: _datedCostDateFrom,
              dateTo: _datedCostDateTo,
              items: List.unmodifiable(_datedCostItems),
              costSum: _datedCostSum,
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreInventoryDatedCostFailure(
            stores: _datedCostStores,
            selectedStoreCode: _datedCostSelectedStoreCode,
            reportType: _datedCostReportType,
            unit: _datedCostUnit,
            includeZero: _datedCostIncludeZero,
            period: _datedCostPeriod,
            dateFrom: _datedCostDateFrom,
            dateTo: _datedCostDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _datedCostCurrentPage = response.meta.currentPage;
        _datedCostLastPage = response.meta.lastPage;
        _datedCostSum = response.totals.costSum;

        if (append) {
          _datedCostItems.addAll(response.data);
        } else {
          _datedCostItems
            ..clear()
            ..addAll(response.data);
        }

        if (_datedCostItems.isEmpty) {
          emit(
            StoreInventoryDatedCostEmpty(
              stores: _datedCostStores,
              selectedStoreCode: _datedCostSelectedStoreCode,
              reportType: _datedCostReportType,
              unit: _datedCostUnit,
              includeZero: _datedCostIncludeZero,
              period: _datedCostPeriod,
              dateFrom: _datedCostDateFrom,
              dateTo: _datedCostDateTo,
            ),
          );
          return;
        }

        emit(
          StoreInventoryDatedCostSuccess(
            stores: _datedCostStores,
            selectedStoreCode: _datedCostSelectedStoreCode,
            reportType: _datedCostReportType,
            unit: _datedCostUnit,
            includeZero: _datedCostIncludeZero,
            period: _datedCostPeriod,
            dateFrom: _datedCostDateFrom,
            dateTo: _datedCostDateTo,
            items: List.unmodifiable(_datedCostItems),
            costSum: _datedCostSum,
            hasReachedMax: _datedCostCurrentPage >= _datedCostLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreDatedCostFilterState _datedCostFilterState() =>
      StoreDatedCostFilterState(
        stores: _datedCostStores,
        selectedStoreCode: _datedCostSelectedStoreCode,
        reportType: _datedCostReportType,
        unit: _datedCostUnit,
        includeZero: _datedCostIncludeZero,
        period: _datedCostPeriod,
        dateFrom: _datedCostDateFrom,
        dateTo: _datedCostDateTo,
      );
}
