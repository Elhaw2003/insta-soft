part of 'supplier_balances_cubit.dart';

abstract class SupplierBalancesState extends Equatable {
  const SupplierBalancesState();

  @override
  List<Object?> get props => [];
}

class SupplierBalancesInitial extends SupplierBalancesState {
  const SupplierBalancesInitial();
}

class SupplierBalancesLoading extends SupplierBalancesState {
  const SupplierBalancesLoading();
}

class SupplierBalancesSuccess extends SupplierBalancesState {
  const SupplierBalancesSuccess({
    required this.suppliers,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<SupplierBalanceModel> suppliers;
  final SupplierBalancesTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SupplierBalancesSuccess copyWith({
    List<SupplierBalanceModel>? suppliers,
    SupplierBalancesTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SupplierBalancesSuccess(
      suppliers: suppliers ?? this.suppliers,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [suppliers, totals, hasReachedMax, isLoadingMore];
}

class SupplierBalancesEmpty extends SupplierBalancesState {
  const SupplierBalancesEmpty();
}

class SupplierBalancesFailure extends SupplierBalancesState {
  const SupplierBalancesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SupplierTrialBalanceLoading extends SupplierBalancesState {
  const SupplierTrialBalanceLoading();
}

class SupplierTrialBalanceSuccess extends SupplierBalancesState {
  const SupplierTrialBalanceSuccess({
    required this.items,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SupplierTrialBalanceModel> items;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SupplierTrialBalanceSuccess copyWith({
    List<SupplierTrialBalanceModel>? items,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SupplierTrialBalanceSuccess(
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

class SupplierTrialBalanceEmpty extends SupplierBalancesState {
  const SupplierTrialBalanceEmpty({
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

class SupplierTrialBalanceFailure extends SupplierBalancesState {
  const SupplierTrialBalanceFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SupplierAccountMovementLoading extends SupplierBalancesState {
  const SupplierAccountMovementLoading();
}

class SupplierAccountMovementSuccess extends SupplierBalancesState {
  const SupplierAccountMovementSuccess({
    required this.movements,
    required this.openingBalance,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SupplierAccountMovementModel> movements;
  final num openingBalance;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SupplierAccountMovementSuccess copyWith({
    List<SupplierAccountMovementModel>? movements,
    num? openingBalance,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SupplierAccountMovementSuccess(
      movements: movements ?? this.movements,
      openingBalance: openingBalance ?? this.openingBalance,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    movements,
    openingBalance,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class SupplierAccountMovementEmpty extends SupplierBalancesState {
  const SupplierAccountMovementEmpty({
    required this.openingBalance,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final num openingBalance;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [openingBalance, period, dateFrom, dateTo];
}

class SupplierAccountMovementFailure extends SupplierBalancesState {
  const SupplierAccountMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SupplierItemMovementLoading extends SupplierBalancesState {
  const SupplierItemMovementLoading();
}

class SupplierItemMovementSuccess extends SupplierBalancesState {
  const SupplierItemMovementSuccess({
    required this.movements,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<SupplierItemMovementModel> movements;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SupplierItemMovementSuccess copyWith({
    List<SupplierItemMovementModel>? movements,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SupplierItemMovementSuccess(
      movements: movements ?? this.movements,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    movements,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class SupplierItemMovementEmpty extends SupplierBalancesState {
  const SupplierItemMovementEmpty({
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

class SupplierItemMovementFailure extends SupplierBalancesState {
  const SupplierItemMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SupplierLifecycleLoading extends SupplierBalancesState {
  const SupplierLifecycleLoading();
}

class SupplierLifecycleSuccess extends SupplierBalancesState {
  const SupplierLifecycleSuccess({
    required this.mode,
    required this.summaryRows,
    required this.detailedRows,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final SupplierLifecycleMode mode;
  final List<SupplierLifecycleSummaryRow> summaryRows;
  final List<SupplierLifecycleDetailedRow> detailedRows;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SupplierLifecycleSuccess copyWith({
    SupplierLifecycleMode? mode,
    List<SupplierLifecycleSummaryRow>? summaryRows,
    List<SupplierLifecycleDetailedRow>? detailedRows,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SupplierLifecycleSuccess(
      mode: mode ?? this.mode,
      summaryRows: summaryRows ?? this.summaryRows,
      detailedRows: detailedRows ?? this.detailedRows,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    mode,
    summaryRows,
    detailedRows,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class SupplierLifecycleEmpty extends SupplierBalancesState {
  const SupplierLifecycleEmpty({
    required this.mode,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final SupplierLifecycleMode mode;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [mode, period, dateFrom, dateTo];
}

class SupplierLifecycleFailure extends SupplierBalancesState {
  const SupplierLifecycleFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
