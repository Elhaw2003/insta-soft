import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/repo/installments_repo.dart';

part 'installments_state.dart';

class InstallmentsCubit extends Cubit<InstallmentsState> {
  InstallmentsCubit(this._repo) : super(const InstallmentsInitial());

  final InstallmentsRepo _repo;

  static const int _perPage = 25;

  int _dueCurrentPage = 1;
  int _dueLastPage = 1;
  bool _isLoadingMoreDue = false;
  final List<DueInstallmentModel> _dueInstallments = [];
  DueInstallmentsTotalsModel? _dueTotals;

  Future<void> loadDueInstallments() async {
    await _loadDueInstallmentsInitial();
  }

  Future<void> retryDueInstallments() => _loadDueInstallmentsInitial();

  Future<void> loadMoreDueInstallments() async {
    if (_isLoadingMoreDue) return;
    if (_dueCurrentPage >= _dueLastPage) return;
    if (state is! DueInstallmentsSuccess) return;

    _isLoadingMoreDue = true;
    final currentState = state as DueInstallmentsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchDueInstallmentsPage(page: _dueCurrentPage + 1, append: true);
    _isLoadingMoreDue = false;
  }

  Future<void> _loadDueInstallmentsInitial() async {
    _dueCurrentPage = 1;
    _dueInstallments.clear();
    _dueTotals = null;
    emit(const DueInstallmentsLoading());
    await _fetchDueInstallmentsPage(page: 1, append: false);
  }

  Future<void> _fetchDueInstallmentsPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getDueInstallments(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _dueInstallments.isNotEmpty) {
          emit(
            DueInstallmentsSuccess(
              installments: List.unmodifiable(_dueInstallments),
              totals: _dueTotals,
              hasReachedMax: _dueCurrentPage >= _dueLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(DueInstallmentsFailure(failure.message));
      },
      (response) {
        _dueCurrentPage = response.meta.currentPage;
        _dueLastPage = response.meta.lastPage;
        if (!append || _dueTotals == null) {
          _dueTotals = response.totals;
        }

        if (append) {
          _dueInstallments.addAll(response.data);
        } else {
          _dueInstallments
            ..clear()
            ..addAll(response.data);
        }

        if (_dueInstallments.isEmpty) {
          emit(DueInstallmentsEmpty(totals: _dueTotals));
          return;
        }

        emit(
          DueInstallmentsSuccess(
            installments: List.unmodifiable(_dueInstallments),
            totals: _dueTotals,
            hasReachedMax: _dueCurrentPage >= _dueLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
