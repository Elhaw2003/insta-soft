import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_warehouses_report_share_helper.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_empty_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_error_state.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/inventory_skeleton.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/store_movement_filter_card.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/store_movement_item_card.dart';

class StoreMovementScreen extends StatefulWidget {
  const StoreMovementScreen({super.key});

  @override
  State<StoreMovementScreen> createState() => _StoreMovementScreenState();
}

class _StoreMovementScreenState extends State<StoreMovementScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<StoresCubit>().loadMovementStores();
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
      context.read<StoresCubit>().loadMoreMovement();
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
          AppStrings.storeMovementTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<StoresCubit, StoresState>(
            buildWhen: (previous, current) =>
                current is StoreMovementLoading ||
                current is StoreMovementSuccess ||
                current is StoreMovementEmpty ||
                current is StoreMovementFailure ||
                current is StoreMovementFilterState,
            builder: (context, state) {
              final success = state is StoreMovementSuccess ? state : null;
              final canShare = success != null && success.items.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => StoresWarehousesReportShareHelper.shareMovement(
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
            s is StoreMovementFilterState ||
            s is StoreMovementLoading ||
            s is StoreMovementSuccess ||
            s is StoreMovementEmpty ||
            s is StoreMovementFailure,
        builder: (context, state) {
          if (state is! StoreMovementFilterState) {
            return const SizedBox.shrink();
          }

          final filter = state;

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async =>
                context.read<StoresCubit>().loadMovementStores(),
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
                    child: StoreMovementFilterCard(
                      stores: filter.stores,
                      selectedStoreCode: filter.selectedStoreCode,
                      isLoadingStores: filter.isLoadingStores,
                      storesError: filter.storesError,
                      unit: filter.unit,
                      includeZero: filter.includeZero,
                      period: filter.period,
                      dateFrom: filter.dateFrom,
                      dateTo: filter.dateTo,
                      isSubmitting: state is StoreMovementLoading,
                      onStoreChanged: (code) =>
                          context.read<StoresCubit>().selectMovementStore(code),
                      onUnitChanged: (unit) =>
                          context.read<StoresCubit>().changeMovementUnit(unit),
                      onIncludeZeroChanged: (value) => context
                          .read<StoresCubit>()
                          .changeMovementIncludeZero(value),
                      onPeriodSelected: (period) => context
                          .read<StoresCubit>()
                          .selectMovementPeriod(period),
                      onCustomRangeSelected: (from, to) => context
                          .read<StoresCubit>()
                          .selectMovementCustomRange(from, to),
                      onSubmit: () =>
                          context.read<StoresCubit>().submitMovementReport(),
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

  Widget _buildResultSliver(StoreMovementFilterState state) {
    if (state is StoreMovementLoading) {
      return const SliverToBoxAdapter(child: InventorySkeleton());
    }

    if (state is StoreMovementFailure) {
      return SliverToBoxAdapter(
        child: InventoryErrorState(
          message: state.message,
          onRetry: () => context.read<StoresCubit>().retryMovementReport(),
        ),
      );
    }

    if (state is StoreMovementEmpty) {
      return const SliverToBoxAdapter(child: InventoryEmptyState());
    }

    if (state is StoreMovementSuccess) {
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
          return StoreMovementItemCard(item: state.items[index]);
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
