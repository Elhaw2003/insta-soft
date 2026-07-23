part of 'purchases_cubit.dart';

abstract class PurchasesState extends Equatable {
  const PurchasesState();

  @override
  List<Object?> get props => [];
}

class PurchasesInitial extends PurchasesState {
  const PurchasesInitial();
}

class PurchaseInvoicesLoading extends PurchasesState {
  const PurchaseInvoicesLoading();
}

class PurchaseInvoicesSuccess extends PurchasesState {
  const PurchaseInvoicesSuccess({
    required this.invoices,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<PurchaseInvoiceModel> invoices;
  final PurchaseInvoicesTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  PurchaseInvoicesSuccess copyWith({
    List<PurchaseInvoiceModel>? invoices,
    PurchaseInvoicesTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PurchaseInvoicesSuccess(
      invoices: invoices ?? this.invoices,
      totals: totals ?? this.totals,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    invoices,
    totals,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class PurchaseInvoicesEmpty extends PurchasesState {
  const PurchaseInvoicesEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final PurchaseInvoicesTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class PurchaseInvoicesFailure extends PurchasesState {
  const PurchaseInvoicesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
