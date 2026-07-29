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

// ─── Inventory Dated Count (جرد المخزن خلال فترة) ────────────────────────

class StoreDatedFilterState extends StoresState {
  const StoreDatedFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.reportType,
    required this.unit,
    required this.includeZero,
    required this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryReportType reportType;
  final InventoryUnit unit;
  final bool includeZero;
  final int period;
  final String? dateFrom;
  final String? dateTo;
  final bool isLoadingStores;
  final String? storesError;

  StoreDatedFilterState copyWith({
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
    bool? isLoadingStores,
    String? storesError,
  }) {
    return StoreDatedFilterState(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
      isLoadingStores: isLoadingStores ?? this.isLoadingStores,
      storesError: storesError ?? this.storesError,
    );
  }

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    reportType,
    unit,
    includeZero,
    period,
    dateFrom,
    dateTo,
    isLoadingStores,
    storesError,
  ];
}

class StoreInventoryDatedLoading extends StoreDatedFilterState {
  const StoreInventoryDatedLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryDatedSuccess extends StoreDatedFilterState {
  const StoreInventoryDatedSuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<InventoryItemModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreInventoryDatedSuccess copyWithSuccess({
    List<InventoryItemModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    InventoryReportType? reportType,
    String? selectedStoreCode,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return StoreInventoryDatedSuccess(
      stores: stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class StoreInventoryDatedEmpty extends StoreDatedFilterState {
  const StoreInventoryDatedEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryDatedFailure extends StoreDatedFilterState {
  const StoreInventoryDatedFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Inventory Dated Cost (جرد المخزن بالتكلفة خلال فترة) ───────────────

class StoreDatedCostFilterState extends StoresState {
  const StoreDatedCostFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.reportType,
    required this.unit,
    required this.includeZero,
    required this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryReportType reportType;
  final InventoryUnit unit;
  final bool includeZero;
  final int period;
  final String? dateFrom;
  final String? dateTo;
  final bool isLoadingStores;
  final String? storesError;

  StoreDatedCostFilterState copyWith({
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
    bool? isLoadingStores,
    String? storesError,
  }) {
    return StoreDatedCostFilterState(
      stores: stores ?? this.stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
      isLoadingStores: isLoadingStores ?? this.isLoadingStores,
      storesError: storesError ?? this.storesError,
    );
  }

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    reportType,
    unit,
    includeZero,
    period,
    dateFrom,
    dateTo,
    isLoadingStores,
    storesError,
  ];
}

class StoreInventoryDatedCostLoading extends StoreDatedCostFilterState {
  const StoreInventoryDatedCostLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryDatedCostSuccess extends StoreDatedCostFilterState {
  const StoreInventoryDatedCostSuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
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

  StoreInventoryDatedCostSuccess copyWithSuccess({
    List<InventoryCostItemModel>? items,
    String? costSum,
    bool? hasReachedMax,
    bool? isLoadingMore,
    InventoryReportType? reportType,
    String? selectedStoreCode,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return StoreInventoryDatedCostSuccess(
      stores: stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class StoreInventoryDatedCostEmpty extends StoreDatedCostFilterState {
  const StoreInventoryDatedCostEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreInventoryDatedCostFailure extends StoreDatedCostFilterState {
  const StoreInventoryDatedCostFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.reportType,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Store Movement Count (حركة المخزن) ───────────────────────────────────

class StoreMovementFilterState extends StoresState {
  const StoreMovementFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.unit,
    required this.includeZero,
    required this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryUnit unit;
  final bool includeZero;
  final int period;
  final String? dateFrom;
  final String? dateTo;
  final bool isLoadingStores;
  final String? storesError;

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    unit,
    includeZero,
    period,
    dateFrom,
    dateTo,
    isLoadingStores,
    storesError,
  ];
}

class StoreMovementLoading extends StoreMovementFilterState {
  const StoreMovementLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreMovementSuccess extends StoreMovementFilterState {
  const StoreMovementSuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<StoreMovementItemModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreMovementSuccess copyWithSuccess({
    List<StoreMovementItemModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? selectedStoreCode,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return StoreMovementSuccess(
      stores: stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class StoreMovementEmpty extends StoreMovementFilterState {
  const StoreMovementEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreMovementFailure extends StoreMovementFilterState {
  const StoreMovementFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

class StoreMovementCostFilterState extends StoresState {
  const StoreMovementCostFilterState({
    required this.stores,
    required this.selectedStoreCode,
    required this.unit,
    required this.includeZero,
    required this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryUnit unit;
  final bool includeZero;
  final int period;
  final String? dateFrom;
  final String? dateTo;
  final bool isLoadingStores;
  final String? storesError;

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    unit,
    includeZero,
    period,
    dateFrom,
    dateTo,
    isLoadingStores,
    storesError,
  ];
}

class StoreMovementCostLoading extends StoreMovementCostFilterState {
  const StoreMovementCostLoading({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreMovementCostSuccess extends StoreMovementCostFilterState {
  const StoreMovementCostSuccess({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.costSum,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<StoreMovementCostItemModel> items;
  final String costSum;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreMovementCostSuccess copyWithSuccess({
    List<StoreMovementCostItemModel>? items,
    String? costSum,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? selectedStoreCode,
    InventoryUnit? unit,
    bool? includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return StoreMovementCostSuccess(
      stores: stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class StoreMovementCostEmpty extends StoreMovementCostFilterState {
  const StoreMovementCostEmpty({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreMovementCostFailure extends StoreMovementCostFilterState {
  const StoreMovementCostFailure({
    required super.stores,
    required super.selectedStoreCode,
    required super.unit,
    required super.includeZero,
    required super.period,
    super.dateFrom,
    super.dateTo,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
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

// ─── Store Balances by Store (أرصدة حسب المخزن) ─────────────────────────

class StoreBalancesFilterState extends StoresState {
  const StoreBalancesFilterState({
    required this.stores,
    required this.selectedStoreCode,
    this.isLoadingStores = false,
    this.storesError,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final bool isLoadingStores;
  final String? storesError;

  @override
  List<Object?> get props => [
    stores,
    selectedStoreCode,
    isLoadingStores,
    storesError,
  ];
}

class StoreBalancesLoading extends StoreBalancesFilterState {
  const StoreBalancesLoading({
    required super.stores,
    required super.selectedStoreCode,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreBalancesSuccess extends StoreBalancesFilterState {
  const StoreBalancesSuccess({
    required super.stores,
    required super.selectedStoreCode,
    super.isLoadingStores,
    super.storesError,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<StoreBalanceItemModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  StoreBalancesSuccess copyWithSuccess({
    List<StoreBalanceItemModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? selectedStoreCode,
  }) {
    return StoreBalancesSuccess(
      stores: stores,
      selectedStoreCode: selectedStoreCode ?? this.selectedStoreCode,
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

class StoreBalancesEmpty extends StoreBalancesFilterState {
  const StoreBalancesEmpty({
    required super.stores,
    required super.selectedStoreCode,
    super.isLoadingStores,
    super.storesError,
  });
}

class StoreBalancesFailure extends StoreBalancesFilterState {
  const StoreBalancesFailure({
    required super.stores,
    required super.selectedStoreCode,
    super.isLoadingStores,
    super.storesError,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Item Sales Totals (إجمالي مبيعات الأصناف) ─────────────────────────

class ItemSalesTotalsFilterState extends StoresState {
  const ItemSalesTotalsFilterState({
    required this.period,
    this.dateFrom,
    this.dateTo,
  });

  final int period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [period, dateFrom, dateTo];
}

class ItemSalesTotalsLoading extends ItemSalesTotalsFilterState {
  const ItemSalesTotalsLoading({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemSalesTotalsSuccess extends ItemSalesTotalsFilterState {
  const ItemSalesTotalsSuccess({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<ItemSalesTotalModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  ItemSalesTotalsSuccess copyWithSuccess({
    List<ItemSalesTotalModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return ItemSalesTotalsSuccess(
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class ItemSalesTotalsEmpty extends ItemSalesTotalsFilterState {
  const ItemSalesTotalsEmpty({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemSalesTotalsFailure extends ItemSalesTotalsFilterState {
  const ItemSalesTotalsFailure({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Item Sales Totals By Unit (إجمالي مبيعات الأصناف بالوحدة) ──────────

class ItemSalesTotalsByUnitFilterState extends StoresState {
  const ItemSalesTotalsByUnitFilterState({
    required this.period,
    this.dateFrom,
    this.dateTo,
  });

  final int period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [period, dateFrom, dateTo];
}

class ItemSalesTotalsByUnitLoading extends ItemSalesTotalsByUnitFilterState {
  const ItemSalesTotalsByUnitLoading({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemSalesTotalsByUnitSuccess extends ItemSalesTotalsByUnitFilterState {
  const ItemSalesTotalsByUnitSuccess({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<ItemSalesTotalModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  ItemSalesTotalsByUnitSuccess copyWithSuccess({
    List<ItemSalesTotalModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return ItemSalesTotalsByUnitSuccess(
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class ItemSalesTotalsByUnitEmpty extends ItemSalesTotalsByUnitFilterState {
  const ItemSalesTotalsByUnitEmpty({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemSalesTotalsByUnitFailure extends ItemSalesTotalsByUnitFilterState {
  const ItemSalesTotalsByUnitFailure({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

// ─── Item Purchase Totals (إجمالي مشتريات الأصناف) ──────────────────────

class ItemPurchaseTotalsFilterState extends StoresState {
  const ItemPurchaseTotalsFilterState({
    required this.period,
    this.dateFrom,
    this.dateTo,
  });

  final int period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [period, dateFrom, dateTo];
}

class ItemPurchaseTotalsLoading extends ItemPurchaseTotalsFilterState {
  const ItemPurchaseTotalsLoading({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemPurchaseTotalsSuccess extends ItemPurchaseTotalsFilterState {
  const ItemPurchaseTotalsSuccess({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<ItemPurchaseTotalModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  ItemPurchaseTotalsSuccess copyWithSuccess({
    List<ItemPurchaseTotalModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool clearCustomDates = false,
  }) {
    return ItemPurchaseTotalsSuccess(
      period: period ?? this.period,
      dateFrom: clearCustomDates ? null : (dateFrom ?? this.dateFrom),
      dateTo: clearCustomDates ? null : (dateTo ?? this.dateTo),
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

class ItemPurchaseTotalsEmpty extends ItemPurchaseTotalsFilterState {
  const ItemPurchaseTotalsEmpty({
    required super.period,
    super.dateFrom,
    super.dateTo,
  });
}

class ItemPurchaseTotalsFailure extends ItemPurchaseTotalsFilterState {
  const ItemPurchaseTotalsFailure({
    required super.period,
    super.dateFrom,
    super.dateTo,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}
