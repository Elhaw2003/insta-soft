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

class PurchaseNetLoading extends PurchasesState {
  const PurchaseNetLoading({
    this.groupBy = ReportGroupByHelper.defaultGroupBy,
    this.includeReturns = false,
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

class PurchaseNetSuccess extends PurchasesState {
  const PurchaseNetSuccess({
    required this.buckets,
    required this.includeReturns,
    required this.groupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<PurchaseNetBucketModel> buckets;
  final bool includeReturns;
  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    buckets,
    includeReturns,
    groupBy,
    period,
    dateFrom,
    dateTo,
  ];
}

class PurchaseNetEmpty extends PurchasesState {
  const PurchaseNetEmpty({
    required this.includeReturns,
    required this.groupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final bool includeReturns;
  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [
    includeReturns,
    groupBy,
    period,
    dateFrom,
    dateTo,
  ];
}

class PurchaseNetFailure extends PurchasesState {
  const PurchaseNetFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PurchaseReturnInvoicesLoading extends PurchasesState {
  const PurchaseReturnInvoicesLoading();
}

class PurchaseReturnInvoicesSuccess extends PurchasesState {
  const PurchaseReturnInvoicesSuccess({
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

  PurchaseReturnInvoicesSuccess copyWith({
    List<PurchaseInvoiceModel>? invoices,
    PurchaseInvoicesTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PurchaseReturnInvoicesSuccess(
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

class PurchaseReturnInvoicesEmpty extends PurchasesState {
  const PurchaseReturnInvoicesEmpty({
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

class PurchaseReturnInvoicesFailure extends PurchasesState {
  const PurchaseReturnInvoicesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PurchaseReturnsNetLoading extends PurchasesState {
  const PurchaseReturnsNetLoading({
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

class PurchaseReturnsNetSuccess extends PurchasesState {
  const PurchaseReturnsNetSuccess({
    required this.buckets,
    required this.groupBy,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final List<PurchaseNetBucketModel> buckets;
  final String groupBy;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [buckets, groupBy, period, dateFrom, dateTo];
}

class PurchaseReturnsNetEmpty extends PurchasesState {
  const PurchaseReturnsNetEmpty({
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

class PurchaseReturnsNetFailure extends PurchasesState {
  const PurchaseReturnsNetFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PurchaseItemsMovementLoading extends PurchasesState {
  const PurchaseItemsMovementLoading();
}

class PurchaseItemsMovementSuccess extends PurchasesState {
  const PurchaseItemsMovementSuccess({
    required this.items,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<PurchaseItemMovementModel> items;
  final PurchaseItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  PurchaseItemsMovementSuccess copyWith({
    List<PurchaseItemMovementModel>? items,
    PurchaseItemsMovementTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PurchaseItemsMovementSuccess(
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

class PurchaseItemsMovementEmpty extends PurchasesState {
  const PurchaseItemsMovementEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final PurchaseItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class PurchaseItemsMovementFailure extends PurchasesState {
  const PurchaseItemsMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PurchaseReturnItemsMovementLoading extends PurchasesState {
  const PurchaseReturnItemsMovementLoading();
}

class PurchaseReturnItemsMovementSuccess extends PurchasesState {
  const PurchaseReturnItemsMovementSuccess({
    required this.items,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<PurchaseItemMovementModel> items;
  final PurchaseItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  PurchaseReturnItemsMovementSuccess copyWith({
    List<PurchaseItemMovementModel>? items,
    PurchaseItemsMovementTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PurchaseReturnItemsMovementSuccess(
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

class PurchaseReturnItemsMovementEmpty extends PurchasesState {
  const PurchaseReturnItemsMovementEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final PurchaseItemsMovementTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class PurchaseReturnItemsMovementFailure extends PurchasesState {
  const PurchaseReturnItemsMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PurchaseItemTotalsLoading extends PurchasesState {
  const PurchaseItemTotalsLoading();
}

class PurchaseItemTotalsSuccess extends PurchasesState {
  const PurchaseItemTotalsSuccess({
    required this.items,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<PurchaseItemTotalModel> items;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  PurchaseItemTotalsSuccess copyWith({
    List<PurchaseItemTotalModel>? items,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PurchaseItemTotalsSuccess(
      items: items ?? this.items,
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
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class PurchaseItemTotalsEmpty extends PurchasesState {
  const PurchaseItemTotalsEmpty({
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

class PurchaseItemTotalsFailure extends PurchasesState {
  const PurchaseItemTotalsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
