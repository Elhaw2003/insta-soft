import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';
import 'package:insta_soft_app/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/helpers/accounts_report_share_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';

class TaxReportScreen extends StatefulWidget {
  const TaxReportScreen({super.key});

  @override
  State<TaxReportScreen> createState() => _TaxReportScreenState();
}

class _TaxReportScreenState extends State<TaxReportScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AccountsCubit>().loadTaxReport();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit, AccountsState>(
      buildWhen: (previous, current) =>
          current is TaxReportLoading ||
          current is TaxReportSuccess ||
          current is TaxReportFailure ||
          current is AccountsInitial,
      builder: (context, state) {
        final success = state is TaxReportSuccess ? state : null;
        final canShare = success != null;

        return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.taxReportTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => AccountsReportShareHelper.shareTaxReport(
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
            child: BlocBuilder<AccountsCubit, AccountsState>(
              buildWhen: (previous, current) =>
                  current is TaxReportLoading ||
                  current is TaxReportSuccess,
              builder: (context, state) {
                final period = switch (state) {
                  TaxReportLoading s => s.period,
                  TaxReportSuccess s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  TaxReportLoading s => s.dateFrom,
                  TaxReportSuccess s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  TaxReportLoading s => s.dateTo,
                  TaxReportSuccess s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context.read<AccountsCubit>().changeTaxPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context.read<AccountsCubit>().changeTaxDateRange(
                      dateFrom: from,
                      dateTo: to,
                    );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<AccountsCubit, AccountsState>(
              buildWhen: (previous, current) =>
                  current is TaxReportLoading ||
                  current is TaxReportSuccess ||
                  current is TaxReportFailure ||
                  current is AccountsInitial,
              builder: (context, state) {
                if (state is TaxReportLoading || state is AccountsInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is TaxReportFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<AccountsCubit>().retryTaxReport(),
                  );
                }

                if (state is TaxReportSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<AccountsCubit>().retryTaxReport(),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _PeriodRangeLabel(period: state.report.period),
                          SizedBox(height: AppSpacing.lg),
                          _TaxSectionCard(
                            title: AppStrings.salesTaxSectionTitle,
                            section: state.report.sales,
                            taxLabel: AppStrings.salesTaxAmount,
                          ),
                          SizedBox(height: AppSpacing.md),
                          _TaxSectionCard(
                            title: AppStrings.purchasesTaxSectionTitle,
                            section: state.report.purchases,
                            taxLabel: AppStrings.purchasesTaxAmount,
                          ),
                          SizedBox(height: AppSpacing.md),
                          _TaxNetCard(net: state.report.net),
                        ],
                      ),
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

class _PeriodRangeLabel extends StatelessWidget {
  const _PeriodRangeLabel({required this.period});

  final TaxReportPeriodModel period;

  @override
  Widget build(BuildContext context) {
    return Text(
      '${_formatApiDate(period.from)} - ${_formatApiDate(period.to)}',
      textAlign: TextAlign.center,
      style: AppTextStyles.subtitle.copyWith(
        color: AppColors.secondaryText,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _TaxSectionCard extends StatelessWidget {
  const _TaxSectionCard({
    required this.title,
    required this.section,
    required this.taxLabel,
  });

  final String title;
  final TaxSectionModel section;
  final String taxLabel;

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
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.lg,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _TaxRow(
              label: AppStrings.taxableBase,
              value: section.taxableBase,
            ),
            SizedBox(height: AppSpacing.sm),
            _TaxRow(
              label: AppStrings.nonTaxableBase,
              value: section.nonTaxableBase,
            ),
            SizedBox(height: AppSpacing.sm),
            _TaxRow(label: taxLabel, value: section.tax),
            SizedBox(height: AppSpacing.md),
            Divider(color: AppColors.greyLight.withValues(alpha: 0.8)),
            SizedBox(height: AppSpacing.md),
            _TaxRow(
              label: AppStrings.taxableReturns,
              value: section.returnsTaxableBase,
            ),
            SizedBox(height: AppSpacing.sm),
            _TaxRow(
              label: AppStrings.returnsTax,
              value: section.returnsTax,
            ),
          ],
        ),
      ),
    );
  }
}

class _TaxNetCard extends StatelessWidget {
  const _TaxNetCard({required this.net});

  final TaxNetModel net;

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
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.taxSummarySectionTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.lg,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _TaxRow(
              label: AppStrings.salesTaxAmount,
              value: net.salesTax,
            ),
            SizedBox(height: AppSpacing.sm),
            _TaxRow(
              label: AppStrings.purchasesTaxAmount,
              value: net.purchaseTax,
            ),
            SizedBox(height: AppSpacing.md),
            Divider(color: AppColors.greyLight.withValues(alpha: 0.8)),
            SizedBox(height: AppSpacing.md),
            _TaxRow(
              label: AppStrings.taxPayable,
              value: net.taxPayable,
              emphasized: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _TaxRow extends StatelessWidget {
  const _TaxRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final num value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: emphasized ? FontWeight.w700 : FontWeight.w600,
              fontSize: emphasized ? AppFontSize.lg : null,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.md),
        Text(
          _formatMoney(value),
          style: AppTextStyles.subtitle.copyWith(
            color: emphasized ? AppColors.primary : AppColors.primaryDark,
            fontWeight: FontWeight.w700,
            fontSize: emphasized ? AppFontSize.lg : null,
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

String _formatApiDate(String date) {
  final parts = date.split('-');
  if (parts.length == 3) {
    return '${parts[2]}/${parts[1]}/${parts[0]}';
  }
  return date;
}

String _formatMoney(num value) {
  final fixed = value.toStringAsFixed(2);
  final parts = fixed.split('.');
  final integerPart = parts[0];
  final decimalPart = parts.length > 1 ? parts[1] : '00';
  final isNegative = integerPart.startsWith('-');
  final digits = isNegative ? integerPart.substring(1) : integerPart;
  final buffer = StringBuffer();
  if (isNegative) buffer.write('-');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return '${buffer.toString()}.$decimalPart';
}
