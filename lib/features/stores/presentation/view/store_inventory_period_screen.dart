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
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_dated_filter_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_dated_item_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_dated_summary_tile.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_empty_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_error_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_skeleton.dart';

class StoreInventoryPeriodScreen extends StatefulWidget {
  const StoreInventoryPeriodScreen({super.key});

  @override
  State<StoreInventoryPeriodScreen> createState() =>
      _StoreInventoryPeriodScreenState();
}

class _StoreInventoryPeriodScreenState
    extends State<StoreInventoryPeriodScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<StoresCubit>().loadDatedStores();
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
      context.read<StoresCubit>().loadMoreDated();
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
          AppStrings.storeInventoryPeriodTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<StoresCubit, StoresState>(
            buildWhen: (previous, current) =>
                current is StoreInventoryDatedLoading ||
                current is StoreInventoryDatedSuccess ||
                current is StoreInventoryDatedEmpty ||
                current is StoreInventoryDatedFailure ||
                current is StoreDatedFilterState,
            builder: (context, state) {
              final success = state is StoreInventoryDatedSuccess ? state : null;
              final canShare = success != null && success.items.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => StoresWarehousesReportShareHelper.shareInventoryPeriod(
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
            s is StoreDatedFilterState ||
            s is StoreInventoryDatedLoading ||
            s is StoreInventoryDatedSuccess ||
            s is StoreInventoryDatedEmpty ||
            s is StoreInventoryDatedFailure,
        builder: (context, state) {
          if (state is! StoreDatedFilterState) return const SizedBox.shrink();

          final filter = state;

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async =>
                context.read<StoresCubit>().loadDatedStores(),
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
                    child: InventoryDatedFilterCard(
                      stores: filter.stores,
                      selectedStoreCode: filter.selectedStoreCode,
                      isLoadingStores: filter.isLoadingStores,
                      storesError: filter.storesError,
                      reportType: filter.reportType,
                      unit: filter.unit,
                      includeZero: filter.includeZero,
                      period: filter.period,
                      dateFrom: filter.dateFrom,
                      dateTo: filter.dateTo,
                      isSubmitting: state is StoreInventoryDatedLoading,
                      onStoreChanged: (code) =>
                          context.read<StoresCubit>().selectDatedStore(code),
                      onReportTypeChanged: (type) =>
                          context
                              .read<StoresCubit>()
                              .changeDatedReportType(type),
                      onUnitChanged: (unit) =>
                          context.read<StoresCubit>().changeDatedUnit(unit),
                      onIncludeZeroChanged: (value) =>
                          context
                              .read<StoresCubit>()
                              .changeDatedIncludeZero(value),
                      onPeriodSelected: (period) =>
                          context
                              .read<StoresCubit>()
                              .selectDatedPeriod(period),
                      onCustomRangeSelected: (from, to) =>
                          context
                              .read<StoresCubit>()
                              .selectDatedCustomRange(from, to),
                      onSubmit: () =>
                          context.read<StoresCubit>().submitDatedReport(),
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

  Widget _buildResultSliver(StoreDatedFilterState state) {
    if (state is StoreInventoryDatedLoading) {
      return const SliverToBoxAdapter(child: InventorySkeleton());
    }

    if (state is StoreInventoryDatedFailure) {
      return SliverToBoxAdapter(
        child: InventoryErrorState(
          message: state.message,
          onRetry: () => context.read<StoresCubit>().retryDatedReport(),
        ),
      );
    }

    if (state is StoreInventoryDatedEmpty) {
      return const SliverToBoxAdapter(child: InventoryEmptyState());
    }

    if (state is StoreInventoryDatedSuccess) {
      final isDetailed = state.reportType == InventoryReportType.detailed;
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
              ? InventoryDatedItemCard(item: item)
              : InventoryDatedSummaryTile(item: item);
        },
      );
    }

    // idle — waiting for user to press show report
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
