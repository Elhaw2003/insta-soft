import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_detailed_row.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_mode.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_summary_row.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_lifecycle_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';

class CustomerLifecycleScreen extends StatefulWidget {
  const CustomerLifecycleScreen({super.key, required this.args});

  final CustomerLifecycleArgs args;

  @override
  State<CustomerLifecycleScreen> createState() =>
      _CustomerLifecycleScreenState();
}

class _CustomerLifecycleScreenState extends State<CustomerLifecycleScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<CustomerBalancesCubit>().loadCustomerLifecycle(
      customerCode: widget.args.customerCode,
      itemCode: widget.args.itemCode,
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
      context.read<CustomerBalancesCubit>().loadMoreLifecycle();
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.args.itemName?.trim().isNotEmpty == true
        ? widget.args.itemName!
        : AppStrings.customerLifecycleTitle;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title,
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
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerLifecycleSuccess ||
                  current is CustomerLifecycleEmpty,
              builder: (context, state) {
                final mode = switch (state) {
                  CustomerLifecycleSuccess s => s.mode,
                  CustomerLifecycleEmpty s => s.mode,
                  _ => CustomerLifecycleMode.summary,
                };
                final period = switch (state) {
                  CustomerLifecycleSuccess s => s.period,
                  CustomerLifecycleEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  CustomerLifecycleSuccess s => s.dateFrom,
                  CustomerLifecycleEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  CustomerLifecycleSuccess s => s.dateTo,
                  CustomerLifecycleEmpty s => s.dateTo,
                  _ => null,
                };

                return Column(
                  children: [
                    _LifecycleModeToggle(
                      mode: mode,
                      onChanged: (value) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeLifecycleMode(value);
                      },
                    ),
                    SizedBox(height: AppSpacing.sm),
                    CustomerPeriodSelectorWidget(
                      period: period,
                      dateFrom: dateFrom,
                      dateTo: dateTo,
                      onPeriodSelected: (value) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeLifecyclePeriod(value);
                      },
                      onCustomRangeSelected: (from, to) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeLifecycleDateRange(
                              dateFrom: from,
                              dateTo: to,
                            );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerLifecycleLoading ||
                  current is CustomerLifecycleSuccess ||
                  current is CustomerLifecycleEmpty ||
                  current is CustomerLifecycleFailure,
              builder: (context, state) {
                if (state is CustomerLifecycleLoading ||
                    state is CustomerBalancesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is CustomerLifecycleFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerLifecycle(),
                  );
                }

                if (state is CustomerLifecycleEmpty) {
                  return Center(
                    child: Text(
                      AppStrings.noCustomerLifecycle,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  );
                }

                if (state is CustomerLifecycleSuccess) {
                  final itemCount = state.mode == CustomerLifecycleMode.summary
                      ? state.summaryRows.length
                      : state.detailedRows.length;

                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerLifecycle(),
                    child: ListView.separated(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      itemCount: itemCount + (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= itemCount) {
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

                        if (state.mode == CustomerLifecycleMode.summary) {
                          return _SummaryTile(row: state.summaryRows[index]);
                        }
                        return _DetailedTile(row: state.detailedRows[index]);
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
  }
}

class _LifecycleModeToggle extends StatelessWidget {
  const _LifecycleModeToggle({
    required this.mode,
    required this.onChanged,
  });

  final CustomerLifecycleMode mode;
  final ValueChanged<CustomerLifecycleMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ModeChip(
              label: AppStrings.lifecycleSummary,
              selected: mode == CustomerLifecycleMode.summary,
              onTap: () => onChanged(CustomerLifecycleMode.summary),
            ),
          ),
          Expanded(
            child: _ModeChip(
              label: AppStrings.lifecycleDetailed,
              selected: mode == CustomerLifecycleMode.detailed,
              onTap: () => onChanged(CustomerLifecycleMode.detailed),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.subtitle.copyWith(
              color: selected ? AppColors.white : AppColors.primaryText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({required this.row});

  final CustomerLifecycleSummaryRow row;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight.withValues(alpha: 0.7)),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              row.itemName,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '${AppStrings.itemCode}: ${row.itemCode}  •  ${row.itemUnit}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            _InfoRow(
              label: AppStrings.qtySold,
              value: row.soldQty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.returnedQty,
              value: row.returnedQty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.netQty,
              value: row.netQty.toStringAsFixed(2),
              valueColor: AppColors.primaryDark,
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.soldTotal,
              value: row.soldTotal.toStringAsFixed(2),
              valueColor: AppColors.success,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailedTile extends StatelessWidget {
  const _DetailedTile({required this.row});

  final CustomerLifecycleDetailedRow row;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight.withValues(alpha: 0.7)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          childrenPadding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.secondaryText,
          title: Text(
            '${row.itemName}  •  ${row.type}',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${row.date}  •  ${AppStrings.total}: ${row.total.toStringAsFixed(2)}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(label: AppStrings.invoiceNumber, value: row.invoiceNumber),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.unit, value: row.unit),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.qty, value: row.qty.toStringAsFixed(2)),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.price,
              value: row.price.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.total,
              value: row.total.toStringAsFixed(2),
              valueColor: AppColors.primaryDark,
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.invoiceTotal,
              value: row.invoiceTotal.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.invoicePaid,
              value: row.invoicePaid.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.invoiceResidual,
              value: row.invoiceResidual.toStringAsFixed(2),
              valueColor: AppColors.error,
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.paymentType, value: row.paymentType),
            if (row.stockBalanceAfter != null) ...[
              SizedBox(height: AppSpacing.sm),
              _InfoRow(
                label: AppStrings.stockBalanceAfter,
                value: row.stockBalanceAfter!.toStringAsFixed(2),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.subtitle.copyWith(
              color: valueColor ?? AppColors.primaryText,
              fontWeight: FontWeight.w600,
            ),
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
