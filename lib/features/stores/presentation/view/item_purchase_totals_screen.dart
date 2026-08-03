import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_items_report_share_helper.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_empty_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_error_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_skeleton.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/item_period_filter_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/item_totals_card.dart';

class ItemPurchaseTotalsScreen extends StatefulWidget {
  const ItemPurchaseTotalsScreen({super.key});

  @override
  State<ItemPurchaseTotalsScreen> createState() =>
      _ItemPurchaseTotalsScreenState();
}

class _ItemPurchaseTotalsScreenState extends State<ItemPurchaseTotalsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<StoresCubit>().loadItemPurchaseTotals();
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
      context.read<StoresCubit>().loadMoreItemPurchaseTotals();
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
          AppStrings.itemPurchaseTotalsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<StoresCubit, StoresState>(
            buildWhen: (previous, current) =>
                current is ItemPurchaseTotalsFilterState ||
                current is ItemPurchaseTotalsLoading ||
                current is ItemPurchaseTotalsSuccess ||
                current is ItemPurchaseTotalsEmpty ||
                current is ItemPurchaseTotalsFailure,
            builder: (context, state) {
              final success = state is ItemPurchaseTotalsSuccess ? state : null;
              final canShare = success != null && success.items.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => StoresItemsReportShareHelper.shareItemPurchaseTotals(
                          context: context,
                          state: success,
                        )
                    : null,
                icon: const Icon(Icons.share_outlined),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<StoresCubit, StoresState>(
        buildWhen: (_, s) =>
            s is ItemPurchaseTotalsFilterState ||
            s is ItemPurchaseTotalsLoading ||
            s is ItemPurchaseTotalsSuccess ||
            s is ItemPurchaseTotalsEmpty ||
            s is ItemPurchaseTotalsFailure,
        builder: (context, state) {
          final period = switch (state) {
            ItemPurchaseTotalsFilterState s => s.period,
            _ => CustomerPeriodHelper.defaultPeriod,
          };
          final dateFrom = switch (state) {
            ItemPurchaseTotalsFilterState s => s.dateFrom,
            _ => null,
          };
          final dateTo = switch (state) {
            ItemPurchaseTotalsFilterState s => s.dateTo,
            _ => null,
          };

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async =>
                context.read<StoresCubit>().loadItemPurchaseTotals(),
            child: CustomScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: ItemPeriodFilterCard(
                      period: period,
                      dateFrom: dateFrom,
                      dateTo: dateTo,
                      isSubmitting: state is ItemPurchaseTotalsLoading,
                      onPeriodSelected: (value) => context
                          .read<StoresCubit>()
                          .selectItemPurchasePeriod(value),
                      onCustomRangeSelected: (from, to) => context
                          .read<StoresCubit>()
                          .selectItemPurchaseCustomRange(from, to),
                      onSubmit: () =>
                          context.read<StoresCubit>().submitItemPurchaseTotals(),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.xl,
                  ),
                  sliver: _buildResultSliver(state),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultSliver(StoresState state) {
    if (state is ItemPurchaseTotalsLoading) {
      return const SliverToBoxAdapter(child: InventorySkeleton());
    }

    if (state is ItemPurchaseTotalsFailure) {
      return SliverToBoxAdapter(
        child: InventoryErrorState(
          message: state.message,
          onRetry: () => context.read<StoresCubit>().retryItemPurchaseTotals(),
        ),
      );
    }

    if (state is ItemPurchaseTotalsEmpty) {
      return const SliverToBoxAdapter(child: InventoryEmptyState());
    }

    if (state is ItemPurchaseTotalsSuccess) {
      return SliverList.separated(
        itemCount: state.items.length + (state.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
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
          return ItemTotalsCard.fromPurchaseTotal(state.items[index]);
        },
      );
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
        child: Text(
          AppStrings.selectFiltersThenShowReport,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ),
    );
  }
}
