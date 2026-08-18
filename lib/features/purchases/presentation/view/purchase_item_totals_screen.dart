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
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_total_model.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/helpers/purchases_report_share_helper.dart';

class PurchaseItemTotalsScreen extends StatefulWidget {
  const PurchaseItemTotalsScreen({super.key});

  @override
  State<PurchaseItemTotalsScreen> createState() =>
      _PurchaseItemTotalsScreenState();
}

class _PurchaseItemTotalsScreenState extends State<PurchaseItemTotalsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<PurchasesCubit>().loadPurchaseItemTotals();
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
      context.read<PurchasesCubit>().loadMorePurchaseItemTotals();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PurchasesCubit, PurchasesState>(
      buildWhen: (previous, current) =>
          current is PurchaseItemTotalsLoading ||
          current is PurchaseItemTotalsSuccess ||
          current is PurchaseItemTotalsEmpty ||
          current is PurchaseItemTotalsFailure ||
          current is PurchasesInitial,
      builder: (context, state) {
        final success = state is PurchaseItemTotalsSuccess ? state : null;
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
          AppStrings.purchaseItemTotalsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => PurchasesReportShareHelper.sharePurchaseItemTotalsReport(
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
                  current is PurchaseItemTotalsSuccess ||
                  current is PurchaseItemTotalsEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  PurchaseItemTotalsSuccess s => s.period,
                  PurchaseItemTotalsEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  PurchaseItemTotalsSuccess s => s.dateFrom,
                  PurchaseItemTotalsEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  PurchaseItemTotalsSuccess s => s.dateTo,
                  PurchaseItemTotalsEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<PurchasesCubit>()
                        .changePurchaseItemTotalsPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<PurchasesCubit>()
                        .changePurchaseItemTotalsDateRange(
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
                  current is PurchaseItemTotalsLoading ||
                  current is PurchaseItemTotalsSuccess ||
                  current is PurchaseItemTotalsEmpty ||
                  current is PurchaseItemTotalsFailure,
              builder: (context, state) {
                if (state is PurchaseItemTotalsLoading ||
                    state is PurchasesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is PurchaseItemTotalsFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<PurchasesCubit>().retryPurchaseItemTotals(),
                  );
                }

                if (state is PurchaseItemTotalsEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<PurchasesCubit>().retryPurchaseItemTotals(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noPurchaseItemTotals,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is PurchaseItemTotalsSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<PurchasesCubit>().retryPurchaseItemTotals(),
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

                        return _ItemTotalTile(item: state.items[index]);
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

class _ItemTotalTile extends StatelessWidget {
  const _ItemTotalTile({required this.item});

  final PurchaseItemTotalModel item;

  @override
  Widget build(BuildContext context) {
    final unitSuffix = item.unit.isEmpty ? '' : '  •  ${item.unit}';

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
            item.name,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${AppStrings.itemCode}: ${item.itemCode}$unitSuffix',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(
              label: AppStrings.purchaseQty,
              value: item.qty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.purchaseReturnQty,
              value: item.returnQty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.netQty,
              value: item.netQty.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.purchaseTotal,
              value: item.total.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.returnsTotal,
              value: item.returnTotal.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.netPurchases,
              value: item.netTotal.toStringAsFixed(2),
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
