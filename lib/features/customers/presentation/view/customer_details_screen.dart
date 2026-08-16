import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_report_share_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_account_movement_entry_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_item_movement_entry_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_kpi_grid_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_summary_card_widget.dart';

class CustomerDetailsScreen extends StatefulWidget {
  const CustomerDetailsScreen({
    super.key,
    required this.customerCode,
    this.phone,
  });

  final String customerCode;
  final String? phone;

  @override
  State<CustomerDetailsScreen> createState() => _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CustomerBalancesCubit>().loadCustomerStatistics(
      code: widget.customerCode,
    );
  }

  Future<void> _onSharePressed(CustomerStatisticsSuccess state) async {
    await CustomerReportShareHelper.shareCustomerDetailsReport(
      context: context,
      state: state,
      preferredPhone: widget.phone,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
      builder: (context, state) {
        final successState =
            state is CustomerStatisticsSuccess ? state : null;
        final canShare = successState != null;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            foregroundColor: AppColors.primaryDark,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              AppStrings.customerProfile,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xl,
              ),
            ),
            actions: [
              IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => _onSharePressed(successState)
                    : null,
                icon: const Icon(Icons.share_outlined),
              ),
            ],
          ),
          body: _buildBody(state),
        );
      },
    );
  }

  Widget _buildBody(CustomerBalancesState state) {
    if (state is CustomerStatisticsLoading ||
        state is CustomerBalancesInitial) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state is CustomerStatisticsFailure) {
      return _MessageView(
        message: state.message,
        isError: true,
        onRetry: () =>
            context.read<CustomerBalancesCubit>().retryCustomerStatistics(),
      );
    }

    if (state is CustomerStatisticsEmpty) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () =>
            context.read<CustomerBalancesCubit>().retryCustomerStatistics(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.25),
            const _MessageView(message: AppStrings.noCustomerStatistics),
          ],
        ),
      );
    }

    if (state is CustomerStatisticsSuccess) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () =>
            context.read<CustomerBalancesCubit>().retryCustomerStatistics(),
        child: AnimatedSwitcher(
          duration: AppDurations.normal,
          child: _StatisticsDashboard(
            key: ValueKey(
              '${state.period}_${state.dateFrom}_${state.dateTo}',
            ),
            state: state,
            customerCode: widget.customerCode,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _StatisticsDashboard extends StatelessWidget {
  const _StatisticsDashboard({
    super.key,
    required this.state,
    required this.customerCode,
  });

  final CustomerStatisticsSuccess state;
  final String customerCode;

  @override
  Widget build(BuildContext context) {
    final statistics = state.statistics;
    final trends = statistics.trends;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(AppSpacing.lg),
      children: [
        CustomerSummaryCardWidget(customer: statistics.customer),
        SizedBox(height: AppSpacing.lg),
        CustomerPeriodSelectorWidget(
          period: state.period,
          dateFrom: state.dateFrom,
          dateTo: state.dateTo,
          onPeriodSelected: (period) {
            context.read<CustomerBalancesCubit>().changeStatisticsPeriod(
              period,
            );
          },
          onCustomRangeSelected: (from, to) {
            context.read<CustomerBalancesCubit>().changeStatisticsDateRange(
              dateFrom: from,
              dateTo: to,
            );
          },
        ),
        SizedBox(height: AppSpacing.xl),
        CustomerKpiGridWidget(
          title: AppStrings.currentPeriod,
          items: [
            CustomerKpiItem(
              label: AppStrings.sales,
              value: statistics.current.sales,
              trend: trends.sales,
            ),
            CustomerKpiItem(
              label: AppStrings.profit,
              value: statistics.current.profit,
              trend: trends.profit,
            ),
            CustomerKpiItem(
              label: AppStrings.returns,
              value: statistics.current.returns,
              trend: trends.returns,
            ),
            CustomerKpiItem(
              label: AppStrings.qtySold,
              value: statistics.current.qtySold,
              trend: trends.qtySold,
            ),
            CustomerKpiItem(
              label: AppStrings.purchases,
              value: statistics.current.purchases,
            ),
            CustomerKpiItem(
              label: AppStrings.purchaseReturns,
              value: statistics.current.purchaseReturns,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.xl),
        CustomerKpiGridWidget(
          title: AppStrings.previousPeriod,
          items: [
            CustomerKpiItem(
              label: AppStrings.sales,
              value: statistics.previous.sales,
            ),
            CustomerKpiItem(
              label: AppStrings.profit,
              value: statistics.previous.profit,
            ),
            CustomerKpiItem(
              label: AppStrings.returns,
              value: statistics.previous.returns,
            ),
            CustomerKpiItem(
              label: AppStrings.qtySold,
              value: statistics.previous.qtySold,
            ),
            CustomerKpiItem(
              label: AppStrings.purchases,
              value: statistics.previous.purchases,
            ),
            CustomerKpiItem(
              label: AppStrings.purchaseReturns,
              value: statistics.previous.purchaseReturns,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.xl),
        _TrendsSection(trends: trends),
        SizedBox(height: AppSpacing.xl),
        CustomerAccountMovementEntryWidget(customerCode: customerCode),
        SizedBox(height: AppSpacing.md),
        CustomerItemMovementEntryWidget(customerCode: customerCode),
        SizedBox(height: AppSpacing.xl),
        // CustomerMonthlyChartWidget(monthly: statistics.monthly),
        // SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}

class _TrendsSection extends StatelessWidget {
  const _TrendsSection({required this.trends});

  final CustomerTrendsModel trends;

  @override
  Widget build(BuildContext context) {
    final items = [
      (AppStrings.sales, trends.sales),
      (AppStrings.profit, trends.profit),
      (AppStrings.returns, trends.returns),
      (AppStrings.qtySold, trends.qtySold),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.trends,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: items.map((item) {
            return Material(
              color: AppColors.white,
              elevation: 1,
              shadowColor: AppColors.black.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_trendIcon(item.$2), color: _trendColor(item.$2)),
                    SizedBox(width: AppSpacing.sm),
                    Text(
                      item.$1,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  IconData _trendIcon(String value) {
    switch (value) {
      case 'up':
        return Icons.arrow_upward_rounded;
      case 'down':
        return Icons.arrow_downward_rounded;
      default:
        return Icons.horizontal_rule_rounded;
    }
  }

  Color _trendColor(String value) {
    switch (value) {
      case 'up':
        return AppColors.success;
      case 'down':
        return AppColors.error;
      default:
        return AppColors.secondaryText;
    }
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    required this.message,
    this.isError = false,
    this.onRetry,
  });

  final String message;
  final bool isError;
  final VoidCallback? onRetry;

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
              style: AppTextStyles.subtitle.copyWith(
                color: isError ? AppColors.error : AppColors.secondaryText,
              ),
            ),
            if (onRetry != null) ...[
              SizedBox(height: AppSpacing.xl),
              CustomButtonWidget(title: AppStrings.retry, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}
