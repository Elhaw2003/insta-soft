import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/helpers/accounts_report_share_helper.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/widgets/account_trial_balance_tile_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';

class AccountTrialBalanceScreen extends StatefulWidget {
  const AccountTrialBalanceScreen({super.key});

  @override
  State<AccountTrialBalanceScreen> createState() =>
      _AccountTrialBalanceScreenState();
}

class _AccountTrialBalanceScreenState extends State<AccountTrialBalanceScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<AccountsCubit>().loadAccountTrialBalance();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<AccountsCubit>().loadMoreTrialBalance();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit, AccountsState>(
      buildWhen: (previous, current) =>
          current is AccountTrialBalanceLoading ||
          current is AccountTrialBalanceSuccess ||
          current is AccountTrialBalanceEmpty ||
          current is AccountTrialBalanceFailure ||
          current is AccountsInitial,
      builder: (context, state) {
        final success = state is AccountTrialBalanceSuccess ? state : null;
        final canShare = success != null && success.items.isNotEmpty;

        return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.accountTrialBalanceTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => AccountsReportShareHelper.shareTrialBalanceReport(
                      context: context,
                      state: success,
                    )
                : null,
            icon: const Icon(Icons.share_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: BlocBuilder<AccountsCubit, AccountsState>(
              buildWhen: (previous, current) =>
                  current is AccountTrialBalanceSuccess ||
                  current is AccountTrialBalanceEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  AccountTrialBalanceSuccess s => s.period,
                  AccountTrialBalanceEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  AccountTrialBalanceSuccess s => s.dateFrom,
                  AccountTrialBalanceEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  AccountTrialBalanceSuccess s => s.dateTo,
                  AccountTrialBalanceEmpty s => s.dateTo,
                  _ => null,
                };
                final totals = switch (state) {
                  AccountTrialBalanceSuccess s => s.totals,
                  AccountTrialBalanceEmpty s => s.totals,
                  _ => null,
                };

                return Column(
                  children: [
                    CustomerPeriodSelectorWidget(
                      period: period,
                      dateFrom: dateFrom,
                      dateTo: dateTo,
                      onPeriodSelected: (value) {
                        context.read<AccountsCubit>().changeTrialBalancePeriod(
                          value,
                        );
                      },
                      onCustomRangeSelected: (from, to) {
                        context
                            .read<AccountsCubit>()
                            .changeTrialBalanceDateRange(
                              dateFrom: from,
                              dateTo: to,
                            );
                      },
                    ),
                    if (totals != null) ...[
                      SizedBox(height: AppSpacing.md),
                      _TotalsHeader(totals: totals),
                    ],
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<AccountsCubit, AccountsState>(
              buildWhen: (previous, current) =>
                  current is AccountTrialBalanceLoading ||
                  current is AccountTrialBalanceSuccess ||
                  current is AccountTrialBalanceEmpty ||
                  current is AccountTrialBalanceFailure,
              builder: (context, state) {
                if (state is AccountTrialBalanceLoading ||
                    state is AccountsInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is AccountTrialBalanceFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<AccountsCubit>()
                        .retryAccountTrialBalance(),
                  );
                }

                if (state is AccountTrialBalanceEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<AccountsCubit>()
                        .retryAccountTrialBalance(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noAccountTrialBalance,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is AccountTrialBalanceSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<AccountsCubit>()
                        .retryAccountTrialBalance(),
                    child: ListView.separated(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      itemCount:
                          state.items.length + (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.items.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: AppSpacing.md,
                            ),
                            child: Center(
                              child: SizedBox(
                                width: AppSpacing.xxl,
                                height: AppSpacing.xxl,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          );
                        }

                        return AccountTrialBalanceTileWidget(
                          item: state.items[index],
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
        );
      },
    );
  }
}

class _TotalsHeader extends StatelessWidget {
  const _TotalsHeader({required this.totals});

  final AccountTrialBalanceTotalsModel totals;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          _TotalsRow(
            label: AppStrings.debit,
            value: totals.debit.toStringAsFixed(2),
            valueColor: AppColors.error,
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.credit,
            value: totals.credit.toStringAsFixed(2),
            valueColor: AppColors.success,
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.difference,
            value: totals.difference.toStringAsFixed(2),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({
    required this.label,
    required this.value,
    this.emphasized = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool emphasized;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: emphasized ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: AppTextStyles.subtitle.copyWith(
            color: valueColor ?? AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
            ),
            SizedBox(height: AppSpacing.xl),
            CustomButtonWidget(title: AppStrings.retry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
