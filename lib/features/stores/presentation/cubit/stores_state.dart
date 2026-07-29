part of 'stores_cubit.dart';

abstract class StoresState extends Equatable {
  const StoresState();

  @override
  List<Object?> get props => [];
}

class StoresInitial extends StoresState {
  const StoresInitial();
}

// ─── Shared filter state (kept across rebuilds) ────────────────────────────

class StoreFilterState extends StoresState {
  const StoreFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.reportType,
    required this.unit,
    required this.includeZero,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryReportType reportType;
  final InventoryUnit unit;
  final bool includeZero;
  final bool isLoadingStores;
  final String? storesError;

  StoreFilterState copyWith({
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
    bool? isLoadingStores,
    String? storesError,
    bool clearStoresError = false,
  }) {
    return StoreFilterState(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      isLoadingStores: isLoadingStores ?? this.isLoadingStores,
      storesError: clearStoresError ? null : (storesError ?? this.storesError),
    );
  }

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    reportType,
    unit,
    includeZero,
    isLoadingStores,
    storesError,
  ];
}

// ─── Inventory Count (جرد المخزن) ─────────────────────────────────────────

class StoreInventoryLoading extends StoreFilterState {
  const StoreInventoryLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventorySuccess extends StoreFilterState {
  const StoreInventorySuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<InventoryItemModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreInventorySuccess copyWithSuccess({
    List<InventoryItemModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
  }) {
    return StoreInventorySuccess(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      items: items ?? this.items,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    ...super.props,
    items,
    hasReachedMax,
    isLoadingMore,
  ];
}

class StoreInventoryEmpty extends StoreFilterState {
  const StoreInventoryEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryFailure extends StoreFilterState {
  const StoreInventoryFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Inventory Cost (جرد المخزن بالتكلفة) ────────────────────────────────

class StoreCostFilterState extends StoresState {
  const StoreCostFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.reportType,
    required this.unit,
    required this.includeZero,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryReportType reportType;
  final InventoryUnit unit;
  final bool includeZero;
  final bool isLoadingStores;
  final String? storesError;

  StoreCostFilterState copyWith({
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
    bool? isLoadingStores,
    String? storesError,
    bool clearStoresError = false,
  }) {
    return StoreCostFilterState(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      isLoadingStores: isLoadingStores ?? this.isLoadingStores,
      storesError: clearStoresError ? null : (storesError ?? this.storesError),
    );
  }

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    reportType,
    unit,
    includeZero,
    isLoadingStores,
    storesError,
  ];
}

class StoreInventoryCostLoading extends StoreCostFilterState {
  const StoreInventoryCostLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryCostSuccess extends StoreCostFilterState {
  const StoreInventoryCostSuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.costSum,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<InventoryCostItemModel> items;
  final String costSum;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreInventoryCostSuccess copyWithSuccess({
    List<InventoryCostItemModel>? items,
    String? costSum,
    bool? hasReachedMax,
    bool? isLoadingMore,
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
  }) {
    return StoreInventoryCostSuccess(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      items: items ?? this.items,
      costSum: costSum ?? this.costSum,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    ...super.props,
    items,
    costSum,
    hasReachedMax,
    isLoadingMore,
  ];
}

class StoreInventoryCostEmpty extends StoreCostFilterState {
  const StoreInventoryCostEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryCostFailure extends StoreCostFilterState {
  const StoreInventoryCostFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}
