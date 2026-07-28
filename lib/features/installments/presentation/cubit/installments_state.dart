part of 'installments_cubit.dart';

abstract class InstallmentsState extends Equatable {
  const InstallmentsState();

  @override
  List<Object?> get props => [];
}

class InstallmentsInitial extends InstallmentsState {
  const InstallmentsInitial();
}

class DueInstallmentsLoading extends InstallmentsState {
  const DueInstallmentsLoading();
}

class DueInstallmentsSuccess extends InstallmentsState {
  const DueInstallmentsSuccess({
    required this.installments,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<DueInstallmentModel> installments;
  final DueInstallmentsTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  DueInstallmentsSuccess copyWith({
    List<DueInstallmentModel>? installments,
    DueInstallmentsTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return DueInstallmentsSuccess(
      installments: installments ?? this.installments,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    installments,
    totals,
    hasReachedMax,
    isLoadingMore,
  ];
}

class DueInstallmentsEmpty extends InstallmentsState {
  const DueInstallmentsEmpty({this.totals});

  final DueInstallmentsTotalsModel? totals;

  @override
  List<Object?> get props => [totals];
}

class DueInstallmentsFailure extends InstallmentsState {
  const DueInstallmentsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class InstallmentStatementsLoading extends InstallmentsState {
  const InstallmentStatementsLoading();
}

class InstallmentStatementsSuccess extends InstallmentsState {
  const InstallmentStatementsSuccess({
    required this.statements,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<InstallmentStatementModel> statements;
  final InstallmentStatementsTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  InstallmentStatementsSuccess copyWith({
    List<InstallmentStatementModel>? statements,
    InstallmentStatementsTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return InstallmentStatementsSuccess(
      statements: statements ?? this.statements,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    statements,
    totals,
    hasReachedMax,
    isLoadingMore,
  ];
}

class InstallmentStatementsEmpty extends InstallmentsState {
  const InstallmentStatementsEmpty({this.totals});

  final InstallmentStatementsTotalsModel? totals;

  @override
  List<Object?> get props => [totals];
}

class InstallmentStatementsFailure extends InstallmentsState {
  const InstallmentStatementsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class OverdueInstallmentsLoading extends InstallmentsState {
  const OverdueInstallmentsLoading();
}

class OverdueInstallmentsSuccess extends InstallmentsState {
  const OverdueInstallmentsSuccess({
    required this.installments,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<OverdueInstallmentModel> installments;
  final OverdueInstallmentsTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  OverdueInstallmentsSuccess copyWith({
    List<OverdueInstallmentModel>? installments,
    OverdueInstallmentsTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return OverdueInstallmentsSuccess(
      installments: installments ?? this.installments,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    installments,
    totals,
    hasReachedMax,
    isLoadingMore,
  ];
}

class OverdueInstallmentsEmpty extends InstallmentsState {
  const OverdueInstallmentsEmpty({this.totals});

  final OverdueInstallmentsTotalsModel? totals;

  @override
  List<Object?> get props => [totals];
}

class OverdueInstallmentsFailure extends InstallmentsState {
  const OverdueInstallmentsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ExpectedRevenueLoading extends InstallmentsState {
  const ExpectedRevenueLoading();
}

class ExpectedRevenueSuccess extends InstallmentsState {
  const ExpectedRevenueSuccess({
    required this.items,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<ExpectedRevenueModel> items;
  final bool hasReachedMax;
  final bool isLoadingMore;

  ExpectedRevenueSuccess copyWith({
    List<ExpectedRevenueModel>? items,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return ExpectedRevenueSuccess(
      items: items ?? this.items,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [items, hasReachedMax, isLoadingMore];
}

class ExpectedRevenueEmpty extends InstallmentsState {
  const ExpectedRevenueEmpty();
}

class ExpectedRevenueFailure extends InstallmentsState {
  const ExpectedRevenueFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ActiveContractsLoading extends InstallmentsState {
  const ActiveContractsLoading();
}

class ActiveContractsSuccess extends InstallmentsState {
  const ActiveContractsSuccess({
    required this.contracts,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<ActiveContractModel> contracts;
  final bool hasReachedMax;
  final bool isLoadingMore;

  ActiveContractsSuccess copyWith({
    List<ActiveContractModel>? contracts,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return ActiveContractsSuccess(
      contracts: contracts ?? this.contracts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [contracts, hasReachedMax, isLoadingMore];
}

class ActiveContractsEmpty extends InstallmentsState {
  const ActiveContractsEmpty();
}

class ActiveContractsFailure extends InstallmentsState {
  const ActiveContractsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class InstallmentProfitLoading extends InstallmentsState {
  const InstallmentProfitLoading();
}

class InstallmentProfitSuccess extends InstallmentsState {
  const InstallmentProfitSuccess({
    required this.items,
    required this.hasReachedMax,
    this.totals,
    this.isLoadingMore = false,
  });

  final List<InstallmentProfitModel> items;
  final InstallmentProfitTotalsModel? totals;
  final bool hasReachedMax;
  final bool isLoadingMore;

  InstallmentProfitSuccess copyWith({
    List<InstallmentProfitModel>? items,
    InstallmentProfitTotalsModel? totals,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return InstallmentProfitSuccess(
      items: items ?? this.items,
      totals: totals ?? this.totals,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [items, totals, hasReachedMax, isLoadingMore];
}

class InstallmentProfitEmpty extends InstallmentsState {
  const InstallmentProfitEmpty({this.totals});

  final InstallmentProfitTotalsModel? totals;

  @override
  List<Object?> get props => [totals];
}

class InstallmentProfitFailure extends InstallmentsState {
  const InstallmentProfitFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class GuarantorsLoading extends InstallmentsState {
  const GuarantorsLoading();
}

class GuarantorsSuccess extends InstallmentsState {
  const GuarantorsSuccess({
    required this.guarantors,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final List<GuarantorModel> guarantors;
  final bool hasReachedMax;
  final bool isLoadingMore;

  GuarantorsSuccess copyWith({
    List<GuarantorModel>? guarantors,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return GuarantorsSuccess(
      guarantors: guarantors ?? this.guarantors,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [guarantors, hasReachedMax, isLoadingMore];
}

class GuarantorsEmpty extends InstallmentsState {
  const GuarantorsEmpty();
}

class GuarantorsFailure extends InstallmentsState {
  const GuarantorsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class GuarantorDetailLoading extends InstallmentsState {
  const GuarantorDetailLoading();
}

class GuarantorDetailSuccess extends InstallmentsState {
  const GuarantorDetailSuccess({
    required this.guarantorName,
    required this.guarantorCode,
    required this.contracts,
    required this.hasReachedMax,
    this.isLoadingMore = false,
  });

  final String guarantorName;
  final String guarantorCode;
  final List<GuarantorContractModel> contracts;
  final bool hasReachedMax;
  final bool isLoadingMore;

  GuarantorDetailSuccess copyWith({
    String? guarantorName,
    String? guarantorCode,
    List<GuarantorContractModel>? contracts,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return GuarantorDetailSuccess(
      guarantorName: guarantorName ?? this.guarantorName,
      guarantorCode: guarantorCode ?? this.guarantorCode,
      contracts: contracts ?? this.contracts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    guarantorName,
    guarantorCode,
    contracts,
    hasReachedMax,
    isLoadingMore,
  ];
}

class GuarantorDetailEmpty extends InstallmentsState {
  const GuarantorDetailEmpty({
    required this.guarantorName,
    required this.guarantorCode,
  });

  final String guarantorName;
  final String guarantorCode;

  @override
  List<Object?> get props => [guarantorName, guarantorCode];
}

class GuarantorDetailFailure extends InstallmentsState {
  const GuarantorDetailFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
