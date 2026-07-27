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

class JournalEntriesLoading extends AccountsState {
  const JournalEntriesLoading();
}

class JournalEntriesSuccess extends AccountsState {
  const JournalEntriesSuccess({
    required this.entries,
    required this.hasReachedMax,
    this.period,
    this.dateFrom,
    this.dateTo,
    this.isLoadingMore = false,
  });

  final List<JournalEntryModel> entries;
  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final bool hasReachedMax;
  final bool isLoadingMore;

  JournalEntriesSuccess copyWith({
    List<JournalEntryModel>? entries,
    int? period,
    String? dateFrom,
    String? dateTo,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return JournalEntriesSuccess(
      entries: entries ?? this.entries,
      period: period ?? this.period,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    entries,
    period,
    dateFrom,
    dateTo,
    hasReachedMax,
    isLoadingMore,
  ];
}

class JournalEntriesEmpty extends AccountsState {
  const JournalEntriesEmpty({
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

class JournalEntriesFailure extends AccountsState {
  const JournalEntriesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class TaxReportLoading extends AccountsState {
  const TaxReportLoading({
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

class TaxReportSuccess extends AccountsState {
  const TaxReportSuccess({
    required this.report,
    this.period,
    this.dateFrom,
    this.dateTo,
  });

  final TaxReportModel report;
  final int? period;
  final String? dateFrom;
  final String? dateTo;

  @override
  List<Object?> get props => [report, period, dateFrom, dateTo];
}

class TaxReportFailure extends AccountsState {
  const TaxReportFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
