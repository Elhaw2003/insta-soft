part of 'stores_cubit.dart';

enum InventoryReportStatus { idle, loading, success, empty, failure }

abstract class StoresState extends Equatable {
  const StoresState();

  @override
  List<Object?> get props => [];
}

class StoresInitial extends StoresState {
  const StoresInitial();
}

class StoreInventoryReady extends StoresState {
  const StoreInventoryReady({
    required this.isLoadingStores,
    required this.stores,
    required this.reportType,
    required this.unit,
    required this.includeZero,
    required this.reportStatus,
    this.storesError,
    this.selectedStoreCode,
    this.items = const [],
    this.hasReachedMax = true,
    this.isLoadingMore = false,
    this.reportError,
  });

  final bool isLoadingStores;
  final String? storesError;
  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final InventoryReportType reportType;
  final InventoryUnit unit;
  final bool includeZero;
  final InventoryReportStatus reportStatus;
  final List<InventoryItemModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;
  final String? reportError;

  StoreInventoryReady copyWith({
    bool? isLoadingStores,
    String? storesError,
    List<StockStoreModel>? stores,
    String? selectedStoreCode,
    bool clearSelectedStore = false,
    InventoryReportType? reportType,
    InventoryUnit? unit,
    bool? includeZero,
    InventoryReportStatus? reportStatus,
    List<InventoryItemModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? reportError,
    bool clearReportError = false,
  }) {
    return StoreInventoryReady(
      isLoadingStores: isLoadingStores ?? this.isLoadingStores,
      storesError: storesError,
      stores: stores ?? this.stores,
      selectedStoreCode: clearSelectedStore
          ? null
          : (selectedStoreCode ?? this.selectedStoreCode),
      reportType: reportType ?? this.reportType,
      unit: unit ?? this.unit,
      includeZero: includeZero ?? this.includeZero,
      reportStatus: reportStatus ?? this.reportStatus,
      items: items ?? this.items,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      reportError: clearReportError ? null : (reportError ?? this.reportError),
    );
  }

  @override
  List<Object?> get props => [
    isLoadingStores,
    storesError,
    stores,
    selectedStoreCode,
    reportType,
    unit,
    includeZero,
    reportStatus,
    items,
    hasReachedMax,
    isLoadingMore,
    reportError,
  ];
}
