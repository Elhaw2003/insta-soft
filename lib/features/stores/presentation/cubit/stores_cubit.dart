import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_purchase_total_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_total_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_item_model.dart';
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

  // ─── Store Movement Count ────────────────────────────────────────────────

  List<StockStoreModel> _movementStores = const [];
  String? _movementSelectedStoreCode;
  InventoryUnit _movementUnit = InventoryUnit.small;
  bool _movementIncludeZero = false;
  int _movementPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _movementDateFrom;
  String? _movementDateTo;
  int _movementCurrentPage = 1;
  int _movementLastPage = 1;
  bool _isMovementLoadingMore = false;
  final List<StoreMovementItemModel> _movementItems = [];

  Future<void> loadMovementStores() async {
    emit(
      StoreMovementLoading(
        stores: const [],
        selectedStoreCode: null,
        unit: _movementUnit,
        includeZero: _movementIncludeZero,
        period: _movementPeriod,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreMovementFailure(
            stores: const [],
            selectedStoreCode: null,
            unit: _movementUnit,
            includeZero: _movementIncludeZero,
            period: _movementPeriod,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _movementStores = List.unmodifiable(response.data);
        _movementSelectedStoreCode = _movementStores.isNotEmpty
            ? _movementStores.first.code
            : null;

        if (_movementSelectedStoreCode == null) {
          emit(_movementFilterState());
          return;
        }

        await submitMovementReport();
      },
    );
  }

  void selectMovementStore(String? code) {
    _movementSelectedStoreCode = code;
    emit(_movementFilterState());
  }

  void changeMovementUnit(InventoryUnit unit) {
    _movementUnit = unit;
    final s = state;
    if (s is StoreMovementSuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_movementFilterState());
    }
  }

  void changeMovementIncludeZero(bool value) {
    _movementIncludeZero = value;
    final s = state;
    if (s is StoreMovementSuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_movementFilterState());
    }
  }

  void selectMovementPeriod(int period) {
    _movementPeriod = period;
    _movementDateFrom = null;
    _movementDateTo = null;
    final s = state;
    if (s is StoreMovementSuccess) {
      emit(s.copyWithSuccess(period: period, clearCustomDates: true));
    } else {
      emit(_movementFilterState());
    }
  }

  void selectMovementCustomRange(String dateFrom, String dateTo) {
    _movementDateFrom = dateFrom;
    _movementDateTo = dateTo;
    final s = state;
    if (s is StoreMovementSuccess) {
      emit(s.copyWithSuccess(dateFrom: dateFrom, dateTo: dateTo));
    } else {
      emit(_movementFilterState());
    }
  }

  Future<void> submitMovementReport() async {
    if (_movementSelectedStoreCode == null ||
        _movementSelectedStoreCode!.isEmpty) {
      emit(
        StoreMovementFailure(
          stores: _movementStores,
          selectedStoreCode: _movementSelectedStoreCode,
          unit: _movementUnit,
          includeZero: _movementIncludeZero,
          period: _movementPeriod,
          dateFrom: _movementDateFrom,
          dateTo: _movementDateTo,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _movementCurrentPage = 1;
    _movementItems.clear();
    emit(
      StoreMovementLoading(
        stores: _movementStores,
        selectedStoreCode: _movementSelectedStoreCode,
        unit: _movementUnit,
        includeZero: _movementIncludeZero,
        period: _movementPeriod,
        dateFrom: _movementDateFrom,
        dateTo: _movementDateTo,
      ),
    );

    await _fetchMovementPage(page: 1, append: false);
  }

  Future<void> retryMovementReport() => submitMovementReport();

  Future<void> loadMoreMovement() async {
    if (_isMovementLoadingMore) return;
    if (_movementCurrentPage >= _movementLastPage) return;
    final s = state;
    if (s is! StoreMovementSuccess) return;

    _isMovementLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchMovementPage(page: _movementCurrentPage + 1, append: true);
    _isMovementLoadingMore = false;
  }

  Future<void> _fetchMovementPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getStoreMovementCount(
      storeCode: _movementSelectedStoreCode!,
      unit: _movementUnit.apiValue,
      includeZero: _movementIncludeZero,
      period: (_movementDateFrom != null && _movementDateTo != null)
          ? null
          : _movementPeriod,
      dateFrom: _movementDateFrom,
      dateTo: _movementDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _movementItems.isNotEmpty) {
          emit(
            StoreMovementSuccess(
              stores: _movementStores,
              selectedStoreCode: _movementSelectedStoreCode,
              unit: _movementUnit,
              includeZero: _movementIncludeZero,
              period: _movementPeriod,
              dateFrom: _movementDateFrom,
              dateTo: _movementDateTo,
              items: List.unmodifiable(_movementItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreMovementFailure(
            stores: _movementStores,
            selectedStoreCode: _movementSelectedStoreCode,
            unit: _movementUnit,
            includeZero: _movementIncludeZero,
            period: _movementPeriod,
            dateFrom: _movementDateFrom,
            dateTo: _movementDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _movementCurrentPage = response.meta.currentPage;
        _movementLastPage = response.meta.lastPage;

        if (append) {
          _movementItems.addAll(response.data);
        } else {
          _movementItems
            ..clear()
            ..addAll(response.data);
        }

        if (_movementItems.isEmpty) {
          emit(
            StoreMovementEmpty(
              stores: _movementStores,
              selectedStoreCode: _movementSelectedStoreCode,
              unit: _movementUnit,
              includeZero: _movementIncludeZero,
              period: _movementPeriod,
              dateFrom: _movementDateFrom,
              dateTo: _movementDateTo,
            ),
          );
          return;
        }

        emit(
          StoreMovementSuccess(
            stores: _movementStores,
            selectedStoreCode: _movementSelectedStoreCode,
            unit: _movementUnit,
            includeZero: _movementIncludeZero,
            period: _movementPeriod,
            dateFrom: _movementDateFrom,
            dateTo: _movementDateTo,
            items: List.unmodifiable(_movementItems),
            hasReachedMax: _movementCurrentPage >= _movementLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreMovementFilterState _movementFilterState() => StoreMovementFilterState(
    stores: _movementStores,
    selectedStoreCode: _movementSelectedStoreCode,
    unit: _movementUnit,
    includeZero: _movementIncludeZero,
    period: _movementPeriod,
    dateFrom: _movementDateFrom,
    dateTo: _movementDateTo,
  );

  List<StockStoreModel> _movementCostStores = const [];
  String? _movementCostSelectedStoreCode;
  InventoryUnit _movementCostUnit = InventoryUnit.small;
  bool _movementCostIncludeZero = false;
  int _movementCostPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _movementCostDateFrom;
  String? _movementCostDateTo;
  int _movementCostCurrentPage = 1;
  int _movementCostLastPage = 1;
  bool _isMovementCostLoadingMore = false;
  final List<StoreMovementCostItemModel> _movementCostItems = [];
  String _movementCostSum = '';

  Future<void> loadMovementCostStores() async {
    emit(
      StoreMovementCostLoading(
        stores: const [],
        selectedStoreCode: null,
        unit: _movementCostUnit,
        includeZero: _movementCostIncludeZero,
        period: _movementCostPeriod,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreMovementCostFailure(
            stores: const [],
            selectedStoreCode: null,
            unit: _movementCostUnit,
            includeZero: _movementCostIncludeZero,
            period: _movementCostPeriod,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _movementCostStores = List.unmodifiable(response.data);
        _movementCostSelectedStoreCode = _movementCostStores.isNotEmpty
            ? _movementCostStores.first.code
            : null;

        if (_movementCostSelectedStoreCode == null) {
          emit(_movementCostFilterState());
          return;
        }

        await submitMovementCostReport();
      },
    );
  }

  void selectMovementCostStore(String? code) {
    _movementCostSelectedStoreCode = code;
    emit(_movementCostFilterState());
  }

  void changeMovementCostUnit(InventoryUnit unit) {
    _movementCostUnit = unit;
    final s = state;
    if (s is StoreMovementCostSuccess) {
      emit(s.copyWithSuccess(unit: unit));
    } else {
      emit(_movementCostFilterState());
    }
  }

  void changeMovementCostIncludeZero(bool value) {
    _movementCostIncludeZero = value;
    final s = state;
    if (s is StoreMovementCostSuccess) {
      emit(s.copyWithSuccess(includeZero: value));
    } else {
      emit(_movementCostFilterState());
    }
  }

  void selectMovementCostPeriod(int period) {
    _movementCostPeriod = period;
    _movementCostDateFrom = null;
    _movementCostDateTo = null;
    final s = state;
    if (s is StoreMovementCostSuccess) {
      emit(s.copyWithSuccess(period: period, clearCustomDates: true));
    } else {
      emit(_movementCostFilterState());
    }
  }

  void selectMovementCostCustomRange(String dateFrom, String dateTo) {
    _movementCostDateFrom = dateFrom;
    _movementCostDateTo = dateTo;
    final s = state;
    if (s is StoreMovementCostSuccess) {
      emit(s.copyWithSuccess(dateFrom: dateFrom, dateTo: dateTo));
    } else {
      emit(_movementCostFilterState());
    }
  }

  Future<void> submitMovementCostReport() async {
    if (_movementCostSelectedStoreCode == null ||
        _movementCostSelectedStoreCode!.isEmpty) {
      emit(
        StoreMovementCostFailure(
          stores: _movementCostStores,
          selectedStoreCode: _movementCostSelectedStoreCode,
          unit: _movementCostUnit,
          includeZero: _movementCostIncludeZero,
          period: _movementCostPeriod,
          dateFrom: _movementCostDateFrom,
          dateTo: _movementCostDateTo,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _movementCostCurrentPage = 1;
    _movementCostItems.clear();
    _movementCostSum = '';
    emit(
      StoreMovementCostLoading(
        stores: _movementCostStores,
        selectedStoreCode: _movementCostSelectedStoreCode,
        unit: _movementCostUnit,
        includeZero: _movementCostIncludeZero,
        period: _movementCostPeriod,
        dateFrom: _movementCostDateFrom,
        dateTo: _movementCostDateTo,
      ),
    );

    await _fetchMovementCostPage(page: 1, append: false);
  }

  Future<void> retryMovementCostReport() => submitMovementCostReport();

  Future<void> loadMoreMovementCost() async {
    if (_isMovementCostLoadingMore) return;
    if (_movementCostCurrentPage >= _movementCostLastPage) return;
    final s = state;
    if (s is! StoreMovementCostSuccess) return;

    _isMovementCostLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchMovementCostPage(
      page: _movementCostCurrentPage + 1,
      append: true,
    );
    _isMovementCostLoadingMore = false;
  }

  Future<void> _fetchMovementCostPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getStoreMovementCost(
      storeCode: _movementCostSelectedStoreCode!,
      unit: _movementCostUnit.apiValue,
      includeZero: _movementCostIncludeZero,
      period: (_movementCostDateFrom != null && _movementCostDateTo != null)
          ? null
          : _movementCostPeriod,
      dateFrom: _movementCostDateFrom,
      dateTo: _movementCostDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _movementCostItems.isNotEmpty) {
          emit(
            StoreMovementCostSuccess(
              stores: _movementCostStores,
              selectedStoreCode: _movementCostSelectedStoreCode,
              unit: _movementCostUnit,
              includeZero: _movementCostIncludeZero,
              period: _movementCostPeriod,
              dateFrom: _movementCostDateFrom,
              dateTo: _movementCostDateTo,
              items: List.unmodifiable(_movementCostItems),
              costSum: _movementCostSum,
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreMovementCostFailure(
            stores: _movementCostStores,
            selectedStoreCode: _movementCostSelectedStoreCode,
            unit: _movementCostUnit,
            includeZero: _movementCostIncludeZero,
            period: _movementCostPeriod,
            dateFrom: _movementCostDateFrom,
            dateTo: _movementCostDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _movementCostCurrentPage = response.meta.currentPage;
        _movementCostLastPage = response.meta.lastPage;
        _movementCostSum = response.totals.costSum;

        if (append) {
          _movementCostItems.addAll(response.data);
        } else {
          _movementCostItems
            ..clear()
            ..addAll(response.data);
        }

        if (_movementCostItems.isEmpty) {
          emit(
            StoreMovementCostEmpty(
              stores: _movementCostStores,
              selectedStoreCode: _movementCostSelectedStoreCode,
              unit: _movementCostUnit,
              includeZero: _movementCostIncludeZero,
              period: _movementCostPeriod,
              dateFrom: _movementCostDateFrom,
              dateTo: _movementCostDateTo,
            ),
          );
          return;
        }

        emit(
          StoreMovementCostSuccess(
            stores: _movementCostStores,
            selectedStoreCode: _movementCostSelectedStoreCode,
            unit: _movementCostUnit,
            includeZero: _movementCostIncludeZero,
            period: _movementCostPeriod,
            dateFrom: _movementCostDateFrom,
            dateTo: _movementCostDateTo,
            items: List.unmodifiable(_movementCostItems),
            costSum: _movementCostSum,
            hasReachedMax: _movementCostCurrentPage >= _movementCostLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreMovementCostFilterState _movementCostFilterState() =>
      StoreMovementCostFilterState(
        stores: _movementCostStores,
        selectedStoreCode: _movementCostSelectedStoreCode,
        unit: _movementCostUnit,
        includeZero: _movementCostIncludeZero,
        period: _movementCostPeriod,
        dateFrom: _movementCostDateFrom,
        dateTo: _movementCostDateTo,
      );

  // ─── Store Balances by Store ──────────────────────────────────────────────

  List<StockStoreModel> _balancesStores = const [];
  String? _balancesSelectedStoreCode;
  int _balancesCurrentPage = 1;
  int _balancesLastPage = 1;
  bool _isBalancesLoadingMore = false;
  final List<StoreBalanceItemModel> _balancesItems = [];

  Future<void> loadBalancesStores() async {
    emit(
      StoreBalancesLoading(
        stores: const [],
        selectedStoreCode: null,
        isLoadingStores: true,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreBalancesFailure(
            stores: const [],
            selectedStoreCode: null,
            storesError: failure.message,
            message: failure.message,
          ),
        );
      },
      (response) async {
        _balancesStores = List.unmodifiable(response.data);
        _balancesSelectedStoreCode =
            _balancesStores.isNotEmpty ? _balancesStores.first.code : null;

        if (_balancesSelectedStoreCode == null) {
          emit(_balancesFilterState());
          return;
        }

        await submitBalancesReport();
      },
    );
  }

  void selectBalancesStore(String? code) {
    _balancesSelectedStoreCode = code;
    emit(_balancesFilterState());
  }

  Future<void> submitBalancesReport() async {
    if (_balancesSelectedStoreCode == null ||
        _balancesSelectedStoreCode!.isEmpty) {
      emit(
        StoreBalancesFailure(
          stores: _balancesStores,
          selectedStoreCode: _balancesSelectedStoreCode,
          message: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _balancesCurrentPage = 1;
    _balancesItems.clear();
    emit(
      StoreBalancesLoading(
        stores: _balancesStores,
        selectedStoreCode: _balancesSelectedStoreCode,
      ),
    );

    await _fetchBalancesPage(page: 1, append: false);
  }

  Future<void> retryBalancesReport() => submitBalancesReport();

  Future<void> loadMoreBalances() async {
    if (_isBalancesLoadingMore) return;
    if (_balancesCurrentPage >= _balancesLastPage) return;
    final s = state;
    if (s is! StoreBalancesSuccess) return;

    _isBalancesLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchBalancesPage(page: _balancesCurrentPage + 1, append: true);
    _isBalancesLoadingMore = false;
  }

  Future<void> _fetchBalancesPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getStoreBalances(
      storeCode: _balancesSelectedStoreCode!,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _balancesItems.isNotEmpty) {
          emit(
            StoreBalancesSuccess(
              stores: _balancesStores,
              selectedStoreCode: _balancesSelectedStoreCode,
              items: List.unmodifiable(_balancesItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          StoreBalancesFailure(
            stores: _balancesStores,
            selectedStoreCode: _balancesSelectedStoreCode,
            message: failure.message,
          ),
        );
      },
      (response) {
        _balancesCurrentPage = response.meta.currentPage;
        _balancesLastPage = response.meta.lastPage;

        if (append) {
          _balancesItems.addAll(response.data);
        } else {
          _balancesItems
            ..clear()
            ..addAll(response.data);
        }

        if (_balancesItems.isEmpty) {
          emit(
            StoreBalancesEmpty(
              stores: _balancesStores,
              selectedStoreCode: _balancesSelectedStoreCode,
            ),
          );
          return;
        }

        emit(
          StoreBalancesSuccess(
            stores: _balancesStores,
            selectedStoreCode: _balancesSelectedStoreCode,
            items: List.unmodifiable(_balancesItems),
            hasReachedMax: _balancesCurrentPage >= _balancesLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreBalancesFilterState _balancesFilterState() => StoreBalancesFilterState(
    stores: _balancesStores,
    selectedStoreCode: _balancesSelectedStoreCode,
  );

  // ─── Item Sales Totals ────────────────────────────────────────────────────

  int _itemSalesPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _itemSalesDateFrom;
  String? _itemSalesDateTo;
  int _itemSalesCurrentPage = 1;
  int _itemSalesLastPage = 1;
  bool _isItemSalesLoadingMore = false;
  final List<ItemSalesTotalModel> _itemSalesItems = [];

  Future<void> loadItemSalesTotals() async {
    await submitItemSalesTotals();
  }

  Future<void> selectItemSalesPeriod(int period) async {
    _itemSalesPeriod = period;
    _itemSalesDateFrom = null;
    _itemSalesDateTo = null;
    await submitItemSalesTotals();
  }

  Future<void> selectItemSalesCustomRange(
    String dateFrom,
    String dateTo,
  ) async {
    _itemSalesDateFrom = dateFrom;
    _itemSalesDateTo = dateTo;
    await submitItemSalesTotals();
  }

  Future<void> submitItemSalesTotals() async {
    _itemSalesCurrentPage = 1;
    _itemSalesItems.clear();
    emit(
      ItemSalesTotalsLoading(
        period: _itemSalesPeriod,
        dateFrom: _itemSalesDateFrom,
        dateTo: _itemSalesDateTo,
      ),
    );
    await _fetchItemSalesPage(page: 1, append: false);
  }

  Future<void> retryItemSalesTotals() => submitItemSalesTotals();

  Future<void> loadMoreItemSalesTotals() async {
    if (_isItemSalesLoadingMore) return;
    if (_itemSalesCurrentPage >= _itemSalesLastPage) return;
    final s = state;
    if (s is! ItemSalesTotalsSuccess) return;

    _isItemSalesLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchItemSalesPage(page: _itemSalesCurrentPage + 1, append: true);
    _isItemSalesLoadingMore = false;
  }

  Future<void> _fetchItemSalesPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getItemSalesTotals(
      period: (_itemSalesDateFrom != null && _itemSalesDateTo != null)
          ? null
          : _itemSalesPeriod,
      dateFrom: _itemSalesDateFrom,
      dateTo: _itemSalesDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _itemSalesItems.isNotEmpty) {
          emit(
            ItemSalesTotalsSuccess(
              period: _itemSalesPeriod,
              dateFrom: _itemSalesDateFrom,
              dateTo: _itemSalesDateTo,
              items: List.unmodifiable(_itemSalesItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          ItemSalesTotalsFailure(
            period: _itemSalesPeriod,
            dateFrom: _itemSalesDateFrom,
            dateTo: _itemSalesDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _itemSalesCurrentPage = response.meta.currentPage;
        _itemSalesLastPage = response.meta.lastPage;

        if (append) {
          _itemSalesItems.addAll(response.data);
        } else {
          _itemSalesItems
            ..clear()
            ..addAll(response.data);
        }

        if (_itemSalesItems.isEmpty) {
          emit(
            ItemSalesTotalsEmpty(
              period: _itemSalesPeriod,
              dateFrom: _itemSalesDateFrom,
              dateTo: _itemSalesDateTo,
            ),
          );
          return;
        }

        emit(
          ItemSalesTotalsSuccess(
            period: _itemSalesPeriod,
            dateFrom: _itemSalesDateFrom,
            dateTo: _itemSalesDateTo,
            items: List.unmodifiable(_itemSalesItems),
            hasReachedMax: _itemSalesCurrentPage >= _itemSalesLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  // ─── Item Sales Totals By Unit ───────────────────────────────────────────
  int _itemSalesByUnitPeriod = CustomerPeriodHelper.defaultPeriod;
  String? _itemSalesByUnitDateFrom;
  String? _itemSalesByUnitDateTo;
  int _itemSalesByUnitCurrentPage = 1;
  int _itemSalesByUnitLastPage = 1;
  bool _isItemSalesByUnitLoadingMore = false;
  final List<ItemSalesTotalModel> _itemSalesByUnitItems = [];

  Future<void> loadItemSalesTotalsByUnit() async {
    await submitItemSalesTotalsByUnit();
  }

  Future<void> selectItemSalesByUnitPeriod(int period) async {
    _itemSalesByUnitPeriod = period;
    _itemSalesByUnitDateFrom = null;
    _itemSalesByUnitDateTo = null;
    await submitItemSalesTotalsByUnit();
  }

  Future<void> selectItemSalesByUnitCustomRange(
    String dateFrom,
    String dateTo,
  ) async {
    _itemSalesByUnitDateFrom = dateFrom;
    _itemSalesByUnitDateTo = dateTo;
    await submitItemSalesTotalsByUnit();
  }

  Future<void> submitItemSalesTotalsByUnit() async {
    _itemSalesByUnitCurrentPage = 1;
    _itemSalesByUnitItems.clear();
    emit(
      ItemSalesTotalsByUnitLoading(
        period: _itemSalesByUnitPeriod,
        dateFrom: _itemSalesByUnitDateFrom,
        dateTo: _itemSalesByUnitDateTo,
      ),
    );
    await _fetchItemSalesByUnitPage(page: 1, append: false);
  }

  Future<void> retryItemSalesTotalsByUnit() => submitItemSalesTotalsByUnit();

  Future<void> loadMoreItemSalesTotalsByUnit() async {
    if (_isItemSalesByUnitLoadingMore) return;
    if (_itemSalesByUnitCurrentPage >= _itemSalesByUnitLastPage) return;
    final s = state;
    if (s is! ItemSalesTotalsByUnitSuccess) return;

    _isItemSalesByUnitLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchItemSalesByUnitPage(
      page: _itemSalesByUnitCurrentPage + 1,
      append: true,
    );
    _isItemSalesByUnitLoadingMore = false;
  }

  Future<void> _fetchItemSalesByUnitPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getItemSalesTotalsByUnit(
      period:
          (_itemSalesByUnitDateFrom != null && _itemSalesByUnitDateTo != null)
          ? null
          : _itemSalesByUnitPeriod,
      dateFrom: _itemSalesByUnitDateFrom,
      dateTo: _itemSalesByUnitDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _itemSalesByUnitItems.isNotEmpty) {
          emit(
            ItemSalesTotalsByUnitSuccess(
              period: _itemSalesByUnitPeriod,
              dateFrom: _itemSalesByUnitDateFrom,
              dateTo: _itemSalesByUnitDateTo,
              items: List.unmodifiable(_itemSalesByUnitItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          ItemSalesTotalsByUnitFailure(
            period: _itemSalesByUnitPeriod,
            dateFrom: _itemSalesByUnitDateFrom,
            dateTo: _itemSalesByUnitDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _itemSalesByUnitCurrentPage = response.meta.currentPage;
        _itemSalesByUnitLastPage = response.meta.lastPage;

        if (append) {
          _itemSalesByUnitItems.addAll(response.data);
        } else {
          _itemSalesByUnitItems
            ..clear()
            ..addAll(response.data);
        }

        if (_itemSalesByUnitItems.isEmpty) {
          emit(
            ItemSalesTotalsByUnitEmpty(
              period: _itemSalesByUnitPeriod,
              dateFrom: _itemSalesByUnitDateFrom,
              dateTo: _itemSalesByUnitDateTo,
            ),
          );
          return;
        }

        emit(
          ItemSalesTotalsByUnitSuccess(
            period: _itemSalesByUnitPeriod,
            dateFrom: _itemSalesByUnitDateFrom,
            dateTo: _itemSalesByUnitDateTo,
            items: List.unmodifiable(_itemSalesByUnitItems),
            hasReachedMax:
                _itemSalesByUnitCurrentPage >= _itemSalesByUnitLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  // ─── Item Purchase Totals ────────────────────────────────────────────────
  int _itemPurchasePeriod = CustomerPeriodHelper.defaultPeriod;
  String? _itemPurchaseDateFrom;
  String? _itemPurchaseDateTo;
  int _itemPurchaseCurrentPage = 1;
  int _itemPurchaseLastPage = 1;
  bool _isItemPurchaseLoadingMore = false;
  final List<ItemPurchaseTotalModel> _itemPurchaseItems = [];

  Future<void> loadItemPurchaseTotals() async {
    await submitItemPurchaseTotals();
  }

  Future<void> selectItemPurchasePeriod(int period) async {
    _itemPurchasePeriod = period;
    _itemPurchaseDateFrom = null;
    _itemPurchaseDateTo = null;
    await submitItemPurchaseTotals();
  }

  Future<void> selectItemPurchaseCustomRange(
    String dateFrom,
    String dateTo,
  ) async {
    _itemPurchaseDateFrom = dateFrom;
    _itemPurchaseDateTo = dateTo;
    await submitItemPurchaseTotals();
  }

  Future<void> submitItemPurchaseTotals() async {
    _itemPurchaseCurrentPage = 1;
    _itemPurchaseItems.clear();
    emit(
      ItemPurchaseTotalsLoading(
        period: _itemPurchasePeriod,
        dateFrom: _itemPurchaseDateFrom,
        dateTo: _itemPurchaseDateTo,
      ),
    );
    await _fetchItemPurchasePage(page: 1, append: false);
  }

  Future<void> retryItemPurchaseTotals() => submitItemPurchaseTotals();

  Future<void> loadMoreItemPurchaseTotals() async {
    if (_isItemPurchaseLoadingMore) return;
    if (_itemPurchaseCurrentPage >= _itemPurchaseLastPage) return;
    final s = state;
    if (s is! ItemPurchaseTotalsSuccess) return;

    _isItemPurchaseLoadingMore = true;
    emit(s.copyWithSuccess(isLoadingMore: true));
    await _fetchItemPurchasePage(
      page: _itemPurchaseCurrentPage + 1,
      append: true,
    );
    _isItemPurchaseLoadingMore = false;
  }

  Future<void> _fetchItemPurchasePage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getItemPurchaseTotals(
      period: (_itemPurchaseDateFrom != null && _itemPurchaseDateTo != null)
          ? null
          : _itemPurchasePeriod,
      dateFrom: _itemPurchaseDateFrom,
      dateTo: _itemPurchaseDateTo,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _itemPurchaseItems.isNotEmpty) {
          emit(
            ItemPurchaseTotalsSuccess(
              period: _itemPurchasePeriod,
              dateFrom: _itemPurchaseDateFrom,
              dateTo: _itemPurchaseDateTo,
              items: List.unmodifiable(_itemPurchaseItems),
              hasReachedMax: true,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          ItemPurchaseTotalsFailure(
            period: _itemPurchasePeriod,
            dateFrom: _itemPurchaseDateFrom,
            dateTo: _itemPurchaseDateTo,
            message: failure.message,
          ),
        );
      },
      (response) {
        _itemPurchaseCurrentPage = response.meta.currentPage;
        _itemPurchaseLastPage = response.meta.lastPage;

        if (append) {
          _itemPurchaseItems.addAll(response.data);
        } else {
          _itemPurchaseItems
            ..clear()
            ..addAll(response.data);
        }

        if (_itemPurchaseItems.isEmpty) {
          emit(
            ItemPurchaseTotalsEmpty(
              period: _itemPurchasePeriod,
              dateFrom: _itemPurchaseDateFrom,
              dateTo: _itemPurchaseDateTo,
            ),
          );
          return;
        }

        emit(
          ItemPurchaseTotalsSuccess(
            period: _itemPurchasePeriod,
            dateFrom: _itemPurchaseDateFrom,
            dateTo: _itemPurchaseDateTo,
            items: List.unmodifiable(_itemPurchaseItems),
            hasReachedMax: _itemPurchaseCurrentPage >= _itemPurchaseLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
