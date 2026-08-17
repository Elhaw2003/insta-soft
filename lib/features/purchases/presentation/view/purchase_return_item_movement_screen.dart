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
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_movement_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/helpers/purchases_report_share_helper.dart';

class PurchaseReturnItemMovementScreen extends StatefulWidget {
  const PurchaseReturnItemMovementScreen({super.key});

  @override
  State<PurchaseReturnItemMovementScreen> createState() =>
      _PurchaseReturnItemMovementScreenState();
}

class _PurchaseReturnItemMovementScreenState extends State<PurchaseReturnItemMovementScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<PurchasesCubit>().loadPurchaseReturnItemsMovement();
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
      context.read<PurchasesCubit>().loadMorePurchaseReturnItemsMovement();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PurchasesCubit, PurchasesState>(
      buildWhen: (previous, current) =>
          current is PurchaseReturnItemsMovementLoading ||
          current is PurchaseReturnItemsMovementSuccess ||
          current is PurchaseReturnItemsMovementEmpty ||
          current is PurchaseReturnItemsMovementFailure ||
          current is PurchasesInitial,
      builder: (context, state) {
        final success = state is PurchaseReturnItemsMovementSuccess ? state : null;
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
          AppStrings.purchaseReturnItemMovementTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => PurchasesReportShareHelper.sharePurchaseReturnItemsMovementReport(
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
            child: BlocBuilder<PurchasesCubit, PurchasesState>(
              buildWhen: (previous, current) =>
                  current is PurchaseReturnItemsMovementSuccess ||
                  current is PurchaseReturnItemsMovementEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  PurchaseReturnItemsMovementSuccess s => s.period,
                  PurchaseReturnItemsMovementEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  PurchaseReturnItemsMovementSuccess s => s.dateFrom,
                  PurchaseReturnItemsMovementEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  PurchaseReturnItemsMovementSuccess s => s.dateTo,
                  PurchaseReturnItemsMovementEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context.read<PurchasesCubit>().changePurchaseReturnItemsMovementPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context.read<PurchasesCubit>().changePurchaseReturnItemsMovementDateRange(
                      dateFrom: from,
                      dateTo: to,
                    );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<PurchasesCubit, PurchasesState>(
              buildWhen: (previous, current) =>
                  current is PurchaseReturnItemsMovementLoading ||
                  current is PurchaseReturnItemsMovementSuccess ||
                  current is PurchaseReturnItemsMovementEmpty ||
                  current is PurchaseReturnItemsMovementFailure,
              builder: (context, state) {
                if (state is PurchaseReturnItemsMovementLoading ||
                    state is PurchasesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is PurchaseReturnItemsMovementFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<PurchasesCubit>().retryPurchaseReturnItemsMovement(),
                  );
                }

                if (state is PurchaseReturnItemsMovementEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<PurchasesCubit>()
                        .retryPurchaseReturnItemsMovement(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(AppSpacing.lg),
                      children: [
                        if (state.totals != null) ...[
                          _TotalsHeader(totals: state.totals!),
                          SizedBox(height: AppSpacing.xl),
                        ],
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.2,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noPurchaseReturnItemMovement,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is PurchaseReturnItemsMovementSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<PurchasesCubit>().retryPurchaseReturnItemsMovement(),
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
                          state.items.length +
                          (state.totals != null ? 1 : 0) +
                          (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (state.totals != null && index == 0) {
                          return _TotalsHeader(totals: state.totals!);
                        }

                        final start = state.totals != null ? 1 : 0;
                        final itemIndex = index - start;

                        if (itemIndex >= state.items.length) {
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

                        return _ItemMovementTile(
                          item: state.items[itemIndex],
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

  final PurchaseItemsMovementTotalsModel totals;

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
            label: AppStrings.qtySum,
            value: totals.qtySum.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.totalSum,
            value: totals.totalSum.toStringAsFixed(2),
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
  });

  final String label;
  final String value;
  final bool emphasized;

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
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ItemMovementTile extends StatelessWidget {
  const _ItemMovementTile({required this.item});

  final PurchaseItemMovementModel item;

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
            item.itemName,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${AppStrings.invoiceNumber}: ${item.invoiceNumber}  •  ${item.date}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(label: AppStrings.unit, value: item.unit),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.qty,
              value: item.qty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.price,
              value: item.price.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.total,
              value: item.total.toStringAsFixed(2),
              valueColor: AppColors.primaryDark,
            ),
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
