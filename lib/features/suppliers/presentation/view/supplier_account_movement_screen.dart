import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_account_movement_model.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';

class SupplierAccountMovementScreen extends StatefulWidget {
  const SupplierAccountMovementScreen({
    super.key,
    required this.supplierCode,
  });

  final String supplierCode;

  @override
  State<SupplierAccountMovementScreen> createState() =>
      _SupplierAccountMovementScreenState();
}

class _SupplierAccountMovementScreenState
    extends State<SupplierAccountMovementScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<SupplierBalancesCubit>().loadSupplierAccountMovement(
      code: widget.supplierCode,
    );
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
      context.read<SupplierBalancesCubit>().loadMoreAccountMovement();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.supplierAccountMovementTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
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
            child: BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
              buildWhen: (previous, current) =>
                  current is SupplierAccountMovementSuccess ||
                  current is SupplierAccountMovementEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  SupplierAccountMovementSuccess s => s.period,
                  SupplierAccountMovementEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  SupplierAccountMovementSuccess s => s.dateFrom,
                  SupplierAccountMovementEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  SupplierAccountMovementSuccess s => s.dateTo,
                  SupplierAccountMovementEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeAccountMovementPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeAccountMovementDateRange(
                          dateFrom: from,
                          dateTo: to,
                        );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
              buildWhen: (previous, current) =>
                  current is SupplierAccountMovementLoading ||
                  current is SupplierAccountMovementSuccess ||
                  current is SupplierAccountMovementEmpty ||
                  current is SupplierAccountMovementFailure,
              builder: (context, state) {
                if (state is SupplierAccountMovementLoading ||
                    state is SupplierBalancesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is SupplierAccountMovementFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierAccountMovement(),
                  );
                }

                final openingBalance = switch (state) {
                  SupplierAccountMovementSuccess s => s.openingBalance,
                  SupplierAccountMovementEmpty s => s.openingBalance,
                  _ => 0,
                };

                if (state is SupplierAccountMovementEmpty) {
                  return ListView(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    children: [
                      _OpeningBalanceCard(openingBalance: openingBalance),
                      SizedBox(height: AppSpacing.xl),
                      Center(
                        child: Text(
                          AppStrings.noSupplierAccountMovement,
                          style: AppTextStyles.subtitle.copyWith(
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ],
                  );
                }

                if (state is SupplierAccountMovementSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierAccountMovement(),
                    child: ListView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      children: [
                        _OpeningBalanceCard(openingBalance: openingBalance),
                        SizedBox(height: AppSpacing.lg),
                        _MovementHeader(),
                        SizedBox(height: AppSpacing.sm),
                        ...state.movements.map(
                          (item) => Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.sm),
                            child: _MovementRow(item: item),
                          ),
                        ),
                        if (state.isLoadingMore)
                          Padding(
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
                          ),
                      ],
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
  }
}

class _OpeningBalanceCard extends StatelessWidget {
  const _OpeningBalanceCard({required this.openingBalance});

  final num openingBalance;

  @override
  Widget build(BuildContext context) {
    final balanceColor = openingBalance < 0
        ? AppColors.error
        : openingBalance > 0
        ? AppColors.success
        : AppColors.primaryDark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_wallet_outlined, color: AppColors.primary),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              AppStrings.openingBalanceAmount,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            openingBalance.toStringAsFixed(2),
            style: AppTextStyles.title.copyWith(
              color: balanceColor,
              fontSize: AppFontSize.xl,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovementHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: _HeaderLabel(AppStrings.date)),
          Expanded(child: _HeaderLabel(AppStrings.debit, alignEnd: true)),
          Expanded(child: _HeaderLabel(AppStrings.credit, alignEnd: true)),
          Expanded(
            flex: 2,
            child: _HeaderLabel(AppStrings.runningBalance, alignEnd: true),
          ),
        ],
      ),
    );
  }
}

class _HeaderLabel extends StatelessWidget {
  const _HeaderLabel(this.text, {this.alignEnd = false});

  final String text;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: alignEnd ? TextAlign.end : TextAlign.start,
      style: AppTextStyles.subtitle.copyWith(
        color: AppColors.primaryDark,
        fontWeight: FontWeight.w700,
        fontSize: AppFontSize.sm,
      ),
    );
  }
}

class _MovementRow extends StatelessWidget {
  const _MovementRow({required this.item});

  final SupplierAccountMovementModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.greyLight.withValues(alpha: 0.7)),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              item.date,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              item.debit.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
            ),
          ),
          Expanded(
            child: Text(
              item.credit.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: AppTextStyles.subtitle.copyWith(color: AppColors.success),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              item.runningBalance.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: AppTextStyles.subtitle.copyWith(
                color: item.runningBalance < 0
                    ? AppColors.error
                    : item.runningBalance > 0
                    ? AppColors.success
                    : AppColors.primaryText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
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
