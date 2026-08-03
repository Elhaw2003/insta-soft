import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_warehouses_report_share_helper.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_cost_item_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_cost_summary_tile.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_cost_total_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_empty_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_error_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_filter_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_skeleton.dart';

class StoreInventoryCostScreen extends StatefulWidget {
  const StoreInventoryCostScreen({super.key});

  @override
  State<StoreInventoryCostScreen> createState() =>
      _StoreInventoryCostScreenState();
}

class _StoreInventoryCostScreenState
    extends State<StoreInventoryCostScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<StoresCubit>().loadCostStores();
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
      context.read<StoresCubit>().loadMoreCost();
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
          AppStrings.storeInventoryCostTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<StoresCubit, StoresState>(
            buildWhen: (previous, current) =>
                current is StoreInventoryCostLoading ||
                current is StoreInventoryCostSuccess ||
                current is StoreInventoryCostEmpty ||
                current is StoreInventoryCostFailure ||
                current is StoreCostFilterState,
            builder: (context, state) {
              final success = state is StoreInventoryCostSuccess ? state : null;
              final canShare = success != null && success.items.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => StoresWarehousesReportShareHelper.shareInventoryCost(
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
            s is StoreCostFilterState ||
            s is StoreInventoryCostLoading ||
            s is StoreInventoryCostSuccess ||
            s is StoreInventoryCostEmpty ||
            s is StoreInventoryCostFailure,
        builder: (context, state) {
          if (state is! StoreCostFilterState) return const SizedBox.shrink();

          final filter = state;

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async =>
                context.read<StoresCubit>().loadCostStores(),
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
                    child: InventoryFilterCard(
                      stores: filter.stores,
                      selectedStoreCode: filter.selectedStoreCode,
                      isLoadingStores: filter.isLoadingStores,
                      storesError: filter.storesError,
                      reportType: filter.reportType,
                      unit: filter.unit,
                      includeZero: filter.includeZero,
                      isSubmitting: state is StoreInventoryCostLoading,
                      onStoreChanged: (code) =>
                          context.read<StoresCubit>().selectCostStore(code),
                      onReportTypeChanged: (type) =>
                          context.read<StoresCubit>().changeCostReportType(type),
                      onUnitChanged: (unit) =>
                          context.read<StoresCubit>().changeCostUnit(unit),
                      onIncludeZeroChanged: (value) =>
                          context.read<StoresCubit>().changeCostIncludeZero(value),
                      onSubmit: () =>
                          context.read<StoresCubit>().submitCostReport(),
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

  Widget _buildResultSliver(StoreCostFilterState state) {
    if (state is StoreInventoryCostLoading) {
      return const SliverToBoxAdapter(child: InventorySkeleton());
    }

    if (state is StoreInventoryCostFailure) {
      return SliverToBoxAdapter(
        child: InventoryErrorState(
          message: state.message,
          onRetry: () => context.read<StoresCubit>().retryCostReport(),
        ),
      );
    }

    if (state is StoreInventoryCostEmpty) {
      return const SliverToBoxAdapter(child: InventoryEmptyState());
    }

    if (state is StoreInventoryCostSuccess) {
      final isDetailed = state.reportType == InventoryReportType.detailed;
      return SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.md),
              child: InventoryCostTotalCard(costSum: state.costSum),
            ),
          ),
          SliverList.separated(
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
              final item = state.items[index];
              return isDetailed
                  ? InventoryCostItemCard(item: item)
                  : InventoryCostSummaryTile(item: item);
            },
          ),
        ],
      );
    }

    // idle / filter-only state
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
