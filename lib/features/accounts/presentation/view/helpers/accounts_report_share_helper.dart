import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_text_field_widget.dart';
import 'package:insta_soft_app/core/shared_widgets/report_share_bottom_sheet.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/core/utilities/report_pdf_exporter.dart';
import 'package:insta_soft_app/core/utilities/whatsapp_launcher.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entry_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';
import 'package:insta_soft_app/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';

class AccountsReportShareHelper {
  AccountsReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> shareTrialBalanceReport({
    required BuildContext context,
    required AccountTrialBalanceSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportTrialBalancePdf(context: context, state: state),
      message: () => _buildTrialBalanceMessage(state),
    );
  }

  static Future<void> shareJournalEntriesReport({
    required BuildContext context,
    required JournalEntriesSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportJournalEntriesPdf(context: context, state: state),
      message: () => _buildJournalEntriesMessage(state),
    );
  }

  static Future<void> shareJournalEntryDetailReport({
    required BuildContext context,
    required JournalEntryModel entry,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportJournalEntryDetailPdf(context: context, entry: entry),
      message: () => _buildJournalEntryDetailMessage(entry),
    );
  }

  static Future<void> shareTaxReport({
    required BuildContext context,
    required TaxReportSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportTaxPdf(context: context, state: state),
      message: () => _buildTaxMessage(state),
    );
  }

  static Future<void> _share({
    required BuildContext context,
    required Future<void> Function() onPdf,
    required String Function() message,
  }) async {
    final action = await showReportShareBottomSheet(
      context,
      whatsAppSubtitle: AppStrings.shareViaWhatsAppAccountsSubtitle,
    );
    if (action == null || !context.mounted) return;

    if (action == ReportShareAction.savePdf) {
      await onPdf();
      return;
    }

    if (action != ReportShareAction.whatsApp) return;

    final phone = await _pickPhone(context);
    if (phone == null || !context.mounted) return;

    await _launchWhatsApp(
      context: context,
      message: message(),
      phone: phone,
    );
  }

  static Future<void> _exportTrialBalancePdf({
    required BuildContext context,
    required AccountTrialBalanceSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.accountTrialBalanceTitle,
        fileName: AppStrings.accountTrialBalanceTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          if (state.totals != null) ...[
            '${AppStrings.debit}: ${state.totals!.debit.toStringAsFixed(2)}',
            '${AppStrings.credit}: ${state.totals!.credit.toStringAsFixed(2)}',
            '${AppStrings.difference}: ${state.totals!.difference.toStringAsFixed(2)}',
          ],
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.accountCode,
          AppStrings.accountName,
          '${AppStrings.openingBalance} ${AppStrings.debit}',
          '${AppStrings.openingBalance} ${AppStrings.credit}',
          '${AppStrings.period} ${AppStrings.debit}',
          '${AppStrings.period} ${AppStrings.credit}',
          '${AppStrings.total} ${AppStrings.debit}',
          '${AppStrings.total} ${AppStrings.credit}',
        ],
        rows: state.items.map(_trialBalanceRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportJournalEntriesPdf({
    required BuildContext context,
    required JournalEntriesSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.accountJournalEntriesTitle,
        fileName: AppStrings.accountJournalEntriesTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          '${AppStrings.count}: ${state.entries.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.journalEntryNumber,
          AppStrings.date,
          AppStrings.statement,
          AppStrings.debit,
          AppStrings.credit,
          AppStrings.journalEntryLinesCount,
        ],
        rows: state.entries.map(_journalEntryRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportJournalEntryDetailPdf({
    required BuildContext context,
    required JournalEntryModel entry,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.journalEntryDetailsTitle,
        fileName:
            '${AppStrings.journalEntryDetailsTitle}_${entry.entryCode}',
        summaryLines: [
          '${AppStrings.journalEntryNumber}: ${entry.entryCode}',
          '${AppStrings.date}: ${entry.entryDatetime}',
          '${AppStrings.statement}: ${entry.entryType}',
          '${AppStrings.debit}: ${entry.totalDebit.toStringAsFixed(2)}',
          '${AppStrings.credit}: ${entry.totalCredit.toStringAsFixed(2)}',
          entry.isBalanced
              ? AppStrings.journalEntryBalanced
              : AppStrings.journalEntryUnbalanced,
          AppStrings.appName,
        ],
        headers: [
          AppStrings.accountCode,
          AppStrings.accountName,
          AppStrings.debit,
          AppStrings.credit,
        ],
        rows: entry.lines.map(_journalLineRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportTaxPdf({
    required BuildContext context,
    required TaxReportSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTextReport(
        title: AppStrings.taxReportTitle,
        fileName: AppStrings.taxReportTitle,
        body: _buildTaxMessage(state),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _trialBalanceRow(AccountTrialBalanceModel item) => [
        item.code,
        item.name,
        item.opening.debit.toStringAsFixed(2),
        item.opening.credit.toStringAsFixed(2),
        item.period.debit.toStringAsFixed(2),
        item.period.credit.toStringAsFixed(2),
        item.total.debit.toStringAsFixed(2),
        item.total.credit.toStringAsFixed(2),
      ];

  static List<String> _journalEntryRow(JournalEntryModel entry) => [
        entry.entryCode,
        entry.entryDatetime,
        entry.entryType,
        entry.totalDebit.toStringAsFixed(2),
        entry.totalCredit.toStringAsFixed(2),
        '${entry.lines.length}',
      ];

  static List<String> _journalLineRow(JournalEntryLineModel line) => [
        line.accountCode,
        line.accountName,
        line.debit > 0
            ? line.debit.toStringAsFixed(2)
            : AppStrings.emptyAmountPlaceholder,
        line.credit > 0
            ? line.credit.toStringAsFixed(2)
            : AppStrings.emptyAmountPlaceholder,
      ];

  static String _buildTrialBalanceMessage(AccountTrialBalanceSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.accountTrialBalanceTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.items.length}');

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.debit}: ${state.totals!.debit.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.credit}: ${state.totals!.credit.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.difference}: ${state.totals!.difference.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.code} ${item.name} — م: ${item.total.debit.toStringAsFixed(2)} / د: ${item.total.credit.toStringAsFixed(2)}',
    );
    return buffer.toString();
  }

  static String _buildJournalEntriesMessage(JournalEntriesSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.accountJournalEntriesTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.entries.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.entries,
      lineBuilder: (entry) =>
          '• #${entry.entryCode} — ${entry.entryDatetime} — ${entry.totalDebit.toStringAsFixed(2)} / ${entry.totalCredit.toStringAsFixed(2)}',
    );
    return buffer.toString();
  }

  static String _buildJournalEntryDetailMessage(JournalEntryModel entry) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.journalEntryDetailsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.journalEntryNumber}: ${entry.entryCode}')
      ..writeln('${AppStrings.date}: ${entry.entryDatetime}')
      ..writeln('${AppStrings.statement}: ${entry.entryType}')
      ..writeln(
        '${AppStrings.debit}: ${entry.totalDebit.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        '${AppStrings.credit}: ${entry.totalCredit.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        entry.isBalanced
            ? AppStrings.journalEntryBalanced
            : AppStrings.journalEntryUnbalanced,
      )
      ..writeln()
      ..writeln(AppStrings.journalEntryParties);

    final limit = entry.lines.length > _messageItemLimit
        ? _messageItemLimit
        : entry.lines.length;
    for (var i = 0; i < limit; i++) {
      final line = entry.lines[i];
      final prefix = line.isDebitLine
          ? AppStrings.fromAccountPrefix
          : AppStrings.toAccountPrefix;
      final amount = line.isDebitLine
          ? line.debit.toStringAsFixed(2)
          : line.credit.toStringAsFixed(2);
      buffer.writeln('• $prefix ${line.accountName} — $amount');
    }
    if (entry.lines.length > limit) {
      buffer.writeln('… +${entry.lines.length - limit}');
    }

    buffer
      ..writeln()
      ..writeln('📅 ${AppStrings.reportDateLabel}')
      ..writeln(_todayFormatted())
      ..writeln(_divider)
      ..writeln()
      ..writeln(AppStrings.whatsAppThanks)
      ..writeln()
      ..writeln(AppStrings.whatsAppFooterBrand);

    return buffer.toString();
  }

  static String _buildTaxMessage(TaxReportSuccess state) {
    final report = state.report;
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.taxReportTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${report.period.from} → ${report.period.to}',
      )
      ..writeln()
      ..writeln(AppStrings.salesTaxSectionTitle)
      ..writeln(_sectionLines(report.sales, AppStrings.salesTaxAmount))
      ..writeln()
      ..writeln(AppStrings.purchasesTaxSectionTitle)
      ..writeln(_sectionLines(report.purchases, AppStrings.purchasesTaxAmount))
      ..writeln()
      ..writeln(AppStrings.taxSummarySectionTitle)
      ..writeln(
        '${AppStrings.salesTaxAmount}: ${report.net.salesTax.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        '${AppStrings.purchasesTaxAmount}: ${report.net.purchaseTax.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        '${AppStrings.taxPayable}: ${report.net.taxPayable.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln()
      ..writeln('📅 ${AppStrings.reportDateLabel}')
      ..writeln(_todayFormatted())
      ..writeln(_divider)
      ..writeln()
      ..writeln(AppStrings.whatsAppThanks)
      ..writeln()
      ..writeln(AppStrings.whatsAppFooterBrand);

    return buffer.toString();
  }

  static String _sectionLines(TaxSectionModel section, String taxLabel) {
    return '''
${AppStrings.taxableBase}: ${section.taxableBase.toStringAsFixed(2)} ${AppStrings.currencyEgp}
${AppStrings.nonTaxableBase}: ${section.nonTaxableBase.toStringAsFixed(2)} ${AppStrings.currencyEgp}
$taxLabel: ${section.tax.toStringAsFixed(2)} ${AppStrings.currencyEgp}
${AppStrings.taxableReturns}: ${section.returnsTaxableBase.toStringAsFixed(2)} ${AppStrings.currencyEgp}
${AppStrings.returnsTax}: ${section.returnsTax.toStringAsFixed(2)} ${AppStrings.currencyEgp}''';
  }

  static void _appendReportDateAndItems<T>({
    required StringBuffer buffer,
    required List<T> items,
    required String Function(T item) lineBuilder,
  }) {
    buffer
      ..writeln()
      ..writeln('📅 ${AppStrings.reportDateLabel}')
      ..writeln(_todayFormatted())
      ..writeln(_divider);

    final limit =
        items.length > _messageItemLimit ? _messageItemLimit : items.length;
    for (var i = 0; i < limit; i++) {
      buffer.writeln(lineBuilder(items[i]));
    }
    if (items.length > limit) {
      buffer.writeln('… +${items.length - limit}');
    }

    buffer
      ..writeln()
      ..writeln(_divider)
      ..writeln()
      ..writeln(AppStrings.whatsAppThanks)
      ..writeln()
      ..writeln(AppStrings.whatsAppFooterBrand);
  }

  static String _periodLabel(int? period, String? dateFrom, String? dateTo) {
    if (dateFrom != null && dateTo != null) {
      return '$dateFrom → $dateTo';
    }
    if (period != null) {
      return CustomerPeriodHelper.labelFor(period);
    }
    return CustomerPeriodHelper.labelFor(CustomerPeriodHelper.defaultPeriod);
  }

  static String _todayFormatted() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    return '$day/$month/${now.year}';
  }

  static Future<String?> _pickPhone(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xxl),
        ),
      ),
      builder: (context) => const _AccountsWhatsAppPhoneSheet(),
    );
  }

  static Future<void> _launchWhatsApp({
    required BuildContext context,
    required String message,
    required String phone,
  }) async {
    final launched = await WhatsAppLauncher.open(
      message: message,
      phone: phone,
    );
    if (!context.mounted) return;
    if (!launched) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.cannotOpenWhatsApp)),
      );
    }
  }

  static void _showPdfError(BuildContext context) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.pdfExportFailed)),
    );
  }

  static Future<void> showPhoneInvalidDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        title: Text(
          AppStrings.phoneInvalid,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.lg,
          ),
        ),
        content: Text(
          AppStrings.phoneHintExample,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              AppStrings.confirm,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountsWhatsAppPhoneSheet extends StatefulWidget {
  const _AccountsWhatsAppPhoneSheet();

  @override
  State<_AccountsWhatsAppPhoneSheet> createState() =>
      _AccountsWhatsAppPhoneSheetState();
}

class _AccountsWhatsAppPhoneSheetState
    extends State<_AccountsWhatsAppPhoneSheet> {
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl + bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: AppSpacing.xxxl,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.greyLight,
                borderRadius: BorderRadius.circular(AppRadius.circle),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            AppStrings.chooseWhatsAppNumber,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(
              color: AppColors.primaryDark,
              fontSize: AppFontSize.xl,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            AppStrings.enterPhoneNumber,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          CustomTextFieldWidget(
            controller: _phoneController,
            hintText: AppStrings.phoneHintExample,
            keyboardType: TextInputType.phone,
          ),
          SizedBox(height: AppSpacing.lg),
          CustomButtonWidget(
            title: AppStrings.sendViaWhatsApp,
            onPressed: () {
              final phone = _phoneController.text.trim();
              if (WhatsAppLauncher.normalizePhone(phone) == null) {
                AccountsReportShareHelper.showPhoneInvalidDialog(context);
                return;
              }
              Navigator.of(context).pop(phone);
            },
          ),
        ],
      ),
    );
  }
}
