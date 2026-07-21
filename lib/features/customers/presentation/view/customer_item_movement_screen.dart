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
import 'package:insta_soft_app/features/customers/data/models/customer_item_movement_model.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_item_movement_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_lifecycle_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';

class CustomerItemMovementScreen extends StatefulWidget {
  const CustomerItemMovementScreen({super.key, required this.args});

  final CustomerItemMovementArgs args;

  @override
  State<CustomerItemMovementScreen> createState() =>
      _CustomerItemMovementScreenState();
}

class _CustomerItemMovementScreenState
    extends State<CustomerItemMovementScreen> {
  final _scrollController = ScrollController();

  bool get _isSingleItem => widget.args.isSingleItem;

  @override
  void initState() {
    super.initState();
    context.read<CustomerBalancesCubit>().loadCustomerItemMovement(
      code: widget.args.customerCode,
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
      context.read<CustomerBalancesCubit>().loadMoreItemMovement();
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _isSingleItem
        ? (widget.args.itemName?.trim().isNotEmpty == true
              ? widget.args.itemName!
              : AppStrings.customerSingleItemMovementTitle)
        : AppStrings.customerItemMovementTitle;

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
                  current is CustomerItemMovementSuccess ||
                  current is CustomerItemMovementEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  CustomerItemMovementSuccess s => s.period,
                  CustomerItemMovementEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  CustomerItemMovementSuccess s => s.dateFrom,
                  CustomerItemMovementEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  CustomerItemMovementSuccess s => s.dateTo,
                  CustomerItemMovementEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<CustomerBalancesCubit>()
                        .changeItemMovementPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<CustomerBalancesCubit>()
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
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerItemMovementLoading ||
                  current is CustomerItemMovementSuccess ||
                  current is CustomerItemMovementEmpty ||
                  current is CustomerItemMovementFailure,
              builder: (context, state) {
                if (state is CustomerItemMovementLoading ||
                    state is CustomerBalancesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is CustomerItemMovementFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerItemMovement(),
                  );
                }

                if (state is CustomerItemMovementEmpty) {
                  return Center(
                    child: Text(
                      AppStrings.noCustomerItemMovement,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  );
                }

                if (state is CustomerItemMovementSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerItemMovement(),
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
                          customerCode: widget.args.customerCode,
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
    required this.customerCode,
    required this.showSingleItemAction,
  });

  final CustomerItemMovementModel item;
  final String customerCode;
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
                title: AppStrings.customerSingleItemMovementTitle,
                onPressed: () {
                  context.push(
                    AppRoutes.customerSingleItemMovement,
                    extra: CustomerItemMovementArgs(
                      customerCode: customerCode,
                      itemCode: item.itemCode,
                      itemName: item.itemName,
                    ),
                  );
                },
              ),
              SizedBox(height: AppSpacing.sm),
              CustomButtonWidget(
                title: AppStrings.customerLifecycleTitle,
                onPressed: () {
                  context.push(
                    AppRoutes.customerLifecycle,
                    extra: CustomerLifecycleArgs(
                      customerCode: customerCode,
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
