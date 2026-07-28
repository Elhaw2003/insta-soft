import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statement_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installment_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installments_response_model.dart';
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

  int _statementsCurrentPage = 1;
  int _statementsLastPage = 1;
  bool _isLoadingMoreStatements = false;
  final List<InstallmentStatementModel> _statements = [];
  InstallmentStatementsTotalsModel? _statementsTotals;

  int _overdueCurrentPage = 1;
  int _overdueLastPage = 1;
  bool _isLoadingMoreOverdue = false;
  final List<OverdueInstallmentModel> _overdueInstallments = [];
  OverdueInstallmentsTotalsModel? _overdueTotals;

  int _expectedRevenueCurrentPage = 1;
  int _expectedRevenueLastPage = 1;
  bool _isLoadingMoreExpectedRevenue = false;
  final List<ExpectedRevenueModel> _expectedRevenueItems = [];

  int _activeContractsCurrentPage = 1;
  int _activeContractsLastPage = 1;
  bool _isLoadingMoreActiveContracts = false;
  final List<ActiveContractModel> _activeContracts = [];

  int _profitCurrentPage = 1;
  int _profitLastPage = 1;
  bool _isLoadingMoreProfit = false;
  final List<InstallmentProfitModel> _profitItems = [];
  InstallmentProfitTotalsModel? _profitTotals;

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

  Future<void> loadInstallmentStatements() async {
    await _loadStatementsInitial();
  }

  Future<void> retryInstallmentStatements() => _loadStatementsInitial();

  Future<void> loadMoreInstallmentStatements() async {
    if (_isLoadingMoreStatements) return;
    if (_statementsCurrentPage >= _statementsLastPage) return;
    if (state is! InstallmentStatementsSuccess) return;

    _isLoadingMoreStatements = true;
    final currentState = state as InstallmentStatementsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchStatementsPage(
      page: _statementsCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreStatements = false;
  }

  Future<void> loadOverdueInstallments() async {
    await _loadOverdueInstallmentsInitial();
  }

  Future<void> retryOverdueInstallments() => _loadOverdueInstallmentsInitial();

  Future<void> loadMoreOverdueInstallments() async {
    if (_isLoadingMoreOverdue) return;
    if (_overdueCurrentPage >= _overdueLastPage) return;
    if (state is! OverdueInstallmentsSuccess) return;

    _isLoadingMoreOverdue = true;
    final currentState = state as OverdueInstallmentsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchOverdueInstallmentsPage(
      page: _overdueCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreOverdue = false;
  }

  Future<void> loadExpectedRevenue() async {
    await _loadExpectedRevenueInitial();
  }

  Future<void> retryExpectedRevenue() => _loadExpectedRevenueInitial();

  Future<void> loadMoreExpectedRevenue() async {
    if (_isLoadingMoreExpectedRevenue) return;
    if (_expectedRevenueCurrentPage >= _expectedRevenueLastPage) return;
    if (state is! ExpectedRevenueSuccess) return;

    _isLoadingMoreExpectedRevenue = true;
    final currentState = state as ExpectedRevenueSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchExpectedRevenuePage(
      page: _expectedRevenueCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreExpectedRevenue = false;
  }

  Future<void> loadActiveContracts() async {
    await _loadActiveContractsInitial();
  }

  Future<void> retryActiveContracts() => _loadActiveContractsInitial();

  Future<void> loadMoreActiveContracts() async {
    if (_isLoadingMoreActiveContracts) return;
    if (_activeContractsCurrentPage >= _activeContractsLastPage) return;
    if (state is! ActiveContractsSuccess) return;

    _isLoadingMoreActiveContracts = true;
    final currentState = state as ActiveContractsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchActiveContractsPage(
      page: _activeContractsCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreActiveContracts = false;
  }

  Future<void> loadInstallmentProfit() async {
    await _loadInstallmentProfitInitial();
  }

  Future<void> retryInstallmentProfit() => _loadInstallmentProfitInitial();

  Future<void> loadMoreInstallmentProfit() async {
    if (_isLoadingMoreProfit) return;
    if (_profitCurrentPage >= _profitLastPage) return;
    if (state is! InstallmentProfitSuccess) return;

    _isLoadingMoreProfit = true;
    final currentState = state as InstallmentProfitSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchInstallmentProfitPage(
      page: _profitCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreProfit = false;
  }

  Future<void> _loadDueInstallmentsInitial() async {
    _dueCurrentPage = 1;
    _dueInstallments.clear();
    _dueTotals = null;
    emit(const DueInstallmentsLoading());
    await _fetchDueInstallmentsPage(page: 1, append: false);
  }

  Future<void> _loadStatementsInitial() async {
    _statementsCurrentPage = 1;
    _statements.clear();
    _statementsTotals = null;
    emit(const InstallmentStatementsLoading());
    await _fetchStatementsPage(page: 1, append: false);
  }

  Future<void> _loadOverdueInstallmentsInitial() async {
    _overdueCurrentPage = 1;
    _overdueInstallments.clear();
    _overdueTotals = null;
    emit(const OverdueInstallmentsLoading());
    await _fetchOverdueInstallmentsPage(page: 1, append: false);
  }

  Future<void> _loadExpectedRevenueInitial() async {
    _expectedRevenueCurrentPage = 1;
    _expectedRevenueItems.clear();
    emit(const ExpectedRevenueLoading());
    await _fetchExpectedRevenuePage(page: 1, append: false);
  }

  Future<void> _loadActiveContractsInitial() async {
    _activeContractsCurrentPage = 1;
    _activeContracts.clear();
    emit(const ActiveContractsLoading());
    await _fetchActiveContractsPage(page: 1, append: false);
  }

  Future<void> _loadInstallmentProfitInitial() async {
    _profitCurrentPage = 1;
    _profitItems.clear();
    _profitTotals = null;
    emit(const InstallmentProfitLoading());
    await _fetchInstallmentProfitPage(page: 1, append: false);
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

  Future<void> _fetchStatementsPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getInstallmentStatements(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _statements.isNotEmpty) {
          emit(
            InstallmentStatementsSuccess(
              statements: List.unmodifiable(_statements),
              totals: _statementsTotals,
              hasReachedMax: _statementsCurrentPage >= _statementsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(InstallmentStatementsFailure(failure.message));
      },
      (response) {
        _statementsCurrentPage = response.meta.currentPage;
        _statementsLastPage = response.meta.lastPage;
        if (!append || _statementsTotals == null) {
          _statementsTotals = response.totals;
        }

        if (append) {
          _statements.addAll(response.data);
        } else {
          _statements
            ..clear()
            ..addAll(response.data);
        }

        if (_statements.isEmpty) {
          emit(InstallmentStatementsEmpty(totals: _statementsTotals));
          return;
        }

        emit(
          InstallmentStatementsSuccess(
            statements: List.unmodifiable(_statements),
            totals: _statementsTotals,
            hasReachedMax: _statementsCurrentPage >= _statementsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchOverdueInstallmentsPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getOverdueInstallments(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _overdueInstallments.isNotEmpty) {
          emit(
            OverdueInstallmentsSuccess(
              installments: List.unmodifiable(_overdueInstallments),
              totals: _overdueTotals,
              hasReachedMax: _overdueCurrentPage >= _overdueLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(OverdueInstallmentsFailure(failure.message));
      },
      (response) {
        _overdueCurrentPage = response.meta.currentPage;
        _overdueLastPage = response.meta.lastPage;
        if (!append || _overdueTotals == null) {
          _overdueTotals = response.totals;
        }

        if (append) {
          _overdueInstallments.addAll(response.data);
        } else {
          _overdueInstallments
            ..clear()
            ..addAll(response.data);
        }

        if (_overdueInstallments.isEmpty) {
          emit(OverdueInstallmentsEmpty(totals: _overdueTotals));
          return;
        }

        emit(
          OverdueInstallmentsSuccess(
            installments: List.unmodifiable(_overdueInstallments),
            totals: _overdueTotals,
            hasReachedMax: _overdueCurrentPage >= _overdueLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchExpectedRevenuePage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getExpectedRevenue(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _expectedRevenueItems.isNotEmpty) {
          emit(
            ExpectedRevenueSuccess(
              items: List.unmodifiable(_expectedRevenueItems),
              hasReachedMax:
                  _expectedRevenueCurrentPage >= _expectedRevenueLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(ExpectedRevenueFailure(failure.message));
      },
      (response) {
        _expectedRevenueCurrentPage = response.meta.currentPage;
        _expectedRevenueLastPage = response.meta.lastPage;

        if (append) {
          _expectedRevenueItems.addAll(response.data);
        } else {
          _expectedRevenueItems
            ..clear()
            ..addAll(response.data);
        }

        if (_expectedRevenueItems.isEmpty) {
          emit(const ExpectedRevenueEmpty());
          return;
        }

        emit(
          ExpectedRevenueSuccess(
            items: List.unmodifiable(_expectedRevenueItems),
            hasReachedMax:
                _expectedRevenueCurrentPage >= _expectedRevenueLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchActiveContractsPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getActiveContracts(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _activeContracts.isNotEmpty) {
          emit(
            ActiveContractsSuccess(
              contracts: List.unmodifiable(_activeContracts),
              hasReachedMax:
                  _activeContractsCurrentPage >= _activeContractsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(ActiveContractsFailure(failure.message));
      },
      (response) {
        _activeContractsCurrentPage = response.meta.currentPage;
        _activeContractsLastPage = response.meta.lastPage;

        if (append) {
          _activeContracts.addAll(response.data);
        } else {
          _activeContracts
            ..clear()
            ..addAll(response.data);
        }

        if (_activeContracts.isEmpty) {
          emit(const ActiveContractsEmpty());
          return;
        }

        emit(
          ActiveContractsSuccess(
            contracts: List.unmodifiable(_activeContracts),
            hasReachedMax:
                _activeContractsCurrentPage >= _activeContractsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchInstallmentProfitPage({
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getInstallmentProfit(
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (append && _profitItems.isNotEmpty) {
          emit(
            InstallmentProfitSuccess(
              items: List.unmodifiable(_profitItems),
              totals: _profitTotals,
              hasReachedMax: _profitCurrentPage >= _profitLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(InstallmentProfitFailure(failure.message));
      },
      (response) {
        _profitCurrentPage = response.meta.currentPage;
        _profitLastPage = response.meta.lastPage;
        if (!append || _profitTotals == null) {
          _profitTotals = response.totals;
        }

        if (append) {
          _profitItems.addAll(response.data);
        } else {
          _profitItems
            ..clear()
            ..addAll(response.data);
        }

        if (_profitItems.isEmpty) {
          emit(InstallmentProfitEmpty(totals: _profitTotals));
          return;
        }

        emit(
          InstallmentProfitSuccess(
            items: List.unmodifiable(_profitItems),
            totals: _profitTotals,
            hasReachedMax: _profitCurrentPage >= _profitLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
