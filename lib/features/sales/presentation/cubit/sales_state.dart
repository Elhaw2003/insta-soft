part of 'sales_cubit.dart';

abstract class SalesState extends Equatable {
  const SalesState();

  @override
  List<Object?> get props => [];
}

class SalesInitial extends SalesState {
  const SalesInitial();
}

class SalesInvoicesLoading extends SalesState {
  const SalesInvoicesLoading();
}

class SalesInvoicesSuccess extends SalesState {
  const SalesInvoicesSuccess({
    required this.invoices,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SalesInvoiceModel> invoices;
  final SalesInvoicesTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SalesInvoicesSuccess copyWith({
    List<SalesInvoiceModel>? invoices,
    SalesInvoicesTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SalesInvoicesSuccess(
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

class SalesInvoicesEmpty extends SalesState {
  const SalesInvoicesEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final SalesInvoicesTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class SalesInvoicesFailure extends SalesState {
  const SalesInvoicesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesNetLoading extends SalesState {
  const SalesNetLoading();
}

class SalesNetSuccess extends SalesState {
  const SalesNetSuccess({
    required this.buckets,
    required this.includeReturns,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<SalesNetBucketModel> buckets;
  final bool includeReturns;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    buckets,
    includeReturns,
    period,
    dateFrom,
    dateTo,
  ];
}

class SalesNetEmpty extends SalesState {
  const SalesNetEmpty({
    required this.includeReturns,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final bool includeReturns;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [includeReturns, period, dateFrom, dateTo];
}

class SalesNetFailure extends SalesState {
  const SalesNetFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesReturnsLoading extends SalesState {
  const SalesReturnsLoading();
}

class SalesReturnsSuccess extends SalesState {
  const SalesReturnsSuccess({
    required this.buckets,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<SalesNetBucketModel> buckets;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [buckets, period, dateFrom, dateTo];
}

class SalesReturnsEmpty extends SalesState {
  const SalesReturnsEmpty({
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [period, dateFrom, dateTo];
}

class SalesReturnsFailure extends SalesState {
  const SalesReturnsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
