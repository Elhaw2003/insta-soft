import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_item_movement_model.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_item_movement_args.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_lifecycle_args.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/shimmer/supplier_balances_list_shimmer.dart';

class SupplierItemMovementScreen extends StatefulWidget {
  const SupplierItemMovementScreen({super.key, required this.args});

  final SupplierItemMovementArgs args;

  @override
  State<SupplierItemMovementScreen> createState() =>
      _SupplierItemMovementScreenState();
}

class _SupplierItemMovementScreenState
    extends State<SupplierItemMovementScreen> {
  final _scrollController = ScrollController();

  bool get _isSingleItem => widget.args.isSingleItem;

  @override
  void initState() {
    super.initState();
    context.read<SupplierBalancesCubit>().loadSupplierItemMovement(
      code: widget.args.supplierCode,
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
      context.read<SupplierBalancesCubit>().loadMoreItemMovement();
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _isSingleItem
        ? (widget.args.itemName?.trim().isNotEmpty == true
              ? widget.args.itemName!
              : AppStrings.supplierSingleItemMovementTitle)
        : (widget.args.supplierName?.trim().isNotEmpty == true
              ? widget.args.supplierName!
              : AppStrings.supplierItemMovementTitle);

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
            child: BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
              buildWhen: (previous, current) =>
                  current is SupplierItemMovementSuccess ||
                  current is SupplierItemMovementEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  SupplierItemMovementSuccess s => s.period,
                  SupplierItemMovementEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  SupplierItemMovementSuccess s => s.dateFrom,
                  SupplierItemMovementEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  SupplierItemMovementSuccess s => s.dateTo,
                  SupplierItemMovementEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeItemMovementPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeItemMovementDateRange(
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
                  current is SupplierItemMovementLoading ||
                  current is SupplierItemMovementSuccess ||
                  current is SupplierItemMovementEmpty ||
                  current is SupplierItemMovementFailure,
              builder: (context, state) {
                if (state is SupplierItemMovementLoading ||
                    state is SupplierBalancesInitial) {
                  return const SupplierBalancesListShimmer(height: 1.8);
                }

                if (state is SupplierItemMovementFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierItemMovement(),
                  );
                }

                if (state is SupplierItemMovementEmpty) {
                  return Center(
                    child: Text(
                      AppStrings.noSupplierItemMovement,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  );
                }

                if (state is SupplierItemMovementSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierItemMovement(),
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
                          state.movements.length +
                          (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.movements.length) {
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
                          item: state.movements[index],
                          supplierCode: widget.args.supplierCode,
                          showSingleItemAction: !_isSingleItem,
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
  }
}

class _ItemMovementTile extends StatelessWidget {
  const _ItemMovementTile({
    required this.item,
    required this.supplierCode,
    required this.showSingleItemAction,
  });

  final SupplierItemMovementModel item;
  final String supplierCode;
  final bool showSingleItemAction;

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
              '${item.date}  •  ${AppStrings.total}: ${item.total.toStringAsFixed(2)}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(label: AppStrings.statement, value: item.statement),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.docNumber, value: item.docNumber),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.itemCode, value: item.itemCode),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.inQty,
              value: item.inQty.toStringAsFixed(2),
              valueColor: AppColors.success,
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.outQty,
              value: item.outQty.toStringAsFixed(2),
              valueColor: AppColors.error,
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
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.runningBalance,
              value: item.runningBalance.toStringAsFixed(2),
              valueColor: item.runningBalance < 0
                  ? AppColors.error
                  : item.runningBalance > 0
                  ? AppColors.success
                  : AppColors.primaryText,
            ),
            if (showSingleItemAction) ...[
              SizedBox(height: AppSpacing.lg),
              CustomButtonWidget(
                title: AppStrings.supplierSingleItemMovementTitle,
                onPressed: () {
                  context.push(
                    AppRoutes.supplierSingleItemMovement,
                    extra: SupplierItemMovementArgs(
                      supplierCode: supplierCode,
                      itemCode: item.itemCode,
                      itemName: item.itemName,
                    ),
                  );
                },
              ),
              SizedBox(height: AppSpacing.sm),
              CustomButtonWidget(
                title: AppStrings.supplierLifecycleTitle,
                onPressed: () {
                  context.push(
                    AppRoutes.supplierLifecycle,
                    extra: SupplierLifecycleArgs(
                      supplierCode: supplierCode,
                      itemCode: item.itemCode,
                      itemName: item.itemName,
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, this.valueColor});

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
