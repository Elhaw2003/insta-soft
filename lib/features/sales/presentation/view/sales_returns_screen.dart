import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/helpers/report_group_by_helper.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/shared_widgets/report_group_by_dropdown_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_bucket_model.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';
import 'package:insta_soft_app/features/sales/presentation/view/helpers/sales_report_share_helper.dart';

class SalesReturnsScreen extends StatefulWidget {
  const SalesReturnsScreen({super.key});

  @override
  State<SalesReturnsScreen> createState() => _SalesReturnsScreenState();
}

class _SalesReturnsScreenState extends State<SalesReturnsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SalesCubit>().loadSalesReturns();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesCubit, SalesState>(
      buildWhen: (previous, current) =>
          current is SalesReturnsLoading ||
          current is SalesReturnsSuccess ||
          current is SalesReturnsEmpty ||
          current is SalesReturnsFailure ||
          current is SalesInitial,
      builder: (context, state) {
        final success = state is SalesReturnsSuccess ? state : null;
        final canShare = success != null && success.buckets.isNotEmpty;

        return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.salesReturnsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => SalesReportShareHelper.shareSalesReturnsReport(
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
            child: BlocBuilder<SalesCubit, SalesState>(
              buildWhen: (previous, current) =>
                  current is SalesReturnsLoading ||
                  current is SalesReturnsSuccess ||
                  current is SalesReturnsEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  SalesReturnsLoading s => s.period,
                  SalesReturnsSuccess s => s.period,
                  SalesReturnsEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  SalesReturnsLoading s => s.dateFrom,
                  SalesReturnsSuccess s => s.dateFrom,
                  SalesReturnsEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  SalesReturnsLoading s => s.dateTo,
                  SalesReturnsSuccess s => s.dateTo,
                  SalesReturnsEmpty s => s.dateTo,
                  _ => null,
                };
                final groupBy = switch (state) {
                  SalesReturnsLoading s => s.groupBy,
                  SalesReturnsSuccess s => s.groupBy,
                  SalesReturnsEmpty s => s.groupBy,
                  _ => ReportGroupByHelper.defaultGroupBy,
                };

                return Column(
                  children: [
                    CustomerPeriodSelectorWidget(
                      period: period,
                      dateFrom: dateFrom,
                      dateTo: dateTo,
                      onPeriodSelected: (value) {
                        context.read<SalesCubit>().changeReturnsPeriod(value);
                      },
                      onCustomRangeSelected: (from, to) {
                        context.read<SalesCubit>().changeReturnsDateRange(
                          dateFrom: from,
                          dateTo: to,
                        );
                      },
                    ),
                    SizedBox(height: AppSpacing.md),
                    ReportGroupByDropdownWidget(
                      value: groupBy,
                      onChanged: (value) {
                        if (value == null) return;
                        context.read<SalesCubit>().changeReturnsGroupBy(value);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SalesCubit, SalesState>(
              buildWhen: (previous, current) =>
                  current is SalesReturnsLoading ||
                  current is SalesReturnsSuccess ||
                  current is SalesReturnsEmpty ||
                  current is SalesReturnsFailure,
              builder: (context, state) {
                if (state is SalesReturnsLoading || state is SalesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is SalesReturnsFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<SalesCubit>().retrySalesReturns(),
                  );
                }

                if (state is SalesReturnsEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<SalesCubit>().retrySalesReturns(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noSalesReturns,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is SalesReturnsSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<SalesCubit>().retrySalesReturns(),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      itemCount: state.buckets.length,
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        return _ReturnsBucketTile(
                          bucket: state.buckets[index],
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

class _ReturnsBucketTile extends StatelessWidget {
  const _ReturnsBucketTile({required this.bucket});

  final SalesNetBucketModel bucket;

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
            bucket.label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${AppStrings.invoicesCount}: ${bucket.invoicesCount}  •  ${bucket.total.toStringAsFixed(2)}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(
              label: AppStrings.total,
              value: bucket.total.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.discount,
              value: bucket.discount.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.tax,
              value: bucket.tax.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.invoicePaid,
              value: bucket.paid.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.invoiceResidual,
              value: bucket.residual.toStringAsFixed(2),
            ),
            if (bucket.returnsTotal != null) ...[
              SizedBox(height: AppSpacing.sm),
              _InfoRow(
                label: AppStrings.returnsTotal,
                value: bucket.returnsTotal!.toStringAsFixed(2),
              ),
            ],
            if (bucket.netTotal != null) ...[
              SizedBox(height: AppSpacing.sm),
              _InfoRow(
                label: AppStrings.netSales,
                value: bucket.netTotal!.toStringAsFixed(2),
                valueColor: AppColors.primaryDark,
              ),
            ],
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
