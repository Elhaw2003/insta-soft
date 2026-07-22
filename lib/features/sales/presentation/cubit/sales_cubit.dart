import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoice_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoices_response_model.dart';
import 'package:insta_soft_app/features/sales/data/repo/sales_repo.dart';

part 'sales_state.dart';

class SalesCubit extends Cubit<SalesState> {
  SalesCubit(this._repo) : super(const SalesInitial());

  final SalesRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = CustomerPeriodHelper.defaultPeriod;

  int _invoicesPeriod = defaultPeriod;
  String? _invoicesDateFrom;
  String? _invoicesDateTo;
  int _invoicesCurrentPage = 1;
  int _invoicesLastPage = 1;
  bool _isLoadingMoreInvoices = false;
  final List<SalesInvoiceModel> _invoices = [];
  SalesInvoicesTotalsModel? _invoicesTotals;

  Future<void> loadSalesInvoices() async {
    _invoicesPeriod = defaultPeriod;
    _invoicesDateFrom = null;
    _invoicesDateTo = null;
    await _loadInvoicesInitial();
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

  Future<void> retrySalesInvoices() => _loadInvoicesInitial();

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

  Future<void> _loadInvoicesInitial() async {
    _invoicesCurrentPage = 1;
    _invoices.clear();
    _invoicesTotals = null;
    emit(const SalesInvoicesLoading());
    await _fetchInvoicesPage(page: 1, append: false);
  }

  Future<void> _fetchInvoicesPage({
    required int page,
    required bool append,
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
}
