import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entry_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';
import 'package:insta_soft_app/features/accounts/data/repo/accounts_repo.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';

part 'accounts_state.dart';

class AccountsCubit extends Cubit<AccountsState> {
  AccountsCubit(this._repo) : super(const AccountsInitial());

  final AccountsRepo _repo;

  static const int _perPage = 25;
  static const int defaultPeriod = CustomerPeriodHelper.defaultPeriod;

  int _trialBalancePeriod = defaultPeriod;
  String? _trialBalanceDateFrom;
  String? _trialBalanceDateTo;
  int _trialBalanceCurrentPage = 1;
  int _trialBalanceLastPage = 1;
  bool _isLoadingMoreTrialBalance = false;
  final List<AccountTrialBalanceModel> _trialBalances = [];
  AccountTrialBalanceTotalsModel? _trialBalanceTotals;

  int _journalEntriesPeriod = defaultPeriod;
  String? _journalEntriesDateFrom;
  String? _journalEntriesDateTo;
  int _journalEntriesCurrentPage = 1;
  int _journalEntriesLastPage = 1;
  bool _isLoadingMoreJournalEntries = false;
  final List<JournalEntryModel> _journalEntries = [];

  int _taxReportPeriod = defaultPeriod;
  String? _taxReportDateFrom;
  String? _taxReportDateTo;

  Future<void> loadAccountTrialBalance({bool forceRefresh = false}) async {
    _trialBalancePeriod = defaultPeriod;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeTrialBalancePeriod(int period) async {
    _trialBalancePeriod = period;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial();
  }

  Future<void> changeTrialBalanceDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _trialBalanceDateFrom = dateFrom;
    _trialBalanceDateTo = dateTo;
    await _loadTrialBalanceInitial();
  }

  Future<void> retryAccountTrialBalance() =>
      _loadTrialBalanceInitial(forceRefresh: true);

  Future<void> loadMoreTrialBalance() async {
    if (_isLoadingMoreTrialBalance) return;
    if (_trialBalanceCurrentPage >= _trialBalanceLastPage) return;
    if (state is! AccountTrialBalanceSuccess) return;

    _isLoadingMoreTrialBalance = true;
    final currentState = state as AccountTrialBalanceSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchTrialBalancePage(
      page: _trialBalanceCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreTrialBalance = false;
  }

  Future<void> loadJournalEntries({bool forceRefresh = false}) async {
    _journalEntriesPeriod = defaultPeriod;
    _journalEntriesDateFrom = null;
    _journalEntriesDateTo = null;
    await _loadJournalEntriesInitial(forceRefresh: forceRefresh);
  }

  Future<void> changeJournalEntriesPeriod(int period) async {
    _journalEntriesPeriod = period;
    _journalEntriesDateFrom = null;
    _journalEntriesDateTo = null;
    await _loadJournalEntriesInitial();
  }

  Future<void> changeJournalEntriesDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _journalEntriesDateFrom = dateFrom;
    _journalEntriesDateTo = dateTo;
    await _loadJournalEntriesInitial();
  }

  Future<void> retryJournalEntries() =>
      _loadJournalEntriesInitial(forceRefresh: true);

  Future<void> loadMoreJournalEntries() async {
    if (_isLoadingMoreJournalEntries) return;
    if (_journalEntriesCurrentPage >= _journalEntriesLastPage) return;
    if (state is! JournalEntriesSuccess) return;

    _isLoadingMoreJournalEntries = true;
    final currentState = state as JournalEntriesSuccess;
    emit(currentState.copyWith(isLoadingMore: true));

    await _fetchJournalEntriesPage(
      page: _journalEntriesCurrentPage + 1,
      append: true,
    );
    _isLoadingMoreJournalEntries = false;
  }

  Future<void> loadTaxReport({bool forceRefresh = false}) async {
    _taxReportPeriod = defaultPeriod;
    _taxReportDateFrom = null;
    _taxReportDateTo = null;
    await _fetchTaxReport(forceRefresh: forceRefresh);
  }

  Future<void> changeTaxPeriod(int period) async {
    _taxReportPeriod = period;
    _taxReportDateFrom = null;
    _taxReportDateTo = null;
    await _fetchTaxReport();
  }

  Future<void> changeTaxDateRange({
    required String dateFrom,
    required String dateTo,
  }) async {
    _taxReportDateFrom = dateFrom;
    _taxReportDateTo = dateTo;
    await _fetchTaxReport();
  }

  Future<void> retryTaxReport() => _fetchTaxReport(forceRefresh: true);

  Future<void> _fetchTaxReport({bool forceRefresh = false}) async {
    final hasCustomDates =
        _taxReportDateFrom != null &&
        _taxReportDateFrom!.isNotEmpty &&
        _taxReportDateTo != null &&
        _taxReportDateTo!.isNotEmpty;
    final canUseCache = !hasCustomDates && _taxReportPeriod == defaultPeriod;
    var keepCurrentOnFailure = false;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedTaxReport();
      if (cached != null) {
        emit(
          TaxReportSuccess(
            report: cached.data,
            period: _taxReportPeriod,
            dateFrom: null,
            dateTo: null,
          ),
        );
        keepCurrentOnFailure = true;
      }
    }

    if (!keepCurrentOnFailure) {
      emit(
        TaxReportLoading(
          period: hasCustomDates ? null : _taxReportPeriod,
          dateFrom: hasCustomDates ? _taxReportDateFrom : null,
          dateTo: hasCustomDates ? _taxReportDateTo : null,
        ),
      );
    }

    final result = await _repo.getTaxReport(
      period: _taxReportPeriod,
      dateFrom: hasCustomDates ? _taxReportDateFrom : null,
      dateTo: hasCustomDates ? _taxReportDateTo : null,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure && state is TaxReportSuccess) {
          return;
        }
        emit(TaxReportFailure(failure.message));
      },
      (response) => emit(
        TaxReportSuccess(
          report: response.data,
          period: hasCustomDates ? null : _taxReportPeriod,
          dateFrom: hasCustomDates ? _taxReportDateFrom : null,
          dateTo: hasCustomDates ? _taxReportDateTo : null,
        ),
      ),
    );
  }

  Future<void> _loadTrialBalanceInitial({bool forceRefresh = false}) async {
    _trialBalanceCurrentPage = 1;
    _trialBalances.clear();
    _trialBalanceTotals = null;

    final hasCustomDates =
        _trialBalanceDateFrom != null &&
        _trialBalanceDateFrom!.isNotEmpty &&
        _trialBalanceDateTo != null &&
        _trialBalanceDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _trialBalancePeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedAccountTrialBalance();
      if (cached != null) {
        _trialBalanceCurrentPage = cached.meta.currentPage;
        _trialBalanceLastPage = cached.meta.lastPage;
        _trialBalanceTotals = cached.totals;
        _trialBalances.addAll(cached.data);

        if (_trialBalances.isEmpty) {
          emit(
            AccountTrialBalanceEmpty(
              totals: _trialBalanceTotals,
              period: _trialBalancePeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            AccountTrialBalanceSuccess(
              items: List.unmodifiable(_trialBalances),
              totals: _trialBalanceTotals,
              period: _trialBalancePeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax: _trialBalanceCurrentPage >= _trialBalanceLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchTrialBalancePage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const AccountTrialBalanceLoading());
    await _fetchTrialBalancePage(page: 1, append: false);
  }

  Future<void> _fetchTrialBalancePage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _trialBalanceDateFrom != null &&
        _trialBalanceDateFrom!.isNotEmpty &&
        _trialBalanceDateTo != null &&
        _trialBalanceDateTo!.isNotEmpty;

    final result = await _repo.getAccountTrialBalance(
      period: _trialBalancePeriod,
      dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
      dateTo: hasCustomDates ? _trialBalanceDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is AccountTrialBalanceSuccess ||
                state is AccountTrialBalanceEmpty)) {
          return;
        }
        if (append && _trialBalances.isNotEmpty) {
          emit(
            AccountTrialBalanceSuccess(
              items: List.unmodifiable(_trialBalances),
              totals: _trialBalanceTotals,
              period: hasCustomDates ? null : _trialBalancePeriod,
              dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
              dateTo: hasCustomDates ? _trialBalanceDateTo : null,
              hasReachedMax:
                  _trialBalanceCurrentPage >= _trialBalanceLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(AccountTrialBalanceFailure(failure.message));
      },
      (response) {
        _trialBalanceCurrentPage = response.meta.currentPage;
        _trialBalanceLastPage = response.meta.lastPage;
        if (!append || _trialBalanceTotals == null) {
          _trialBalanceTotals = response.totals;
        }

        if (append) {
          _trialBalances.addAll(response.data);
        } else {
          _trialBalances
            ..clear()
            ..addAll(response.data);
        }

        if (_trialBalances.isEmpty) {
          emit(
            AccountTrialBalanceEmpty(
              totals: _trialBalanceTotals,
              period: hasCustomDates ? null : _trialBalancePeriod,
              dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
              dateTo: hasCustomDates ? _trialBalanceDateTo : null,
            ),
          );
          return;
        }

        emit(
          AccountTrialBalanceSuccess(
            items: List.unmodifiable(_trialBalances),
            totals: _trialBalanceTotals,
            period: hasCustomDates ? null : _trialBalancePeriod,
            dateFrom: hasCustomDates ? _trialBalanceDateFrom : null,
            dateTo: hasCustomDates ? _trialBalanceDateTo : null,
            hasReachedMax: _trialBalanceCurrentPage >= _trialBalanceLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _loadJournalEntriesInitial({bool forceRefresh = false}) async {
    _journalEntriesCurrentPage = 1;
    _journalEntries.clear();

    final hasCustomDates =
        _journalEntriesDateFrom != null &&
        _journalEntriesDateFrom!.isNotEmpty &&
        _journalEntriesDateTo != null &&
        _journalEntriesDateTo!.isNotEmpty;
    final canUseCache =
        !hasCustomDates && _journalEntriesPeriod == defaultPeriod;

    if (!forceRefresh && canUseCache) {
      final cached = _repo.getCachedJournalEntries();
      if (cached != null) {
        _journalEntriesCurrentPage = cached.meta.currentPage;
        _journalEntriesLastPage = cached.meta.lastPage;
        _journalEntries.addAll(cached.entries);

        if (_journalEntries.isEmpty) {
          emit(
            JournalEntriesEmpty(
              period: _journalEntriesPeriod,
              dateFrom: null,
              dateTo: null,
            ),
          );
        } else {
          emit(
            JournalEntriesSuccess(
              entries: List.unmodifiable(_journalEntries),
              period: _journalEntriesPeriod,
              dateFrom: null,
              dateTo: null,
              hasReachedMax:
                  _journalEntriesCurrentPage >= _journalEntriesLastPage,
              isLoadingMore: false,
            ),
          );
        }

        await _fetchJournalEntriesPage(
          page: 1,
          append: false,
          keepCurrentOnFailure: true,
        );
        return;
      }
    }

    emit(const JournalEntriesLoading());
    await _fetchJournalEntriesPage(page: 1, append: false);
  }

  Future<void> _fetchJournalEntriesPage({
    required int page,
    required bool append,
    bool keepCurrentOnFailure = false,
  }) async {
    final hasCustomDates =
        _journalEntriesDateFrom != null &&
        _journalEntriesDateFrom!.isNotEmpty &&
        _journalEntriesDateTo != null &&
        _journalEntriesDateTo!.isNotEmpty;

    final result = await _repo.getJournalEntries(
      period: _journalEntriesPeriod,
      dateFrom: hasCustomDates ? _journalEntriesDateFrom : null,
      dateTo: hasCustomDates ? _journalEntriesDateTo : null,
      page: page,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        if (keepCurrentOnFailure &&
            (state is JournalEntriesSuccess || state is JournalEntriesEmpty)) {
          return;
        }
        if (append && _journalEntries.isNotEmpty) {
          emit(
            JournalEntriesSuccess(
              entries: List.unmodifiable(_journalEntries),
              period: hasCustomDates ? null : _journalEntriesPeriod,
              dateFrom: hasCustomDates ? _journalEntriesDateFrom : null,
              dateTo: hasCustomDates ? _journalEntriesDateTo : null,
              hasReachedMax:
                  _journalEntriesCurrentPage >= _journalEntriesLastPage,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(JournalEntriesFailure(failure.message));
      },
      (response) {
        _journalEntriesCurrentPage = response.meta.currentPage;
        _journalEntriesLastPage = response.meta.lastPage;

        if (append) {
          _journalEntries.addAll(response.entries);
        } else {
          _journalEntries
            ..clear()
            ..addAll(response.entries);
        }

        if (_journalEntries.isEmpty) {
          emit(
            JournalEntriesEmpty(
              period: hasCustomDates ? null : _journalEntriesPeriod,
              dateFrom: hasCustomDates ? _journalEntriesDateFrom : null,
              dateTo: hasCustomDates ? _journalEntriesDateTo : null,
            ),
          );
          return;
        }

        emit(
          JournalEntriesSuccess(
            entries: List.unmodifiable(_journalEntries),
            period: hasCustomDates ? null : _journalEntriesPeriod,
            dateFrom: hasCustomDates ? _journalEntriesDateFrom : null,
            dateTo: hasCustomDates ? _journalEntriesDateTo : null,
            hasReachedMax:
                _journalEntriesCurrentPage >= _journalEntriesLastPage,
            isLoadingMore: false,
          ),
        );
      },
    );
  }
}
