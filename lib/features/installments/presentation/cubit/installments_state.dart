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
