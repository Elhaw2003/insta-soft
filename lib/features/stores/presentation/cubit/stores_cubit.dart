import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';
import 'package:insta_soft_app/features/stores/data/repo/stores_repo.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';

part 'stores_state.dart';

class StoresCubit extends Cubit<StoresState> {
  StoresCubit(this._repo) : super(const StoresInitial());

  final StoresRepo _repo;

  static const int _perPage = 25;

  List<StockStoreModel> _stores = const [];
  String? _selectedStoreCode;
  InventoryReportType _reportType = InventoryReportType.detailed;
  InventoryUnit _unit = InventoryUnit.small;
  bool _includeZero = false;

  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingMore = false;
  final List<InventoryItemModel> _items = [];

  Future<void> loadStores() async {
    emit(
      StoreInventoryReady(
        isLoadingStores: true,
        stores: const [],
        selectedStoreCode: null,
        reportType: _reportType,
        unit: _unit,
        includeZero: _includeZero,
        reportStatus: InventoryReportStatus.loading,
      ),
    );

    final result = await _repo.getStockStores();
    await result.fold(
      (failure) async {
        emit(
          StoreInventoryReady(
            isLoadingStores: false,
            storesError: failure.message,
            stores: const [],
            selectedStoreCode: null,
            reportType: _reportType,
            unit: _unit,
            includeZero: _includeZero,
            reportStatus: InventoryReportStatus.idle,
          ),
        );
      },
      (response) async {
        _stores = List.unmodifiable(response.data);
        _selectedStoreCode = _stores.isNotEmpty ? _stores.first.code : null;

        if (_selectedStoreCode == null) {
          emit(_readyState(reportStatus: InventoryReportStatus.idle));
          return;
        }

        emit(
          _readyState(
            reportStatus: InventoryReportStatus.loading,
            clearReportError: true,
          ),
        );
        await submitInventoryReport();
      },
    );
  }

  void selectStore(String? storeCode) {
    _selectedStoreCode = storeCode;
    if (state is StoreInventoryReady) {
      emit(_readyState(reportStatus: (state as StoreInventoryReady).reportStatus));
    }
  }

  void changeReportType(InventoryReportType type) {
    _reportType = type;
    if (state is StoreInventoryReady) {
      final current = state as StoreInventoryReady;
      emit(
        current.copyWith(
          reportType: _reportType,
          items: List.unmodifiable(_items),
        ),
      );
    }
  }

  void changeUnit(InventoryUnit unit) {
    _unit = unit;
    if (state is StoreInventoryReady) {
      emit(
        (state as StoreInventoryReady).copyWith(
          unit: _unit,
          items: List.unmodifiable(_items),
        ),
      );
    }
  }

  void changeIncludeZero(bool value) {
    _includeZero = value;
    if (state is StoreInventoryReady) {
      emit(
        (state as StoreInventoryReady).copyWith(
          includeZero: _includeZero,
          items: List.unmodifiable(_items),
        ),
      );
    }
  }

  Future<void> submitInventoryReport() async {
    final storeCode = _selectedStoreCode;
    if (storeCode == null || storeCode.isEmpty) {
      emit(
        _readyState(
          reportStatus: InventoryReportStatus.failure,
          reportError: AppStrings.storeRequiredError,
        ),
      );
      return;
    }

    _currentPage = 1;
    _items.clear();
    emit(
      _readyState(
        reportStatus: InventoryReportStatus.loading,
        clearReportError: true,
      ),
    );

    await _fetchInventoryPage(page: 1, append: false);
  }

  Future<void> retryInventoryReport() => submitInventoryReport();

  Future<void> loadMoreInventory() async {
    if (_isLoadingMore) return;
    if (_currentPage >= _lastPage) return;
    if (state is! StoreInventoryReady) return;
    final current = state as StoreInventoryReady;
    if (current.reportStatus != InventoryReportStatus.success) return;

    _isLoadingMore = true;
    emit(current.copyWith(isLoadingMore: true, items: List.unmodifiable(_items)));
    await _fetchInventoryPage(page: _currentPage + 1, append: true);
    _isLoadingMore = false;
  }

  Future<void> _fetchInventoryPage({
    required int page,
    required bool append,
  }) async {
    final storeCode = _selectedStoreCode;
    if (storeCode == null || storeCode.isEmpty) return;

    final result = await _repo.getInventoryCount(
      storeCode: storeCode,
      unit: _unit.apiValue,
      includeZero: _includeZero,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _items.isNotEmpty) {
          emit(
            _readyState(
              reportStatus: InventoryReportStatus.success,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          _readyState(
            reportStatus: InventoryReportStatus.failure,
            reportError: failure.message,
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
          emit(_readyState(reportStatus: InventoryReportStatus.empty));
          return;
        }

        emit(
          _readyState(
            reportStatus: InventoryReportStatus.success,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  StoreInventoryReady _readyState({
    required InventoryReportStatus reportStatus,
    String? reportError,
    bool isLoadingMore = false,
    bool clearReportError = false,
  }) {
    return StoreInventoryReady(
      isLoadingStores: false,
      stores: _stores,
      selectedStoreCode: _selectedStoreCode,
      reportType: _reportType,
      unit: _unit,
      includeZero: _includeZero,
      reportStatus: reportStatus,
      items: List.unmodifiable(_items),
      hasReachedMax: _currentPage >= _lastPage,
      isLoadingMore: isLoadingMore,
      reportError: clearReportError ? null : reportError,
    );
  }
}
