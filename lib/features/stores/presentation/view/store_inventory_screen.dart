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
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_empty_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_error_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_filter_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_item_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_skeleton.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_summary_tile.dart';

class StoreInventoryScreen extends StatefulWidget {
  const StoreInventoryScreen({super.key});

  @override
  State<StoreInventoryScreen> createState() => _StoreInventoryScreenState();
}

class _StoreInventoryScreenState extends State<StoreInventoryScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<StoresCubit>().loadStores();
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
      context.read<StoresCubit>().loadMoreInventory();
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
          AppStrings.storeInventoryTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<StoresCubit, StoresState>(
            buildWhen: (previous, current) =>
                current is StoreInventoryLoading ||
                current is StoreInventorySuccess ||
                current is StoreInventoryEmpty ||
                current is StoreInventoryFailure ||
                current is StoreFilterState,
            builder: (context, state) {
              final success = state is StoreInventorySuccess ? state : null;
              final canShare = success != null && success.items.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => StoresWarehousesReportShareHelper.shareInventory(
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
            s is StoreFilterState ||
            s is StoreInventoryLoading ||
            s is StoreInventorySuccess ||
            s is StoreInventoryEmpty ||
            s is StoreInventoryFailure,
        builder: (context, state) {
          // show nothing until we have inventory-related state
          if (state is! StoreFilterState) return const SizedBox.shrink();

          final filter = state;

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async =>
                context.read<StoresCubit>().loadStores(),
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
                      isSubmitting: state is StoreInventoryLoading,
                      onStoreChanged: (code) =>
                          context.read<StoresCubit>().selectStore(code),
                      onReportTypeChanged: (type) =>
                          context.read<StoresCubit>().changeReportType(type),
                      onUnitChanged: (unit) =>
                          context.read<StoresCubit>().changeUnit(unit),
                      onIncludeZeroChanged: (value) =>
                          context.read<StoresCubit>().changeIncludeZero(value),
                      onSubmit: () =>
                          context.read<StoresCubit>().submitInventoryReport(),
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

  Widget _buildResultSliver(StoreFilterState state) {
    if (state is StoreInventoryLoading) {
      return const SliverToBoxAdapter(child: InventorySkeleton());
    }

    if (state is StoreInventoryFailure) {
      return SliverToBoxAdapter(
        child: InventoryErrorState(
          message: state.message,
          onRetry: () =>
              context.read<StoresCubit>().retryInventoryReport(),
        ),
      );
    }

    if (state is StoreInventoryEmpty) {
      return const SliverToBoxAdapter(child: InventoryEmptyState());
    }

    if (state is StoreInventorySuccess) {
      final isDetailed =
          state.reportType == InventoryReportType.detailed;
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
          final item = state.items[index];
          return isDetailed
              ? InventoryItemCard(item: item)
              : InventorySummaryTile(item: item);
        },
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
