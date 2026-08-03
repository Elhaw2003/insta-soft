import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_detail_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';
import 'package:insta_soft_app/features/sales/presentation/view/helpers/sales_report_share_helper.dart';

class SalesSessionDetailScreen extends StatefulWidget {
  const SalesSessionDetailScreen({super.key, required this.sessionNum});

  final String sessionNum;

  @override
  State<SalesSessionDetailScreen> createState() =>
      _SalesSessionDetailScreenState();
}

class _SalesSessionDetailScreenState extends State<SalesSessionDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SalesCubit>().loadSalesSessionDetail(widget.sessionNum);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesCubit, SalesState>(
      buildWhen: (previous, current) =>
          current is SalesSessionDetailLoading ||
          current is SalesSessionDetailSuccess ||
          current is SalesSessionDetailFailure ||
          current is SalesInitial,
      builder: (context, state) {
        final success = state is SalesSessionDetailSuccess ? state : null;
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
              AppStrings.salesSessionDetailTitle,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xl,
              ),
            ),
            actions: [
              IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () =>
                        SalesReportShareHelper.shareSalesSessionDetailReport(
                          context: context,
                          state: success,
                        )
                    : null,
                icon: const Icon(Icons.share_outlined),
              ),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, SalesState state) {
    if (state is SalesSessionDetailLoading || state is SalesInitial) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state is SalesSessionDetailFailure) {
      return _ErrorView(
        message: state.message,
        onRetry: () => context
            .read<SalesCubit>()
            .retrySalesSessionDetail(widget.sessionNum),
      );
    }

    if (state is SalesSessionDetailSuccess) {
      final detail = state.detail;
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => context
            .read<SalesCubit>()
            .retrySalesSessionDetail(widget.sessionNum),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(AppSpacing.lg),
          children: [
            _SessionHeader(session: detail.session),
            SizedBox(height: AppSpacing.lg),
            _TotalsCard(totals: detail.totals),
            if (detail.treasuries.isNotEmpty) ...[
              SizedBox(height: AppSpacing.lg),
              _SectionTitle(AppStrings.treasuries),
              SizedBox(height: AppSpacing.sm),
              ...detail.treasuries.map(
                (treasury) => Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _CardRow(
                    title: treasury.name,
                    trailing: treasury.income.toStringAsFixed(2),
                    subtitle: AppStrings.treasuryIncome,
                  ),
                ),
              ),
            ],
            if (detail.invoices.isNotEmpty) ...[
              SizedBox(height: AppSpacing.lg),
              _SectionTitle(AppStrings.sessionInvoices),
              SizedBox(height: AppSpacing.sm),
              ...detail.invoices.map(
                (invoice) => Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _CardRow(
                    title:
                        '${AppStrings.invoiceNumber}: ${invoice.invoiceNumber}',
                    subtitle: invoice.note.isEmpty
                        ? '${AppStrings.count}: ${invoice.count}'
                        : '${invoice.note}  •  ${AppStrings.count}: ${invoice.count}',
                    trailing: invoice.total.toStringAsFixed(2),
                  ),
                ),
              ),
            ],
            if (detail.items.isNotEmpty) ...[
              SizedBox(height: AppSpacing.lg),
              _SectionTitle(AppStrings.sessionItems),
              SizedBox(height: AppSpacing.sm),
              ...detail.items.map(
                (item) => Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _CardRow(
                    title: item.name,
                    subtitle:
                        '${AppStrings.qty}: ${item.qty.toStringAsFixed(2)}',
                    trailing: item.total.toStringAsFixed(2),
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _SessionHeader extends StatelessWidget {
  const _SessionHeader({required this.session});

  final SalesSessionModel session;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            session.name,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
              fontSize: AppFontSize.lg,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          _InfoRow(
            label: AppStrings.sessionNumber,
            value: session.sessionNum,
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(label: AppStrings.date, value: session.date),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.timeIn,
            value: session.timeIn,
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.timeOut,
            value: session.timeOut,
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.sessionUser,
            value: session.user,
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.openingBalanceAmount,
            value: session.openingBalance.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.total,
            value: session.total.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.xs),
          _InfoRow(
            label: AppStrings.sessionPay,
            value: session.pay.toStringAsFixed(2),
          ),
        ],
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.totals});

  final SalesSessionDetailTotalsModel totals;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.greyLight.withValues(alpha: 0.7)),
      ),
      child: Column(
        children: [
          _InfoRow(
            label: AppStrings.invoicesCount,
            value: '${totals.invoicesCount}',
          ),
          SizedBox(height: AppSpacing.sm),
          _InfoRow(
            label: AppStrings.sessionSales,
            value: totals.sales.toStringAsFixed(2),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.subtitle.copyWith(
        color: AppColors.primaryDark,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _CardRow extends StatelessWidget {
  const _CardRow({
    required this.title,
    required this.trailing,
    this.subtitle,
  });

  final String title;
  final String trailing;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle!,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Text(
              trailing,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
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
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
              fontWeight: emphasized ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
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
