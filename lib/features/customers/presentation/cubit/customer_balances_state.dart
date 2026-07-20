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
