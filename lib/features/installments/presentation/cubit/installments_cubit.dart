import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_contract_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_model.dart';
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

  /// Due Installments
  int _dueCurrentPage = 1;
  int _dueLastPage = 1;
  bool _isLoadingMoreDue = false;
  final List<DueInstallmentModel> _dueInstallments = [];
  DueInstallmentsTotalsModel? _dueTotals;

  /// Installment Statements
  int _statementsCurrentPage = 1;
  int _statementsLastPage = 1;
  bool _isLoadingMoreStatements = false;
  final List<InstallmentStatementModel> _statements = [];
  InstallmentStatementsTotalsModel? _statementsTotals;

  /// Overdue Installments
  int _overdueCurrentPage = 1;
  int _overdueLastPage = 1;
  bool _isLoadingMoreOverdue = false;
  final List<OverdueInstallmentModel> _overdueInstallments = [];
  OverdueInstallmentsTotalsModel? _overdueTotals;

  /// Expected Revenue
  int _expectedRevenueCurrentPage = 1;
  int _expectedRevenueLastPage = 1;
  bool _isLoadingMoreExpectedRevenue = false;
  final List<ExpectedRevenueModel> _expectedRevenueItems = [];

  /// Active Contracts
  int _activeContractsCurrentPage = 1;
  int _activeContractsLastPage = 1;
  bool _isLoadingMoreActiveContracts = false;
  final List<ActiveContractModel> _activeContracts = [];

  /// Installment Profit
  int _profitCurrentPage = 1;
  int _profitLastPage = 1;
  bool _isLoadingMoreProfit = false;
  final List<InstallmentProfitModel> _profitItems = [];
  InstallmentProfitTotalsModel? _profitTotals;

  /// Guarantors
  int _guarantorsCurrentPage = 1;
  int _guarantorsLastPage = 1;
  bool _isLoadingMoreGuarantors = false;
  final List<GuarantorModel> _guarantors = [];

  /// Guarantor Detail
  String _guarantorDetailCode = '';
  int _guarantorDetailCurrentPage = 1;
  int _guarantorDetailLastPage = 1;
  bool _isLoadingMoreGuarantorDetail = false;
  String _guarantorDetailName = '';
  final List<GuarantorContractModel> _guarantorDetailContracts = [];

  Future<void> loadDueInstallments({bool forceRefresh = false}) async {
    await _loadDueInstallmentsInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryDueInstallments() =>
      _loadDueInstallmentsInitial(forceRefresh: true);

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

  Future<void> loadInstallmentStatements({bool forceRefresh = false}) async {
    await _loadStatementsInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryInstallmentStatements() =>
      _loadStatementsInitial(forceRefresh: true);

  Future<void> loadMoreInstallmentStatements() async {
    if (_isLoadingMoreStatements) return;
    if (_statementsCurrentPage >= _statementsLastPage) return;
    if (state is! InstallmentStatementsSuccess) return;

    _isLoadingMoreStatements = true;
    final currentState = state as InstallmentStatementsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchStatementsPage(page: _statementsCurrentPage + 1, append: true);
    _isLoadingMoreStatements = false;
  }

  Future<void> loadOverdueInstallments({bool forceRefresh = false}) async {
    await _loadOverdueInstallmentsInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryOverdueInstallments() =>
      _loadOverdueInstallmentsInitial(forceRefresh: true);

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

  Future<void> loadExpectedRevenue({bool forceRefresh = false}) async {
    await _loadExpectedRevenueInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryExpectedRevenue() =>
      _loadExpectedRevenueInitial(forceRefresh: true);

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

  Future<void> loadActiveContracts({bool forceRefresh = false}) async {
    await _loadActiveContractsInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryActiveContracts() =>
      _loadActiveContractsInitial(forceRefresh: true);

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

  Future<void> loadInstallmentProfit({bool forceRefresh = false}) async {
    await _loadInstallmentProfitInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryInstallmentProfit() =>
      _loadInstallmentProfitInitial(forceRefresh: true);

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

  Future<void> loadGuarantors({bool forceRefresh = false}) async {
    await _loadGuarantorsInitial(forceRefresh: forceRefresh);
  }

  Future<void> retryGuarantors() =>
      _loadGuarantorsInitial(forceRefresh: true);

  Future<void> loadMoreGuarantors() async {
    if (_isLoadingMoreGuarantors) return;
    if (_guarantorsCurrentPage >= _guarantorsLastPage) return;
    if (state is! GuarantorsSuccess) return;

    _isLoadingMoreGuarantors = true;
    final currentState = state as GuarantorsSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchGuarantorsPage(page: _guarantorsCurrentPage + 1, append: true);
    _isLoadingMoreGuarantors = false;
  }

  Future<void> loadGuarantorDetail(String guarantorCode) async {
    await _loadGuarantorDetailInitial(guarantorCode);
  }

  Future<void> retryGuarantorDetail() =>
      _loadGuarantorDetailInitial(_guarantorDetailCode);

  Future<void> loadMoreGuarantorDetail() async {
    if (_isLoadingMoreGuarantorDetail) return;
    if (_guarantorDetailCurrentPage >= _guarantorDetailLastPage) return;
    if (state is! GuarantorDetailSuccess) return;
    if (_guarantorDetailCode.isEmpty) return;

    _isLoadingMoreGuarantorDetail = true;
    final currentState = state as GuarantorDetailSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchGuarantorDetailPage(
      guarantorCode: _guarantorDetailCode,
      page: _guarantorDetailCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreGuarantorDetail = false;
  }

  Future<void> _loadDueInstallmentsInitial({bool forceRefresh = false}) async {
    _dueCurrentPage = 1;
    _dueInstallments.clear();
    _dueTotals = null;

    if (!forceRefresh) {
      final cached = _repo.getCachedDueInstallments();
      if (cached != null) {
        _dueCurrentPage = cached.meta.currentPage;
        _dueLastPage = cached.meta.lastPage;
        _dueTotals = cached.totals;
        _dueInstallments.addAll(cached.data);

        if (_dueInstallments.isEmpty) {
          emit(DueInstallmentsEmpty(totals: _dueTotals));
        } else {
          emit(
            DueInstallmentsSuccess(
              installments: List.unmodifiable(_dueInstallments),
              totals: _dueTotals,
              hasReachedMax: _dueCurrentPage >= _dueLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchDueInstallmentsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const DueInstallmentsLoading());
    await _fetchDueInstallmentsPage(page: 1, append: false);
  }

  Future<void> _loadStatementsInitial({bool forceRefresh = false}) async {
    _statementsCurrentPage = 1;
    _statements.clear();
    _statementsTotals = null;

    if (!forceRefresh) {
      final cached = _repo.getCachedInstallmentStatements();
      if (cached != null) {
        _statementsCurrentPage = cached.meta.currentPage;
        _statementsLastPage = cached.meta.lastPage;
        _statementsTotals = cached.totals;
        _statements.addAll(cached.data);

        if (_statements.isEmpty) {
          emit(InstallmentStatementsEmpty(totals: _statementsTotals));
        } else {
          emit(
            InstallmentStatementsSuccess(
              statements: List.unmodifiable(_statements),
              totals: _statementsTotals,
              hasReachedMax: _statementsCurrentPage >= _statementsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchStatementsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const InstallmentStatementsLoading());
    await _fetchStatementsPage(page: 1, append: false);
  }

  Future<void> _loadOverdueInstallmentsInitial({
    bool forceRefresh = false,
  }) async {
    _overdueCurrentPage = 1;
    _overdueInstallments.clear();
    _overdueTotals = null;

    if (!forceRefresh) {
      final cached = _repo.getCachedOverdueInstallments();
      if (cached != null) {
        _overdueCurrentPage = cached.meta.currentPage;
        _overdueLastPage = cached.meta.lastPage;
        _overdueTotals = cached.totals;
        _overdueInstallments.addAll(cached.data);

        if (_overdueInstallments.isEmpty) {
          emit(OverdueInstallmentsEmpty(totals: _overdueTotals));
        } else {
          emit(
            OverdueInstallmentsSuccess(
              installments: List.unmodifiable(_overdueInstallments),
              totals: _overdueTotals,
              hasReachedMax: _overdueCurrentPage >= _overdueLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchOverdueInstallmentsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const OverdueInstallmentsLoading());
    await _fetchOverdueInstallmentsPage(page: 1, append: false);
  }

  Future<void> _loadExpectedRevenueInitial({
    bool forceRefresh = false,
  }) async {
    _expectedRevenueCurrentPage = 1;
    _expectedRevenueItems.clear();

    if (!forceRefresh) {
      final cached = _repo.getCachedExpectedRevenue();
      if (cached != null) {
        _expectedRevenueCurrentPage = cached.meta.currentPage;
        _expectedRevenueLastPage = cached.meta.lastPage;
        _expectedRevenueItems.addAll(cached.data);

        if (_expectedRevenueItems.isEmpty) {
          emit(const ExpectedRevenueEmpty());
        } else {
          emit(
            ExpectedRevenueSuccess(
              items: List.unmodifiable(_expectedRevenueItems),
              hasReachedMax:
                  _expectedRevenueCurrentPage >= _expectedRevenueLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchExpectedRevenuePage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const ExpectedRevenueLoading());
    await _fetchExpectedRevenuePage(page: 1, append: false);
  }

  Future<void> _loadActiveContractsInitial({
    bool forceRefresh = false,
  }) async {
    _activeContractsCurrentPage = 1;
    _activeContracts.clear();

    if (!forceRefresh) {
      final cached = _repo.getCachedActiveContracts();
      if (cached != null) {
        _activeContractsCurrentPage = cached.meta.currentPage;
        _activeContractsLastPage = cached.meta.lastPage;
        _activeContracts.addAll(cached.data);

        if (_activeContracts.isEmpty) {
          emit(const ActiveContractsEmpty());
        } else {
          emit(
            ActiveContractsSuccess(
              contracts: List.unmodifiable(_activeContracts),
              hasReachedMax:
                  _activeContractsCurrentPage >= _activeContractsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchActiveContractsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const ActiveContractsLoading());
    await _fetchActiveContractsPage(page: 1, append: false);
  }

  Future<void> _loadInstallmentProfitInitial({
    bool forceRefresh = false,
  }) async {
    _profitCurrentPage = 1;
    _profitItems.clear();
    _profitTotals = null;

    if (!forceRefresh) {
      final cached = _repo.getCachedInstallmentProfit();
      if (cached != null) {
        _profitCurrentPage = cached.meta.currentPage;
        _profitLastPage = cached.meta.lastPage;
        _profitTotals = cached.totals;
        _profitItems.addAll(cached.data);

        if (_profitItems.isEmpty) {
          emit(InstallmentProfitEmpty(totals: _profitTotals));
        } else {
          emit(
            InstallmentProfitSuccess(
              items: List.unmodifiable(_profitItems),
              totals: _profitTotals,
              hasReachedMax: _profitCurrentPage >= _profitLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchInstallmentProfitPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const InstallmentProfitLoading());
    await _fetchInstallmentProfitPage(page: 1, append: false);
  }

  Future<void> _loadGuarantorsInitial({bool forceRefresh = false}) async {
    _guarantorsCurrentPage = 1;
    _guarantors.clear();

    if (!forceRefresh) {
      final cached = _repo.getCachedGuarantors();
      if (cached != null) {
        _guarantorsCurrentPage = cached.meta.currentPage;
        _guarantorsLastPage = cached.meta.lastPage;
        _guarantors.addAll(cached.data);

        if (_guarantors.isEmpty) {
          emit(const GuarantorsEmpty());
        } else {
          emit(
            GuarantorsSuccess(
              guarantors: List.unmodifiable(_guarantors),
              hasReachedMax: _guarantorsCurrentPage >= _guarantorsLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchGuarantorsPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const GuarantorsLoading());
    await _fetchGuarantorsPage(page: 1, append: false);
  }

  Future<void> _loadGuarantorDetailInitial(String guarantorCode) async {
    _guarantorDetailCode = guarantorCode;
    _guarantorDetailCurrentPage = 1;
    _guarantorDetailName = '';
    _guarantorDetailContracts.clear();
    emit(const GuarantorDetailLoading());
    await _fetchGuarantorDetailPage(
      guarantorCode: guarantorCode,
      page: 1,
      append: false,
    );
  }

  Future<void> _fetchDueInstallmentsPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getDueInstallments(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is DueInstallmentsSuccess ||
                state is DueInstallmentsEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getInstallmentStatements(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is InstallmentStatementsSuccess ||
                state is InstallmentStatementsEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getOverdueInstallments(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is OverdueInstallmentsSuccess ||
                state is OverdueInstallmentsEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getExpectedRevenue(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is ExpectedRevenueSuccess ||
                state is ExpectedRevenueEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getActiveContracts(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is ActiveContractsSuccess ||
                state is ActiveContractsEmpty)) {
          return;
        }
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
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getInstallmentProfit(
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is InstallmentProfitSuccess ||
                state is InstallmentProfitEmpty)) {
          return;
        }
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

  Future<void> _fetchGuarantorsPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final result = await _repo.getGuarantors(page: page, perPage: _perPage);
    if (isClosed) return;

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is GuarantorsSuccess || state is GuarantorsEmpty)) {
          return;
        }
        if (append && _guarantors.isNotEmpty) {
          emit(
            GuarantorsSuccess(
              guarantors: List.unmodifiable(_guarantors),
              hasReachedMax: _guarantorsCurrentPage >= _guarantorsLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(GuarantorsFailure(failure.message));
      },
      (response) {
        _guarantorsCurrentPage = response.meta.currentPage;
        _guarantorsLastPage = response.meta.lastPage;

        if (append) {
          _guarantors.addAll(response.data);
        } else {
          _guarantors
            ..clear()
            ..addAll(response.data);
        }

        if (_guarantors.isEmpty) {
          emit(const GuarantorsEmpty());
          return;
        }

        emit(
          GuarantorsSuccess(
            guarantors: List.unmodifiable(_guarantors),
            hasReachedMax: _guarantorsCurrentPage >= _guarantorsLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _fetchGuarantorDetailPage({
    required String guarantorCode,
    required int page,
    required bool append,
  }) async {
    final result = await _repo.getGuarantorDetail(
      guarantorCode: guarantorCode,
      page: page,
      perPage: _perPage,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        if (append && _guarantorDetailContracts.isNotEmpty) {
          emit(
            GuarantorDetailSuccess(
              guarantorName: _guarantorDetailName,
              guarantorCode: _guarantorDetailCode,
              contracts: List.unmodifiable(_guarantorDetailContracts),
              hasReachedMax:
                  _guarantorDetailCurrentPage >= _guarantorDetailLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(GuarantorDetailFailure(failure.message));
      },
      (response) {
        _guarantorDetailCurrentPage = response.meta.currentPage;
        _guarantorDetailLastPage = response.meta.lastPage;
        _guarantorDetailName = response.data.guarantorName;
        _guarantorDetailCode = response.data.guarantorCode;

        if (append) {
          _guarantorDetailContracts.addAll(response.data.contracts);
        } else {
          _guarantorDetailContracts
            ..clear()
            ..addAll(response.data.contracts);
        }

        if (_guarantorDetailContracts.isEmpty) {
          emit(
            GuarantorDetailEmpty(
              guarantorName: _guarantorDetailName,
              guarantorCode: _guarantorDetailCode,
            ),
          );
          return;
        }

        emit(
          GuarantorDetailSuccess(
            guarantorName: _guarantorDetailName,
            guarantorCode: _guarantorDetailCode,
            contracts: List.unmodifiable(_guarantorDetailContracts),
            hasReachedMax:
                _guarantorDetailCurrentPage >= _guarantorDetailLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
