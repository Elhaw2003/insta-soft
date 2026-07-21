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
