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
  const SalesNetLoading({
    this.groupBy = ReportGroupByHelper.defaultGroupBy,
    this.includeReturns = true,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final String groupBy;
  final bool includeReturns;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    groupBy,
    includeReturns,
    period,
    dateFrom,
    dateTo,
  ];
}

class SalesNetSuccess extends SalesState {
  const SalesNetSuccess({
    required this.buckets,
    required this.groupBy,
    required this.includeReturns,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<SalesNetBucketModel> buckets;
  final String groupBy;
  final bool includeReturns;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    buckets,
    groupBy,
    includeReturns,
    period,
    dateFrom,
    dateTo,
  ];
}

class SalesNetEmpty extends SalesState {
  const SalesNetEmpty({
    required this.groupBy,
    required this.includeReturns,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final String groupBy;
  final bool includeReturns;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    groupBy,
    includeReturns,
    period,
    dateFrom,
    dateTo,
  ];
}

class SalesNetFailure extends SalesState {
  const SalesNetFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesReturnsLoading extends SalesState {
  const SalesReturnsLoading({
    this.groupBy = ReportGroupByHelper.defaultGroupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [groupBy, period, dateFrom, dateTo];
}

class SalesReturnsSuccess extends SalesState {
  const SalesReturnsSuccess({
    required this.buckets,
    required this.groupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<SalesNetBucketModel> buckets;
  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [buckets, groupBy, period, dateFrom, dateTo];
}

class SalesReturnsEmpty extends SalesState {
  const SalesReturnsEmpty({
    required this.groupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [groupBy, period, dateFrom, dateTo];
}

class SalesReturnsFailure extends SalesState {
  const SalesReturnsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesItemsMovementLoading extends SalesState {
  const SalesItemsMovementLoading();
}

class SalesItemsMovementSuccess extends SalesState {
  const SalesItemsMovementSuccess({
    required this.items,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SalesItemMovementModel> items;
  final SalesItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SalesItemsMovementSuccess copyWith({
    List<SalesItemMovementModel>? items,
    SalesItemsMovementTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SalesItemsMovementSuccess(
      items: items ?? this.items,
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
    items,
    totals,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class SalesItemsMovementEmpty extends SalesState {
  const SalesItemsMovementEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final SalesItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class SalesItemsMovementFailure extends SalesState {
  const SalesItemsMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesSessionsLoading extends SalesState {
  const SalesSessionsLoading();
}

class SalesSessionsSuccess extends SalesState {
  const SalesSessionsSuccess({
    required this.sessions,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SalesSessionModel> sessions;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SalesSessionsSuccess copyWith({
    List<SalesSessionModel>? sessions,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SalesSessionsSuccess(
      sessions: sessions ?? this.sessions,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    sessions,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class SalesSessionsEmpty extends SalesState {
  const SalesSessionsEmpty({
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

class SalesSessionsFailure extends SalesState {
  const SalesSessionsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SalesSessionDetailLoading extends SalesState {
  const SalesSessionDetailLoading();
}

class SalesSessionDetailSuccess extends SalesState {
  const SalesSessionDetailSuccess(this.detail);

  final SalesSessionDetailModel detail;

  @override
  List<Object?> get props => [detail];
}

class SalesSessionDetailFailure extends SalesState {
  const SalesSessionDetailFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
