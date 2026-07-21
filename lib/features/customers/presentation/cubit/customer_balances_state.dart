part of 'customer_balances_cubit.dart';

abstract class CustomerBalancesState extends Equatable {
  const CustomerBalancesState();

  @override
  List<Object?> get props => [];
}

class CustomerBalancesInitial extends CustomerBalancesState {
  const CustomerBalancesInitial();
}

class CustomerBalancesLoading extends CustomerBalancesState {
  const CustomerBalancesLoading();
}

class CustomerBalancesSuccess extends CustomerBalancesState {
  const CustomerBalancesSuccess({
    required this.customers,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<CustomerBalanceModel> customers;
  final CustomerBalancesTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerBalancesSuccess copyWith({
    List<CustomerBalanceModel>? customers,
    CustomerBalancesTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerBalancesSuccess(
      customers: customers ?? this.customers,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [customers, totals, hasReachedMax, isLoadingMore];
}

class CustomerBalancesEmpty extends CustomerBalancesState {
  const CustomerBalancesEmpty();
}

class CustomerBalancesFailure extends CustomerBalancesState {
  const CustomerBalancesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerStatisticsLoading extends CustomerBalancesState {
  const CustomerStatisticsLoading();
}

class CustomerStatisticsSuccess extends CustomerBalancesState {
  const CustomerStatisticsSuccess({
    required this.statistics,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final CustomerStatisticsModel statistics;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  bool get isCustomRange =>
      dateFrom != null &&
      dateFrom!.isNotEmpty &&
      dateTo != null &&
      dateTo!.isNotEmpty;

  @override
  List<Object?> get props => [statistics, period, dateFrom, dateTo];
}

class CustomerStatisticsFailure extends CustomerBalancesState {
  const CustomerStatisticsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerStatisticsEmpty extends CustomerBalancesState {
  const CustomerStatisticsEmpty();
}

class CustomerEarningsLoading extends CustomerBalancesState {
  const CustomerEarningsLoading();
}

class CustomerEarningsSuccess extends CustomerBalancesState {
  const CustomerEarningsSuccess({
    required this.earnings,
    required this.sort,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<CustomerEarningModel> earnings;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final String sort;
  final bool hasReachedMax;
  final bool isLoadingMore;

  bool get isCustomRange =>
      dateFrom != null &&
      dateFrom!.isNotEmpty &&
      dateTo != null &&
      dateTo!.isNotEmpty;

  CustomerEarningsSuccess copyWith({
    List<CustomerEarningModel>? earnings,
    int? period,
    String? dateFrom,
    String? dateTo,
    String? sort,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerEarningsSuccess(
      earnings: earnings ?? this.earnings,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      sort: sort ?? this.sort,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    earnings,
    period,
    dateFrom,
    dateTo,
    sort,
    hasReachedMax,
    isLoadingMore,
  ];
}

class CustomerEarningsEmpty extends CustomerBalancesState {
  const CustomerEarningsEmpty({
    required this.sort,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final String sort;

  @override
  List<Object?> get props => [period, dateFrom, dateTo, sort];
}

class CustomerEarningsFailure extends CustomerBalancesState {
  const CustomerEarningsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerStagnantLoading extends CustomerBalancesState {
  const CustomerStagnantLoading();
}

class CustomerStagnantSuccess extends CustomerBalancesState {
  const CustomerStagnantSuccess({
    required this.customers,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<CustomerBasicModel> customers;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerStagnantSuccess copyWith({
    List<CustomerBasicModel>? customers,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerStagnantSuccess(
      customers: customers ?? this.customers,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    customers,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class CustomerStagnantEmpty extends CustomerBalancesState {
  const CustomerStagnantEmpty({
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

class CustomerStagnantFailure extends CustomerBalancesState {
  const CustomerStagnantFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerTrialBalanceLoading extends CustomerBalancesState {
  const CustomerTrialBalanceLoading();
}

class CustomerTrialBalanceSuccess extends CustomerBalancesState {
  const CustomerTrialBalanceSuccess({
    required this.items,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<CustomerTrialBalanceModel> items;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerTrialBalanceSuccess copyWith({
    List<CustomerTrialBalanceModel>? items,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerTrialBalanceSuccess(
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

class CustomerTrialBalanceEmpty extends CustomerBalancesState {
  const CustomerTrialBalanceEmpty({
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

class CustomerTrialBalanceFailure extends CustomerBalancesState {
  const CustomerTrialBalanceFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerAccountMovementLoading extends CustomerBalancesState {
  const CustomerAccountMovementLoading();
}

class CustomerAccountMovementSuccess extends CustomerBalancesState {
  const CustomerAccountMovementSuccess({
    required this.movements,
    required this.openingBalance,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<CustomerAccountMovementModel> movements;
  final num openingBalance;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerAccountMovementSuccess copyWith({
    List<CustomerAccountMovementModel>? movements,
    num? openingBalance,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerAccountMovementSuccess(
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

class CustomerAccountMovementEmpty extends CustomerBalancesState {
  const CustomerAccountMovementEmpty({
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

class CustomerAccountMovementFailure extends CustomerBalancesState {
  const CustomerAccountMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerItemMovementLoading extends CustomerBalancesState {
  const CustomerItemMovementLoading();
}

class CustomerItemMovementSuccess extends CustomerBalancesState {
  const CustomerItemMovementSuccess({
    required this.movements,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<CustomerItemMovementModel> movements;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerItemMovementSuccess copyWith({
    List<CustomerItemMovementModel>? movements,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerItemMovementSuccess(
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

class CustomerItemMovementEmpty extends CustomerBalancesState {
  const CustomerItemMovementEmpty({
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

class CustomerItemMovementFailure extends CustomerBalancesState {
  const CustomerItemMovementFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class CustomerLifecycleLoading extends CustomerBalancesState {
  const CustomerLifecycleLoading();
}

class CustomerLifecycleSuccess extends CustomerBalancesState {
  const CustomerLifecycleSuccess({
    required this.mode,
    required this.summaryRows,
    required this.detailedRows,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final CustomerLifecycleMode mode;
  final List<CustomerLifecycleSummaryRow> summaryRows;
  final List<CustomerLifecycleDetailedRow> detailedRows;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CustomerLifecycleSuccess copyWith({
    CustomerLifecycleMode? mode,
    List<CustomerLifecycleSummaryRow>? summaryRows,
    List<CustomerLifecycleDetailedRow>? detailedRows,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CustomerLifecycleSuccess(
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

class CustomerLifecycleEmpty extends CustomerBalancesState {
  const CustomerLifecycleEmpty({
    required this.mode,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final CustomerLifecycleMode mode;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [mode, period, dateFrom, dateTo];
}

class CustomerLifecycleFailure extends CustomerBalancesState {
  const CustomerLifecycleFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
