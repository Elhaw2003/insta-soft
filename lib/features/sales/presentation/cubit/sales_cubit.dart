import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/helpers/report_group_by_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoice_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoices_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_item_movement_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_items_movement_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_bucket_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_detail_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';
import 'package:insta_soft_app/features/sales/data/repo/sales_repo.dart';

part 'sales_state.dart';

class SalesCubit extends Cubit<SalesState> {
  SalesCubit(this._repo) : super(const SalesInitial());

  final SalesRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = CustomerPeriodHelper.defaultPeriod;
  static const String defaultGroupBy = ReportGroupByHelper.defaultGroupBy;

  int _invoicesPeriod = defaultPeriod;
  String? _invoicesDateFrom;
  String? _invoicesDateTo;
  int _invoicesCurrentPage = 1;
  int _invoicesLastPage = 1;
  bool _isLoadingMoreInvoices = false;
  final List<SalesInvoiceModel> _invoices = [];
  SalesInvoicesTotalsModel? _invoicesTotals;

  int _netPeriod = defaultPeriod;
  String? _netDateFrom;
  String? _netDateTo;
  bool _includeReturns = true;
  String _groupBy = defaultGroupBy;

  int _returnsPeriod = defaultPeriod;
  String? _returnsDateFrom;
  String? _returnsDateTo;
  String _returnsGroupBy = defaultGroupBy;

  int _itemsMovementPeriod = defaultPeriod;
  String? _itemsMovementDateFrom;
  String? _itemsMovementDateTo;
  int _itemsMovementCurrentPage = 1;
  int _itemsMovementLastPage = 1;
  bool _isLoadingMoreItemsMovement = false;
  final List<SalesItemMovementModel> _itemsMovement = [];
  SalesItemsMovementTotalsModel? _itemsMovementTotals;

  int _sessionsPeriod = defaultPeriod;
  String? _sessionsDateFrom;
  String? _sessionsDateTo;
  int _sessionsCurrentPage = 1;
  int _sessionsLastPage = 1;
  bool _isLoadingMoreSessions = false;
  final List<SalesSessionModel> _sessions = [];

  Future<void> loadSalesInvoices({bool forceRefresh = false}) async {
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

  Future<void> retrySalesInvoices() =>
      _loadInvoicesInitial(forceRefresh: true);

  Future<void> loadMoreInvoices() async {
    if (_isLoadingMoreInvoices) return;
    if (_invoicesCurrentPage >= _invoicesLastPage) return;
    if (state is! SalesInvoicesSuccess) return;

    _isLoadingMoreInvoices = true;
    final currentState = state as SalesInvoicesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchInvoicesPage(page: _invoicesCurrentPage + 1, append: true);
    _isLoadingMoreInvoices = false;
  }

  Future<void> loadSalesNet({bool forceRefresh = false}) async {
    _netPeriod = defaultPeriod;
    _netDateFrom = null;
    _netDateTo = null;
    _includeReturns = true;
    _groupBy = defaultGroupBy;
    await _fetchSalesNet(forceRefresh: forceRefresh);
  }

  Future<void> changeNetPeriod(int period) async {
    _netPeriod = period;
    _netDateFrom = null;
    _netDateTo = null;
    await _fetchSalesNet();
  }

  Future<void> changeNetDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _netDateFrom = dateFrom;
    _netDateTo = dateTo;
    await _fetchSalesNet();
  }

  Future<void> changeNetGroupBy(String groupBy) async {
    _groupBy = groupBy;
    await _fetchSalesNet();
  }

  Future<void> changeIncludeReturns(bool includeReturns) async {
    _includeReturns = includeReturns;
    await _fetchSalesNet();
  }

  Future<void> retrySalesNet() => _fetchSalesNet(forceRefresh: true);

  Future<void> loadSalesReturns({bool forceRefresh = false}) async {
    _returnsPeriod = defaultPeriod;
    _returnsDateFrom = null;
    _returnsDateTo = null;
    _returnsGroupBy = defaultGroupBy;
    await _fetchSalesReturns(forceRefresh: forceRefresh);
  }

  Future<void> changeReturnsPeriod(int period) async {
    _returnsPeriod = period;
    _returnsDateFrom = null;
    _returnsDateTo = null;
    await _fetchSalesReturns();
  }

  Future<void> changeReturnsDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _returnsDateFrom = dateFrom;
    _returnsDateTo = dateTo;
    await _fetchSalesReturns();
  }

  Future<void> changeReturnsGroupBy(String groupBy) async {
    _returnsGroupBy = groupBy;
    await _fetchSalesReturns();
  }

  Future<void> retrySalesReturns() => _fetchSalesReturns(forceRefresh: true);

  Future<void> loadSalesItemsMovement({bool forceRefresh = false}) async {
    _itemsMovementPeriod = defaultPeriod;
    _itemsMovementDateFrom = null;
    _itemsMovementDateTo = null;
    await _loadItemsMovementInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeItemsMovementPeriod(int period) async {
    _itemsMovementPeriod = period;
    _itemsMovementDateFrom = null;
    _itemsMovementDateTo = null;
    await _loadItemsMovementInitial();
  }

  Future<void> changeItemsMovementDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _itemsMovementDateFrom = dateFrom;
    _itemsMovementDateTo = dateTo;
    await _loadItemsMovementInitial();
  }

  Future<void> retrySalesItemsMovement() =>
      _loadItemsMovementInitial(forceRefresh: true);

  Future<void> loadMoreItemsMovement() async {
    if (_isLoadingMoreItemsMovement) return;
    if (_itemsMovementCurrentPage >= _itemsMovementLastPage) return;
    if (state is! SalesItemsMovementSuccess) return;

    _isLoadingMoreItemsMovement = true;
    final currentState = state as SalesItemsMovementSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchItemsMovementPage(
      page: _itemsMovementCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreItemsMovement = false;
  }

  Future<void> loadSalesSessions({bool forceRefresh = false}) async {
    _sessionsPeriod = defaultPeriod;
    _sessionsDateFrom = null;
    _sessionsDateTo = null;
    await _loadSessionsInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeSessionsPeriod(int period) async {
    _sessionsPeriod = period;
    _sessionsDateFrom = null;
    _sessionsDateTo = null;
    await _loadSessionsInitial();
  }

  Future<void> changeSessionsDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _sessionsDateFrom = dateFrom;
    _sessionsDateTo = dateTo;
    await _loadSessionsInitial();
  }

  Future<void> retrySalesSessions() =>
      _loadSessionsInitial(forceRefresh: true);

  Future<void> loadMoreSessions() async {
    if (_isLoadingMoreSessions) return;
    if (_sessionsCurrentPage >= _sessionsLastPage) return;
    if (state is! SalesSessionsSuccess) return;

    _isLoadingMoreSessions = true;
    final currentState = state as SalesSessionsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchSessionsPage(page: _sessionsCurrentPage + 1, append: true);
    _isLoadingMoreSessions = false;
  }

  Future<void> loadSalesSessionDetail(String num) async {
    emit(const SalesSessionDetailLoading());
    final result = await _repo.getSalesSessionDetail(num: num);
    result.fold(
      (failure) => emit(SalesSessionDetailFailure(failure.message)),
      (detail) => emit(SalesSessionDetailSuccess(detail)),
    );
  }

  Future<void> retrySalesSessionDetail(String num) =>
      loadSalesSessionDetail(num);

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
      final cached = _repo.getCachedSalesInvoices();
      if (cached != null) {
        _invoicesCurrentPage = cached.meta.currentPage;
        _invoicesLastPage = cached.meta.lastPage;
        _invoicesTotals = cached.totals;
        _invoices.addAll(cached.data);

        if (_invoices.isEmpty) {
          emit(
            SalesInvoicesEmpty(
              totals: _invoicesTotals,
              period: _invoicesPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SalesInvoicesSuccess(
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

    emit(const SalesInvoicesLoading());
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

    final result = await _repo.getSalesInvoices(
      period: _invoicesPeriod,
      dateFrom: hasCustomDates ? _invoicesDateFrom : null,
      dateTo: hasCustomDates ? _invoicesDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is SalesInvoicesSuccess || state is SalesInvoicesEmpty)) {
          return;
        }
        if (append && _invoices.isNotEmpty) {
          emit(
            SalesInvoicesSuccess(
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
        emit(SalesInvoicesFailure(failure.message));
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
            SalesInvoicesEmpty(
              totals: _invoicesTotals,
              period: hasCustomDates ? null : _invoicesPeriod,
              dateFrom: hasCustomDates ? _invoicesDateFrom : null,
              dateTo: hasCustomDates ? _invoicesDateTo : null,
            ),
          );
          return;
        }

        emit(
          SalesInvoicesSuccess(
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

  Future<void> _fetchSalesNet({bool forceRefresh = false}) async {
    final hasCustomDates =
        _netDateFrom != null &&
        _netDateFrom!.isNotEmpty &&
        _netDateTo != null &&
        _netDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates &&
        _netPeriod == defaultPeriod &&
        _groupBy == defaultGroupBy &&
        _includeReturns;
    var keepCurrentOnFailure = false;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedSalesNet();
      if (cached != null) {
        if (cached.data.isEmpty) {
          emit(
            SalesNetEmpty(
              groupBy: _groupBy,
              includeReturns: _includeReturns,
              period: _netPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SalesNetSuccess(
              buckets: List.unmodifiable(cached.data),
              groupBy: _groupBy,
              includeReturns: _includeReturns,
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
        SalesNetLoading(
          groupBy: _groupBy,
          includeReturns: _includeReturns,
          period: hasCustomDates ? null : _netPeriod,
          dateFrom: hasCustomDates ? _netDateFrom : null,
          dateTo: hasCustomDates ? _netDateTo : null,
        ),
      );
    }

    final result = await _repo.getSalesNet(
      groupBy: _groupBy,
      includeReturns: _includeReturns,
      period: _netPeriod,
      dateFrom: hasCustomDates ? _netDateFrom : null,
      dateTo: hasCustomDates ? _netDateTo : null,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is SalesNetSuccess || state is SalesNetEmpty)) {
          return;
        }
        emit(SalesNetFailure(failure.message));
      },
      (response) {
        if (response.data.isEmpty) {
          emit(
            SalesNetEmpty(
              groupBy: _groupBy,
              includeReturns: _includeReturns,
              period: hasCustomDates ? null : _netPeriod,
              dateFrom: hasCustomDates ? _netDateFrom : null,
              dateTo: hasCustomDates ? _netDateTo : null,
            ),
          );
          return;
        }

        emit(
          SalesNetSuccess(
            buckets: List.unmodifiable(response.data),
            groupBy: _groupBy,
            includeReturns: _includeReturns,
            period: hasCustomDates ? null : _netPeriod,
            dateFrom: hasCustomDates ? _netDateFrom : null,
            dateTo: hasCustomDates ? _netDateTo : null,
          ),
        );
      },
    );
  }

  Future<void> _fetchSalesReturns({bool forceRefresh = false}) async {
    final hasCustomDates =
        _returnsDateFrom != null &&
        _returnsDateFrom!.isNotEmpty &&
        _returnsDateTo != null &&
        _returnsDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates &&
        _returnsPeriod == defaultPeriod &&
        _returnsGroupBy == defaultGroupBy;
    var keepCurrentOnFailure = false;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedSalesReturns();
      if (cached != null) {
        if (cached.data.isEmpty) {
          emit(
            SalesReturnsEmpty(
              groupBy: _returnsGroupBy,
              period: _returnsPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SalesReturnsSuccess(
              buckets: List.unmodifiable(cached.data),
              groupBy: _returnsGroupBy,
              period: _returnsPeriod,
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
        SalesReturnsLoading(
          groupBy: _returnsGroupBy,
          period: hasCustomDates ? null : _returnsPeriod,
          dateFrom: hasCustomDates ? _returnsDateFrom : null,
          dateTo: hasCustomDates ? _returnsDateTo : null,
        ),
      );
    }

    final result = await _repo.getSalesReturnsNet(
      groupBy: _returnsGroupBy,
      period: _returnsPeriod,
      dateFrom: hasCustomDates ? _returnsDateFrom : null,
      dateTo: hasCustomDates ? _returnsDateTo : null,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is SalesReturnsSuccess || state is SalesReturnsEmpty)) {
          return;
        }
        emit(SalesReturnsFailure(failure.message));
      },
      (response) {
        if (response.data.isEmpty) {
          emit(
            SalesReturnsEmpty(
              groupBy: _returnsGroupBy,
              period: hasCustomDates ? null : _returnsPeriod,
              dateFrom: hasCustomDates ? _returnsDateFrom : null,
              dateTo: hasCustomDates ? _returnsDateTo : null,
            ),
          );
          return;
        }

        emit(
          SalesReturnsSuccess(
            buckets: List.unmodifiable(response.data),
            groupBy: _returnsGroupBy,
            period: hasCustomDates ? null : _returnsPeriod,
            dateFrom: hasCustomDates ? _returnsDateFrom : null,
            dateTo: hasCustomDates ? _returnsDateTo : null,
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
      final cached = _repo.getCachedSalesItemsMovement();
      if (cached != null) {
        _itemsMovementCurrentPage = cached.meta.currentPage;
        _itemsMovementLastPage = cached.meta.lastPage;
        _itemsMovementTotals = cached.totals;
        _itemsMovement.addAll(cached.data);

        if (_itemsMovement.isEmpty) {
          emit(
            SalesItemsMovementEmpty(
              totals: _itemsMovementTotals,
              period: _itemsMovementPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SalesItemsMovementSuccess(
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

    emit(const SalesItemsMovementLoading());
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

    final result = await _repo.getSalesItemsMovement(
      period: _itemsMovementPeriod,
      dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
      dateTo: hasCustomDates ? _itemsMovementDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is SalesItemsMovementSuccess ||
                state is SalesItemsMovementEmpty)) {
          return;
        }
        if (append && _itemsMovement.isNotEmpty) {
          emit(
            SalesItemsMovementSuccess(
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
        emit(SalesItemsMovementFailure(failure.message));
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
            SalesItemsMovementEmpty(
              totals: _itemsMovementTotals,
              period: hasCustomDates ? null : _itemsMovementPeriod,
              dateFrom: hasCustomDates ? _itemsMovementDateFrom : null,
              dateTo: hasCustomDates ? _itemsMovementDateTo : null,
            ),
          );
          return;
        }

        emit(
          SalesItemsMovementSuccess(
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

  Future<void> _loadSessionsInitial({bool forceRefresh = false}) async {
    _sessionsCurrentPage = 1;
    _sessions.clear();

    final hasCustomDates =
        _sessionsDateFrom != null &&
        _sessionsDateFrom!.isNotEmpty &&
        _sessionsDateTo != null &&
        _sessionsDateTo!.isNotEmpty;
    final canUseCache = !hasCustomDates && _sessionsPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedSalesSessions();
      if (cached != null) {
        _sessionsCurrentPage = cached.meta.currentPage;
        _sessionsLastPage = cached.meta.lastPage;
        _sessions.addAll(cached.data);

        if (_sessions.isEmpty) {
          emit(
            SalesSessionsEmpty(
              period: _sessionsPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            SalesSessionsSuccess(
              sessions: List.unmodifiable(_sessions),
              period: _sessionsPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _sessionsCurrentPage >= _sessionsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchSessionsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const SalesSessionsLoading());
    await _fetchSessionsPage(page: 1, append: false);
  }

  Future<void> _fetchSessionsPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _sessionsDateFrom != null &&
        _sessionsDateFrom!.isNotEmpty &&
        _sessionsDateTo != null &&
        _sessionsDateTo!.isNotEmpty;

    final result = await _repo.getSalesSessions(
      period: _sessionsPeriod,
      dateFrom: hasCustomDates ? _sessionsDateFrom : null,
      dateTo: hasCustomDates ? _sessionsDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is SalesSessionsSuccess || state is SalesSessionsEmpty)) {
          return;
        }
        if (append && _sessions.isNotEmpty) {
          emit(
            SalesSessionsSuccess(
              sessions: List.unmodifiable(_sessions),
              period: hasCustomDates ? null : _sessionsPeriod,
              dateFrom: hasCustomDates ? _sessionsDateFrom : null,
              dateTo: hasCustomDates ? _sessionsDateTo : null,
              hasReachedMax: _sessionsCurrentPage >= _sessionsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(SalesSessionsFailure(failure.message));
      },
      (response) {
        _sessionsCurrentPage = response.meta.currentPage;
        _sessionsLastPage = response.meta.lastPage;

        if (append) {
          _sessions.addAll(response.data);
        } else {
          _sessions
            ..clear()
            ..addAll(response.data);
        }

        if (_sessions.isEmpty) {
          emit(
            SalesSessionsEmpty(
              period: hasCustomDates ? null : _sessionsPeriod,
              dateFrom: hasCustomDates ? _sessionsDateFrom : null,
              dateTo: hasCustomDates ? _sessionsDateTo : null,
            ),
          );
          return;
        }

        emit(
          SalesSessionsSuccess(
            sessions: List.unmodifiable(_sessions),
            period: hasCustomDates ? null : _sessionsPeriod,
            dateFrom: hasCustomDates ? _sessionsDateFrom : null,
            dateTo: hasCustomDates ? _sessionsDateTo : null,
            hasReachedMax: _sessionsCurrentPage >= _sessionsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
