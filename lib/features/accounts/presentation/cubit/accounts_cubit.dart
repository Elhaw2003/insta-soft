import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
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

  Future<void> loadAccountTrialBalance() async {
    _trialBalancePeriod = defaultPeriod;
    _trialBalanceDateFrom = null;
    _trialBalanceDateTo = null;
    await _loadTrialBalanceInitial();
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

  Future<void> retryAccountTrialBalance() => _loadTrialBalanceInitial();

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

  Future<void> _loadTrialBalanceInitial() async {
    _trialBalanceCurrentPage = 1;
    _trialBalances.clear();
    _trialBalanceTotals = null;
    emit(const AccountTrialBalanceLoading());
    await _fetchTrialBalancePage(page: 1, append: false);
  }

  Future<void> _fetchTrialBalancePage({
    required int page,
    required bool append,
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
}
