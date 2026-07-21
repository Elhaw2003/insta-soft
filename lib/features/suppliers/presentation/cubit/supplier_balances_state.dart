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
