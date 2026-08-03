import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entry_model.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/helpers/accounts_report_share_helper.dart';

class JournalEntryDetailScreen extends StatelessWidget {
  const JournalEntryDetailScreen({super.key, required this.entry});

  final JournalEntryModel entry;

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
          AppStrings.journalEntryDetailsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: () =>
                AccountsReportShareHelper.shareJournalEntryDetailReport(
                  context: context,
                  entry: entry,
                ),
            icon: const Icon(Icons.share_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(
            AppStrings.dailyJournalTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(
              color: AppColors.primaryDark,
              fontSize: AppFontSize.xl,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          _MetaRow(
            label: AppStrings.journalEntryNumber,
            value: entry.entryCode,
          ),
          SizedBox(height: AppSpacing.sm),
          _MetaRow(
            label: AppStrings.date,
            value: entry.entryDatetime,
          ),
          SizedBox(height: AppSpacing.lg),
          _JournalTable(entry: entry),
          SizedBox(height: AppSpacing.lg),
          Text(
            '${AppStrings.statement}:',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            entry.entryType,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          _BalanceStatus(isBalanced: entry.isBalanced),
          SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryText,
            ),
          ),
        ),
      ],
    );
  }
}

class _JournalTable extends StatelessWidget {
  const _JournalTable({required this.entry});

  final JournalEntryModel entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Column(
        children: [
          const _TableHeader(),
          if (entry.lines.isEmpty)
            Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Text(
                AppStrings.noJournalEntries,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            )
          else
            ...entry.lines.map(_JournalLineRow.new),
          _TotalsRow(
            totalDebit: entry.totalDebit,
            totalCredit: entry.totalCredit,
          ),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  const _TableHeader();

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.subtitle.copyWith(
      color: AppColors.primaryDark,
      fontWeight: FontWeight.w700,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
        border: Border(bottom: BorderSide(color: AppColors.greyLight)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(AppStrings.statement, style: style),
          ),
          Expanded(
            child: Text(
              AppStrings.credit,
              textAlign: TextAlign.center,
              style: style.copyWith(color: AppColors.success),
            ),
          ),
          Expanded(
            child: Text(
              AppStrings.debit,
              textAlign: TextAlign.center,
              style: style.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _JournalLineRow extends StatelessWidget {
  const _JournalLineRow(this.line);

  final JournalEntryLineModel line;

  String get _statement {
    final prefix = line.isDebitLine
        ? AppStrings.fromAccountPrefix
        : AppStrings.toAccountPrefix;
    return '$prefix ${line.accountName}';
  }

  String get _debitText => line.debit > 0
      ? line.debit.toStringAsFixed(2)
      : AppStrings.emptyAmountPlaceholder;

  String get _creditText => line.credit > 0
      ? line.credit.toStringAsFixed(2)
      : AppStrings.emptyAmountPlaceholder;

  @override
  Widget build(BuildContext context) {
    final amountStyle = AppTextStyles.subtitle.copyWith(
      color: AppColors.primaryText,
      fontWeight: FontWeight.w600,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.greyLight)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _statement,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (line.accountCode.isNotEmpty) ...[
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    '${AppStrings.accountCode}: ${line.accountCode}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: Text(
              _creditText,
              textAlign: TextAlign.center,
              style: amountStyle.copyWith(
                color: line.credit > 0
                    ? AppColors.success
                    : AppColors.secondaryText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              _debitText,
              textAlign: TextAlign.center,
              style: amountStyle.copyWith(
                color: line.debit > 0
                    ? AppColors.error
                    : AppColors.secondaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({
    required this.totalDebit,
    required this.totalCredit,
  });

  final num totalDebit;
  final num totalCredit;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.subtitle.copyWith(
      color: AppColors.primaryDark,
      fontWeight: FontWeight.w700,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.04),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.lg),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(AppStrings.total, style: style),
          ),
          Expanded(
            child: Text(
              totalCredit.toStringAsFixed(2),
              textAlign: TextAlign.center,
              style: style.copyWith(color: AppColors.success),
            ),
          ),
          Expanded(
            child: Text(
              totalDebit.toStringAsFixed(2),
              textAlign: TextAlign.center,
              style: style.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _BalanceStatus extends StatelessWidget {
  const _BalanceStatus({required this.isBalanced});

  final bool isBalanced;

  @override
  Widget build(BuildContext context) {
    final color = isBalanced ? AppColors.success : AppColors.error;

    return Text(
      isBalanced
          ? AppStrings.journalEntryBalanced
          : AppStrings.journalEntryUnbalanced,
      textAlign: TextAlign.center,
      style: AppTextStyles.subtitle.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
