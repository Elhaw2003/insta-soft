part of 'accounts_cubit.dart';

abstract class AccountsState extends Equatable {
  const AccountsState();

  @override
  List<Object?> get props => [];
}

class AccountsInitial extends AccountsState {
  const AccountsInitial();
}

class AccountTrialBalanceLoading extends AccountsState {
  const AccountTrialBalanceLoading();
}

class AccountTrialBalanceSuccess extends AccountsState {
  const AccountTrialBalanceSuccess({
    required this.items,
    required this.hasReachedMax,
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<AccountTrialBalanceModel> items;
  final AccountTrialBalanceTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  AccountTrialBalanceSuccess copyWith({
    List<AccountTrialBalanceModel>? items,
    AccountTrialBalanceTotalsModel? totals,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return AccountTrialBalanceSuccess(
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

class AccountTrialBalanceEmpty extends AccountsState {
  const AccountTrialBalanceEmpty({
    this.totals,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final AccountTrialBalanceTotalsModel? totals;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [totals, period, dateFrom, dateTo];
}

class AccountTrialBalanceFailure extends AccountsState {
  const AccountTrialBalanceFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
