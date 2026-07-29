import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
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
}
