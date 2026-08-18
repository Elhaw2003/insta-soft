import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_movement_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_total_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_bucket_model.dart';
import 'package:insta_soft_app/core/helpers/report_group_by_helper.dart';
import 'package:insta_soft_app/features/purchases/data/repo/purchases_repo.dart';

part 'purchases_state.dart';

class PurchasesCubit extends Cubit<PurchasesState> {
  PurchasesCubit(this._repo) : super(const PurchasesInitial());

  final PurchasesRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = CustomerPeriodHelper.defaultPeriod;

  int _invoicesPeriod = defaultPeriod;
  String? _invoicesDateFrom;
  String? _invoicesDateTo;
  int _invoicesCurrentPage = 1;
  int _invoicesLastPage = 1;
  bool _isLoadingMoreInvoices = false;
  final List<PurchaseInvoiceModel> _invoices = [];
  PurchaseInvoicesTotalsModel? _invoicesTotals;

  int _netPeriod = defaultPeriod;
  String? _netDateFrom;
  String? _netDateTo;
  bool _includeReturns = false;
  String _groupBy = ReportGroupByHelper.defaultGroupBy;

  int _returnInvoicesPeriod = defaultPeriod;
  String? _returnInvoicesDateFrom;
  String? _returnInvoicesDateTo;
  int _returnInvoicesCurrentPage = 1;
  int _returnInvoicesLastPage = 1;
  bool _isLoadingMoreReturnInvoices = false;
  final List<PurchaseInvoiceModel> _returnInvoices = [];
  PurchaseInvoicesTotalsModel? _returnInvoicesTotals;

  int _returnsNetPeriod = defaultPeriod;
  String? _returnsNetDateFrom;
  String? _returnsNetDateTo;
  String _returnsNetGroupBy = ReportGroupByHelper.defaultGroupBy;

  int _itemsMovementPeriod = defaultPeriod;
  String? _itemsMovementDateFrom;
  String? _itemsMovementDateTo;
  int _itemsMovementCurrentPage = 1;
  int _itemsMovementLastPage = 1;
  bool _isLoadingMoreItemsMovement = false;
  final List<PurchaseItemMovementModel> _itemsMovement = [];
  PurchaseItemsMovementTotalsModel? _itemsMovementTotals;

  int _returnItemsMovementPeriod = defaultPeriod;
  String? _returnItemsMovementDateFrom;
  String? _returnItemsMovementDateTo;
  int _returnItemsMovementCurrentPage = 1;
  int _returnItemsMovementLastPage = 1;
  bool _isLoadingMoreReturnItemsMovement = false;
  final List<PurchaseItemMovementModel> _returnItemsMovement = [];
  PurchaseItemsMovementTotalsModel? _returnItemsMovementTotals;

  int _itemTotalsPeriod = defaultPeriod;
  String? _itemTotalsDateFrom;
  String? _itemTotalsDateTo;
  int _itemTotalsCurrentPage = 1;
  int _itemTotalsLastPage = 1;
  bool _isLoadingMoreItemTotals = false;
  final List<PurchaseItemTotalModel> _itemTotals = [];

  Future<void> loadPurchaseInvoices({bool forceRefresh = false}) async {
    _invoicesPeriod = defaultPeriod;
    _invoicesDateFrom = null;
    _invoicesDateTo = null;
    await _loadInvoicesInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeInvoicesPeriod(int period) async {
    _invoicesPeriod = period;
    _invoicesDateFrom = null;
    _invoicesDateTo = null;
    await _loadInvoicesInitial();
  }

  Future<void> changeInvoicesDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _invoicesDateFrom = dateFrom;
    _invoicesDateTo = dateTo;
    await _loadInvoicesInitial();
  }

  Future<void> retryPurchaseInvoices() =>
      _loadInvoicesInitial(forceRefresh: true);

  Future<void> loadMoreInvoices() async {
    if (_isLoadingMoreInvoices) return;
    if (_invoicesCurrentPage >= _invoicesLastPage) return;
    if (state is! PurchaseInvoicesSuccess) return;

    _isLoadingMoreInvoices = true;
    final currentState = state as PurchaseInvoicesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchInvoicesPage(page: _invoicesCurrentPage + 1, append: true);
    _isLoadingMoreInvoices = false;
  }

  Future<void> loadPurchaseNet({bool forceRefresh = false}) async {
    _netPeriod = defaultPeriod;
    _netDateFrom = null;
    _netDateTo = null;
    _includeReturns = false;
    _groupBy = ReportGroupByHelper.defaultGroupBy;
    await _fetchPurchaseNet(forceRefresh: forceRefresh);
  }

  Future<void> changeNetPeriod(int period) async {
    _netPeriod = period;
    _netDateFrom = null;
    _netDateTo = null;
    await _fetchPurchaseNet();
  }

  Future<void> changeNetDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _netDateFrom = dateFrom;
    _netDateTo = dateTo;
    await _fetchPurchaseNet();
  }

  Future<void> changeNetGroupBy(String groupBy) async {
    _groupBy = groupBy;
    await _fetchPurchaseNet();
  }

  Future<void> changeIncludeReturns(bool includeReturns) async {
    _includeReturns = includeReturns;
    await _fetchPurchaseNet();
  }

  Future<void> retryPurchaseNet() => _fetchPurchaseNet(forceRefresh: true);

  Future<void> loadPurchaseReturnInvoices({bool forceRefresh = false}) async {
    _returnInvoicesPeriod = defaultPeriod;
    _returnInvoicesDateFrom = null;
    _returnInvoicesDateTo = null;
    await _loadReturnInvoicesInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeReturnInvoicesPeriod(int period) async {
    _returnInvoicesPeriod = period;
    _returnInvoicesDateFrom = null;
    _returnInvoicesDateTo = null;
    await _loadReturnInvoicesInitial();
  }

  Future<void> changeReturnInvoicesDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _returnInvoicesDateFrom = dateFrom;
    _returnInvoicesDateTo = dateTo;
    await _loadReturnInvoicesInitial();
  }

  Future<void> retryPurchaseReturnInvoices() =>
      _loadReturnInvoicesInitial(forceRefresh: true);

  Future<void> loadMoreReturnInvoices() async {
    if (_isLoadingMoreReturnInvoices) return;
    if (_returnInvoicesCurrentPage >= _returnInvoicesLastPage) return;
    if (state is! PurchaseReturnInvoicesSuccess) return;

    _isLoadingMoreReturnInvoices = true;
    final currentState = state as PurchaseReturnInvoicesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchReturnInvoicesPage(
      page: _returnInvoicesCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreReturnInvoices = false;
  }

  Future<void> loadPurchaseReturnsNet({bool forceRefresh = false}) async {
    _returnsNetPeriod = defaultPeriod;
    _returnsNetDateFrom = null;
    _returnsNetDateTo = null;
    _returnsNetGroupBy = ReportGroupByHelper.defaultGroupBy;
    await _fetchPurchaseReturnsNet(forceRefresh: forceRefresh);
  }

  Future<void> changeReturnsNetPeriod(int period) async {
    _returnsNetPeriod = period;
    _returnsNetDateFrom = null;
    _returnsNetDateTo = null;
    await _fetchPurchaseReturnsNet();
  }

  Future<void> changeReturnsNetDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _returnsNetDateFrom = dateFrom;
    _returnsNetDateTo = dateTo;
    await _fetchPurchaseReturnsNet();
  }

  Future<void> changeReturnsNetGroupBy(String groupBy) async {
    _returnsNetGroupBy = groupBy;
    await _fetchPurchaseReturnsNet();
  }

  Future<void> retryPurchaseReturnsNet() =>
      _fetchPurchaseReturnsNet(forceRefresh: true);

  Future<void> loadPurchaseItemsMovement({bool forceRefresh = false}) async {
    _itemsMovementPeriod = defaultPeriod;
    _itemsMovementDateFrom = null;
    _itemsMovementDateTo = null;
    await _loadItemsMovementInitial(forceRefresh: forceRefresh);
  }

  Future<void> changePurchaseItemsMovementPeriod(int period) async {
    _itemsMovementPeriod = period;
    _itemsMovementDateFrom = null;
    _itemsMovementDateTo = null;
    await _loadItemsMovementInitial();
  }

  Future<void> changePurchaseItemsMovementDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _itemsMovementDateFrom = dateFrom;
    _itemsMovementDateTo = dateTo;
    await _loadItemsMovementInitial();
  }

  Future<void> retryPurchaseItemsMovement() =>
      _loadItemsMovementInitial(forceRefresh: true);

  Future<void> loadMorePurchaseItemsMovement() async {
    if (_isLoadingMoreItemsMovement) return;
    if (_itemsMovementCurrentPage >= _itemsMovementLastPage) return;
    if (state is! PurchaseItemsMovementSuccess) return;

    _isLoadingMoreItemsMovement = true;
    final currentState = state as PurchaseItemsMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchItemsMovementPage(
      page: _itemsMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreItemsMovement = false;
  }

  Future<void> loadPurchaseReturnItemsMovement({
    bool forceRefresh = false,
  }) async {
    _returnItemsMovementPeriod = defaultPeriod;
    _returnItemsMovementDateFrom = null;
    _returnItemsMovementDateTo = null;
    await _loadReturnItemsMovementInitial(forceRefresh: forceRefresh);
  }

  Future<void> changePurchaseReturnItemsMovementPeriod(int period) async {
    _returnItemsMovementPeriod = period;
    _returnItemsMovementDateFrom = null;
    _returnItemsMovementDateTo = null;
    await _loadReturnItemsMovementInitial();
  }

  Future<void> changePurchaseReturnItemsMovementDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _returnItemsMovementDateFrom = dateFrom;
    _returnItemsMovementDateTo = dateTo;
    await _loadReturnItemsMovementInitial();
  }

  Future<void> retryPurchaseReturnItemsMovement() =>
      _loadReturnItemsMovementInitial(forceRefresh: true);

  Future<void> loadMorePurchaseReturnItemsMovement() async {
    if (_isLoadingMoreReturnItemsMovement) return;
    if (_returnItemsMovementCurrentPage >= _returnItemsMovementLastPage) {
      return;
    }
    if (state is! PurchaseReturnItemsMovementSuccess) return;

    _isLoadingMoreReturnItemsMovement = true;
    final currentState = state as PurchaseReturnItemsMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchReturnItemsMovementPage(
      page: _returnItemsMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreReturnItemsMovement = false;
  }

  Future<void> loadPurchaseItemTotals({bool forceRefresh = false}) async {
    _itemTotalsPeriod = defaultPeriod;
    _itemTotalsDateFrom = null;
    _itemTotalsDateTo = null;
    await _loadItemTotalsInitial(forceRefresh: forceRefresh);
  }

  Future<void> changePurchaseItemTotalsPeriod(int period) async {
    _itemTotalsPeriod = period;
    _itemTotalsDateFrom = null;
    _itemTotalsDateTo = null;
    await _loadItemTotalsInitial();
  }

  Future<void> changePurchaseItemTotalsDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _itemTotalsDateFrom = dateFrom;
    _itemTotalsDateTo = dateTo;
    await _loadItemTotalsInitial();
  }

  Future<void> retryPurchaseItemTotals() =>
      _loadItemTotalsInitial(forceRefresh: true);

  Future<void> loadMorePurchaseItemTotals() async {
    if (_isLoadingMoreItemTotals) return;
    if (_itemTotalsCurrentPage >= _itemTotalsLastPage) return;
    if (state is! PurchaseItemTotalsSuccess) return;

    _isLoadingMoreItemTotals = true;
    final currentState = state as PurchaseItemTotalsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchItemTotalsPage(
      page: _itemTotalsCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreItemTotals = false;
  }

  Future<void> _loadInvoicesInitial({bool forceRefresh = false}) async {
    _invoicesCurrentPage = 1;
    _invoices.clear();
    _invoicesTotals = null;

    final hasCustomDates =
        _invoicesDateFrom != null &&
        _invoicesDateFrom!.isNotEmpty &&
        _invoicesDateTo != null &&
        _invoicesDateTo!.isNotEmpty;
    final canUseCache = !hasCustomDates && _invoicesPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseInvoices();
      if (cached != null) {
        _invoicesCurrentPage = cached.meta.currentPage;
        _invoicesLastPage = cached.meta.lastPage;
        _invoicesTotals = cached.totals;
        _invoices.addAll(cached.data);

        if (_invoices.isEmpty) {
          emit(
            PurchaseInvoicesEmpty(
              totals: _invoicesTotals,
              period: _invoicesPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseInvoicesSuccess(
              invoices: List.unmodifiable(_invoices),
              totals: _invoicesTotals,
              period: _invoicesPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _invoicesCurrentPage >= _invoicesLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchInvoicesPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const PurchaseInvoicesLoading());
    await _fetchInvoicesPage(page: 1, append: false);
  }

  Future<void> _fetchInvoicesPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _invoicesDateFrom != null &&
        _invoicesDateFrom!.isNotEmpty &&
        _invoicesDateTo != null &&
        _invoicesDateTo!.isNotEmpty;

    final result = await _repo.getPurchaseInvoices(
      period: _invoicesPeriod,
      dateFrom: hasCustomDates ? _invoicesDateFrom : null,
      dateTo: hasCustomDates ? _invoicesDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseInvoicesSuccess ||
                state is PurchaseInvoicesEmpty)) {
          return;
        }
        if (append && _invoices.isNotEmpty) {
          emit(
            PurchaseInvoicesSuccess(
              invoices: List.unmodifiable(_invoices),
              totals: _invoicesTotals,
              period: hasCustomDates ? null : _invoicesPeriod,
              dateFrom: hasCustomDates ? _invoicesDateFrom : null,
              dateTo: hasCustomDates ? _invoicesDateTo : null,
              hasReachedMax: _invoicesCurrentPage >= _invoicesLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(PurchaseInvoicesFailure(failure.message));
      },
      (response) {
        _invoicesCurrentPage = response.meta.currentPage;
        _invoicesLastPage = response.meta.lastPage;
        _invoicesTotals = response.totals;

        if (append) {
          _invoices.addAll(response.data);
        } else {
          _invoices
            ..clear()
            ..addAll(response.data);
        }

        if (_invoices.isEmpty) {
          emit(
            PurchaseInvoicesEmpty(
              totals: _invoicesTotals,
              period: hasCustomDates ? null : _invoicesPeriod,
              dateFrom: hasCustomDates ? _invoicesDateFrom : null,
              dateTo: hasCustomDates ? _invoicesDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseInvoicesSuccess(
            invoices: List.unmodifiable(_invoices),
            totals: _invoicesTotals,
            period: hasCustomDates ? null : _invoicesPeriod,
            dateFrom: hasCustomDates ? _invoicesDateFrom : null,
            dateTo: hasCustomDates ? _invoicesDateTo : null,
            hasReachedMax: _invoicesCurrentPage >= _invoicesLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchPurchaseNet({bool forceRefresh = false}) async {
    final hasCustomDates =
        _netDateFrom != null &&
        _netDateFrom!.isNotEmpty &&
        _netDateTo != null &&
        _netDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates &&
        _netPeriod == defaultPeriod &&
        _groupBy == ReportGroupByHelper.defaultGroupBy &&
        !_includeReturns;
    var keepCurrentOnFailure = false;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseNet();
      if (cached != null) {
        if (cached.data.isEmpty) {
          emit(
            PurchaseNetEmpty(
              includeReturns: _includeReturns,
              groupBy: _groupBy,
              period: _netPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseNetSuccess(
              buckets: List.unmodifiable(cached.data),
              includeReturns: _includeReturns,
              groupBy: _groupBy,
              period: _netPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        }
        keepCurrentOnFailure = true;
      }
    }

    if (!keepCurrentOnFailure) {
      emit(
        PurchaseNetLoading(
          groupBy: _groupBy,
          includeReturns: _includeReturns,
          period: hasCustomDates ? null : _netPeriod,
          dateFrom: hasCustomDates ? _netDateFrom : null,
          dateTo: hasCustomDates ? _netDateTo : null,
        ),
      );
    }

    final result = await _repo.getPurchaseNet(
      groupBy: _groupBy,
      includeReturns: _includeReturns,
      period: _netPeriod,
      dateFrom: hasCustomDates ? _netDateFrom : null,
      dateTo: hasCustomDates ? _netDateTo : null,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseNetSuccess || state is PurchaseNetEmpty)) {
          return;
        }
        emit(PurchaseNetFailure(failure.message));
      },
      (response) {
        if (response.data.isEmpty) {
          emit(
            PurchaseNetEmpty(
              includeReturns: _includeReturns,
              groupBy: _groupBy,
              period: hasCustomDates ? null : _netPeriod,
              dateFrom: hasCustomDates ? _netDateFrom : null,
              dateTo: hasCustomDates ? _netDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseNetSuccess(
            buckets: List.unmodifiable(response.data),
            includeReturns: _includeReturns,
            groupBy: _groupBy,
            period: hasCustomDates ? null : _netPeriod,
            dateFrom: hasCustomDates ? _netDateFrom : null,
            dateTo: hasCustomDates ? _netDateTo : null,
          ),
        );
      },
    );
  }

  Future<void> _loadReturnInvoicesInitial({bool forceRefresh = false}) async {
    _returnInvoicesCurrentPage = 1;
    _returnInvoices.clear();
    _returnInvoicesTotals = null;

    final hasCustomDates =
        _returnInvoicesDateFrom != null &&
        _returnInvoicesDateFrom!.isNotEmpty &&
        _returnInvoicesDateTo != null &&
        _returnInvoicesDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _returnInvoicesPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseReturnInvoices();
      if (cached != null) {
        _returnInvoicesCurrentPage = cached.meta.currentPage;
        _returnInvoicesLastPage = cached.meta.lastPage;
        _returnInvoicesTotals = cached.totals;
        _returnInvoices.addAll(cached.data);

        if (_returnInvoices.isEmpty) {
          emit(
            PurchaseReturnInvoicesEmpty(
              totals: _returnInvoicesTotals,
              period: _returnInvoicesPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseReturnInvoicesSuccess(
              invoices: List.unmodifiable(_returnInvoices),
              totals: _returnInvoicesTotals,
              period: _returnInvoicesPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax:
                  _returnInvoicesCurrentPage >= _returnInvoicesLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchReturnInvoicesPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const PurchaseReturnInvoicesLoading());
    await _fetchReturnInvoicesPage(page: 1, append: false);
  }

  Future<void> _fetchReturnInvoicesPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _returnInvoicesDateFrom != null &&
        _returnInvoicesDateFrom!.isNotEmpty &&
        _returnInvoicesDateTo != null &&
        _returnInvoicesDateTo!.isNotEmpty;

    final result = await _repo.getPurchaseReturnInvoices(
      period: _returnInvoicesPeriod,
      dateFrom: hasCustomDates ? _returnInvoicesDateFrom : null,
      dateTo: hasCustomDates ? _returnInvoicesDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseReturnInvoicesSuccess ||
                state is PurchaseReturnInvoicesEmpty)) {
          return;
        }
        if (append && _returnInvoices.isNotEmpty) {
          emit(
            PurchaseReturnInvoicesSuccess(
              invoices: List.unmodifiable(_returnInvoices),
              totals: _returnInvoicesTotals,
              period: hasCustomDates ? null : _returnInvoicesPeriod,
              dateFrom: hasCustomDates ? _returnInvoicesDateFrom : null,
              dateTo: hasCustomDates ? _returnInvoicesDateTo : null,
              hasReachedMax:
                  _returnInvoicesCurrentPage >= _returnInvoicesLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(PurchaseReturnInvoicesFailure(failure.message));
      },
      (response) {
        _returnInvoicesCurrentPage = response.meta.currentPage;
        _returnInvoicesLastPage = response.meta.lastPage;
        _returnInvoicesTotals = response.totals;

        if (append) {
          _returnInvoices.addAll(response.data);
        } else {
          _returnInvoices
            ..clear()
            ..addAll(response.data);
        }

        if (_returnInvoices.isEmpty) {
          emit(
            PurchaseReturnInvoicesEmpty(
              totals: _returnInvoicesTotals,
              period: hasCustomDates ? null : _returnInvoicesPeriod,
              dateFrom: hasCustomDates ? _returnInvoicesDateFrom : null,
              dateTo: hasCustomDates ? _returnInvoicesDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseReturnInvoicesSuccess(
            invoices: List.unmodifiable(_returnInvoices),
            totals: _returnInvoicesTotals,
            period: hasCustomDates ? null : _returnInvoicesPeriod,
            dateFrom: hasCustomDates ? _returnInvoicesDateFrom : null,
            dateTo: hasCustomDates ? _returnInvoicesDateTo : null,
            hasReachedMax:
                _returnInvoicesCurrentPage >= _returnInvoicesLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchPurchaseReturnsNet({bool forceRefresh = false}) async {
    final hasCustomDates =
        _returnsNetDateFrom != null &&
        _returnsNetDateFrom!.isNotEmpty &&
        _returnsNetDateTo != null &&
        _returnsNetDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates &&
        _returnsNetPeriod == defaultPeriod &&
        _returnsNetGroupBy == ReportGroupByHelper.defaultGroupBy;
    var keepCurrentOnFailure = false;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseReturnsNet();
      if (cached != null) {
        if (cached.data.isEmpty) {
          emit(
            PurchaseReturnsNetEmpty(
              groupBy: _returnsNetGroupBy,
              period: _returnsNetPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseReturnsNetSuccess(
              buckets: List.unmodifiable(cached.data),
              groupBy: _returnsNetGroupBy,
              period: _returnsNetPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        }
        keepCurrentOnFailure = true;
      }
    }

    if (!keepCurrentOnFailure) {
      emit(
        PurchaseReturnsNetLoading(
          groupBy: _returnsNetGroupBy,
          period: hasCustomDates ? null : _returnsNetPeriod,
          dateFrom: hasCustomDates ? _returnsNetDateFrom : null,
          dateTo: hasCustomDates ? _returnsNetDateTo : null,
        ),
      );
    }

    final result = await _repo.getPurchaseReturnsNet(
      groupBy: _returnsNetGroupBy,
      period: _returnsNetPeriod,
      dateFrom: hasCustomDates ? _returnsNetDateFrom : null,
      dateTo: hasCustomDates ? _returnsNetDateTo : null,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseReturnsNetSuccess ||
                state is PurchaseReturnsNetEmpty)) {
          return;
        }
        emit(PurchaseReturnsNetFailure(failure.message));
      },
      (response) {
        if (response.data.isEmpty) {
          emit(
            PurchaseReturnsNetEmpty(
              groupBy: _returnsNetGroupBy,
              period: hasCustomDates ? null : _returnsNetPeriod,
              dateFrom: hasCustomDates ? _returnsNetDateFrom : null,
              dateTo: hasCustomDates ? _returnsNetDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseReturnsNetSuccess(
            buckets: List.unmodifiable(response.data),
            groupBy: _returnsNetGroupBy,
            period: hasCustomDates ? null : _returnsNetPeriod,
            dateFrom: hasCustomDates ? _returnsNetDateFrom : null,
            dateTo: hasCustomDates ? _returnsNetDateTo : null,
          ),
        );
      },
    );
  }

  Future<void> _loadItemsMovementInitial({bool forceRefresh = false}) async {
    _itemsMovementCurrentPage = 1;
    _itemsMovement.clear();
    _itemsMovementTotals = null;

    final hasCustomDates =
        _itemsMovementDateFrom != null &&
        _itemsMovementDateFrom!.isNotEmpty &&
        _itemsMovementDateTo != null &&
        _itemsMovementDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _itemsMovementPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseItemsMovement();
      if (cached != null) {
        _itemsMovementCurrentPage = cached.meta.currentPage;
        _itemsMovementLastPage = cached.meta.lastPage;
        _itemsMovementTotals = cached.totals;
        _itemsMovement.addAll(cached.data);

        if (_itemsMovement.isEmpty) {
          emit(
            PurchaseItemsMovementEmpty(
              totals: _itemsMovementTotals,
              period: _itemsMovementPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseItemsMovementSuccess(
              items: List.unmodifiable(_itemsMovement),
              totals: _itemsMovementTotals,
              period: _itemsMovementPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax:
                  _itemsMovementCurrentPage >= _itemsMovementLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchItemsMovementPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const PurchaseItemsMovementLoading());
    await _fetchItemsMovementPage(page: 1, append: false);
  }

  Future<void> _fetchItemsMovementPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _itemsMovementDateFrom != null &&
        _itemsMovementDateFrom!.isNotEmpty &&
        _itemsMovementDateTo != null &&
        _itemsMovementDateTo!.isNotEmpty;

    final result = await _repo.getPurchaseItemsMovement(
      period: _itemsMovementPeriod,
      dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
      dateTo: hasCustomDates ? _itemsMovementDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseItemsMovementSuccess ||
                state is PurchaseItemsMovementEmpty)) {
          return;
        }
        if (append && _itemsMovement.isNotEmpty) {
          emit(
            PurchaseItemsMovementSuccess(
              items: List.unmodifiable(_itemsMovement),
              totals: _itemsMovementTotals,
              period: hasCustomDates ? null : _itemsMovementPeriod,
              dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemsMovementDateTo : null,
              hasReachedMax:
                  _itemsMovementCurrentPage >= _itemsMovementLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(PurchaseItemsMovementFailure(failure.message));
      },
      (response) {
        _itemsMovementCurrentPage = response.meta.currentPage;
        _itemsMovementLastPage = response.meta.lastPage;
        _itemsMovementTotals = response.totals;

        if (append) {
          _itemsMovement.addAll(response.data);
        } else {
          _itemsMovement
            ..clear()
            ..addAll(response.data);
        }

        if (_itemsMovement.isEmpty) {
          emit(
            PurchaseItemsMovementEmpty(
              totals: _itemsMovementTotals,
              period: hasCustomDates ? null : _itemsMovementPeriod,
              dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemsMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseItemsMovementSuccess(
            items: List.unmodifiable(_itemsMovement),
            totals: _itemsMovementTotals,
            period: hasCustomDates ? null : _itemsMovementPeriod,
            dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
            dateTo: hasCustomDates ? _itemsMovementDateTo : null,
            hasReachedMax: _itemsMovementCurrentPage >= _itemsMovementLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _loadReturnItemsMovementInitial({
    bool forceRefresh = false,
  }) async {
    _returnItemsMovementCurrentPage = 1;
    _returnItemsMovement.clear();
    _returnItemsMovementTotals = null;

    final hasCustomDates =
        _returnItemsMovementDateFrom != null &&
        _returnItemsMovementDateFrom!.isNotEmpty &&
        _returnItemsMovementDateTo != null &&
        _returnItemsMovementDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _returnItemsMovementPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseReturnItemsMovement();
      if (cached != null) {
        _returnItemsMovementCurrentPage = cached.meta.currentPage;
        _returnItemsMovementLastPage = cached.meta.lastPage;
        _returnItemsMovementTotals = cached.totals;
        _returnItemsMovement.addAll(cached.data);

        if (_returnItemsMovement.isEmpty) {
          emit(
            PurchaseReturnItemsMovementEmpty(
              totals: _returnItemsMovementTotals,
              period: _returnItemsMovementPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseReturnItemsMovementSuccess(
              items: List.unmodifiable(_returnItemsMovement),
              totals: _returnItemsMovementTotals,
              period: _returnItemsMovementPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax:
                  _returnItemsMovementCurrentPage >=
                  _returnItemsMovementLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchReturnItemsMovementPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const PurchaseReturnItemsMovementLoading());
    await _fetchReturnItemsMovementPage(page: 1, append: false);
  }

  Future<void> _fetchReturnItemsMovementPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _returnItemsMovementDateFrom != null &&
        _returnItemsMovementDateFrom!.isNotEmpty &&
        _returnItemsMovementDateTo != null &&
        _returnItemsMovementDateTo!.isNotEmpty;

    final result = await _repo.getPurchaseReturnItemsMovement(
      period: _returnItemsMovementPeriod,
      dateFrom: hasCustomDates ? _returnItemsMovementDateFrom : null,
      dateTo: hasCustomDates ? _returnItemsMovementDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseReturnItemsMovementSuccess ||
                state is PurchaseReturnItemsMovementEmpty)) {
          return;
        }
        if (append && _returnItemsMovement.isNotEmpty) {
          emit(
            PurchaseReturnItemsMovementSuccess(
              items: List.unmodifiable(_returnItemsMovement),
              totals: _returnItemsMovementTotals,
              period: hasCustomDates ? null : _returnItemsMovementPeriod,
              dateFrom: hasCustomDates ? _returnItemsMovementDateFrom : null,
              dateTo: hasCustomDates ? _returnItemsMovementDateTo : null,
              hasReachedMax:
                  _returnItemsMovementCurrentPage >=
                  _returnItemsMovementLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(PurchaseReturnItemsMovementFailure(failure.message));
      },
      (response) {
        _returnItemsMovementCurrentPage = response.meta.currentPage;
        _returnItemsMovementLastPage = response.meta.lastPage;
        _returnItemsMovementTotals = response.totals;

        if (append) {
          _returnItemsMovement.addAll(response.data);
        } else {
          _returnItemsMovement
            ..clear()
            ..addAll(response.data);
        }

        if (_returnItemsMovement.isEmpty) {
          emit(
            PurchaseReturnItemsMovementEmpty(
              totals: _returnItemsMovementTotals,
              period: hasCustomDates ? null : _returnItemsMovementPeriod,
              dateFrom: hasCustomDates ? _returnItemsMovementDateFrom : null,
              dateTo: hasCustomDates ? _returnItemsMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseReturnItemsMovementSuccess(
            items: List.unmodifiable(_returnItemsMovement),
            totals: _returnItemsMovementTotals,
            period: hasCustomDates ? null : _returnItemsMovementPeriod,
            dateFrom: hasCustomDates ? _returnItemsMovementDateFrom : null,
            dateTo: hasCustomDates ? _returnItemsMovementDateTo : null,
            hasReachedMax:
                _returnItemsMovementCurrentPage >=
                _returnItemsMovementLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _loadItemTotalsInitial({bool forceRefresh = false}) async {
    _itemTotalsCurrentPage = 1;
    _itemTotals.clear();

    final hasCustomDates =
        _itemTotalsDateFrom != null &&
        _itemTotalsDateFrom!.isNotEmpty &&
        _itemTotalsDateTo != null &&
        _itemTotalsDateTo!.isNotEmpty;
    final canUseCache = !hasCustomDates && _itemTotalsPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedPurchaseItemTotals();
      if (cached != null) {
        _itemTotalsCurrentPage = cached.meta.currentPage;
        _itemTotalsLastPage = cached.meta.lastPage;
        _itemTotals.addAll(cached.data);

        if (_itemTotals.isEmpty) {
          emit(
            PurchaseItemTotalsEmpty(
              period: _itemTotalsPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            PurchaseItemTotalsSuccess(
              items: List.unmodifiable(_itemTotals),
              period: _itemTotalsPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _itemTotalsCurrentPage >= _itemTotalsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchItemTotalsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const PurchaseItemTotalsLoading());
    await _fetchItemTotalsPage(page: 1, append: false);
  }

  Future<void> _fetchItemTotalsPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _itemTotalsDateFrom != null &&
        _itemTotalsDateFrom!.isNotEmpty &&
        _itemTotalsDateTo != null &&
        _itemTotalsDateTo!.isNotEmpty;

    final result = await _repo.getPurchaseItemTotals(
      period: _itemTotalsPeriod,
      dateFrom: hasCustomDates ? _itemTotalsDateFrom : null,
      dateTo: hasCustomDates ? _itemTotalsDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is PurchaseItemTotalsSuccess ||
                state is PurchaseItemTotalsEmpty)) {
          return;
        }
        if (append && _itemTotals.isNotEmpty) {
          emit(
            PurchaseItemTotalsSuccess(
              items: List.unmodifiable(_itemTotals),
              period: hasCustomDates ? null : _itemTotalsPeriod,
              dateFrom: hasCustomDates ? _itemTotalsDateFrom : null,
              dateTo: hasCustomDates ? _itemTotalsDateTo : null,
              hasReachedMax: _itemTotalsCurrentPage >= _itemTotalsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(PurchaseItemTotalsFailure(failure.message));
      },
      (response) {
        _itemTotalsCurrentPage = response.meta.currentPage;
        _itemTotalsLastPage = response.meta.lastPage;

        if (append) {
          _itemTotals.addAll(response.data);
        } else {
          _itemTotals
            ..clear()
            ..addAll(response.data);
        }

        if (_itemTotals.isEmpty) {
          emit(
            PurchaseItemTotalsEmpty(
              period: hasCustomDates ? null : _itemTotalsPeriod,
              dateFrom: hasCustomDates ? _itemTotalsDateFrom : null,
              dateTo: hasCustomDates ? _itemTotalsDateTo : null,
            ),
          );
          return;
        }

        emit(
          PurchaseItemTotalsSuccess(
            items: List.unmodifiable(_itemTotals),
            period: hasCustomDates ? null : _itemTotalsPeriod,
            dateFrom: hasCustomDates ? _itemTotalsDateFrom : null,
            dateTo: hasCustomDates ? _itemTotalsDateTo : null,
            hasReachedMax: _itemTotalsCurrentPage >= _itemTotalsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
