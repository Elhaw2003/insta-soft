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
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_contract_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statement_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installment_model.dart';
import 'package:insta_soft_app/features/installments/presentation/cubit/installments_cubit.dart';

class InstallmentsReportShareHelper {
  InstallmentsReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> shareDueInstallments({
    required BuildContext context,
    required DueInstallmentsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportDuePdf(context: context, state: state),
      message: () => _buildDueMessage(state),
    );
  }

  static Future<void> shareInstallmentStatements({
    required BuildContext context,
    required InstallmentStatementsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportStatementsPdf(context: context, state: state),
      message: () => _buildStatementsMessage(state),
    );
  }

  static Future<void> shareOverdueInstallments({
    required BuildContext context,
    required OverdueInstallmentsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportOverduePdf(context: context, state: state),
      message: () => _buildOverdueMessage(state),
    );
  }

  static Future<void> shareExpectedRevenue({
    required BuildContext context,
    required ExpectedRevenueSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportExpectedRevenuePdf(context: context, state: state),
      message: () => _buildExpectedRevenueMessage(state),
    );
  }

  static Future<void> shareActiveContracts({
    required BuildContext context,
    required ActiveContractsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportActiveContractsPdf(context: context, state: state),
      message: () => _buildActiveContractsMessage(state),
    );
  }

  static Future<void> shareInstallmentProfit({
    required BuildContext context,
    required InstallmentProfitSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportProfitPdf(context: context, state: state),
      message: () => _buildProfitMessage(state),
    );
  }

  static Future<void> shareGuarantors({
    required BuildContext context,
    required GuarantorsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportGuarantorsPdf(context: context, state: state),
      message: () => _buildGuarantorsMessage(state),
    );
  }

  static Future<void> shareGuarantorDetail({
    required BuildContext context,
    required GuarantorDetailSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportGuarantorDetailPdf(context: context, state: state),
      message: () => _buildGuarantorDetailMessage(state),
    );
  }

  static Future<void> _share({
    required BuildContext context,
    required Future<void> Function() onPdf,
    required String Function() message,
  }) async {
    final action = await showReportShareBottomSheet(
      context,
      whatsAppSubtitle: AppStrings.shareViaWhatsAppInstallmentsSubtitle,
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

  static Future<void> _exportDuePdf({
    required BuildContext context,
    required DueInstallmentsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.dueInstallmentsTitle,
        fileName: AppStrings.dueInstallmentsTitle,
        summaryLines: [
          if (state.totals != null) ...[
            '${AppStrings.installmentsCount}: ${state.totals!.installmentsCount}',
            '${AppStrings.installmentsAmountSum}: ${state.totals!.amountSum.toStringAsFixed(2)}',
            '${AppStrings.amountToCollect}: ${state.totals!.remainingSum.toStringAsFixed(2)}',
          ],
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.contractNumberPrefix,
          AppStrings.installmentNumberLabel,
          AppStrings.dueDateLabel,
          AppStrings.installmentAmount,
          AppStrings.remainingAmount,
          AppStrings.statement,
        ],
        rows: state.installments.map(_dueRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportStatementsPdf({
    required BuildContext context,
    required InstallmentStatementsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.installmentStatementsTitle,
        fileName: AppStrings.installmentStatementsTitle,
        summaryLines: [
          if (state.totals != null) ...[
            '${AppStrings.contractsCount}: ${state.totals!.contractsCount}',
            '${AppStrings.finalAmount}: ${state.totals!.finalAmountSum.toStringAsFixed(2)}',
            '${AppStrings.totalPaid}: ${state.totals!.paidTotalSum.toStringAsFixed(2)}',
            '${AppStrings.totalBalanceDue}: ${state.totals!.balanceDueSum.toStringAsFixed(2)}',
          ],
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.contractNumberPrefix,
          AppStrings.statement,
          AppStrings.finalAmount,
          AppStrings.downPayment,
          AppStrings.paidTotal,
          AppStrings.balanceDue,
        ],
        rows: state.statements.map(_statementRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportOverduePdf({
    required BuildContext context,
    required OverdueInstallmentsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.overdueInstallmentsTitle,
        fileName: AppStrings.overdueInstallmentsTitle,
        summaryLines: [
          if (state.totals != null) ...[
            '${AppStrings.overdueInstallmentsCount}: ${state.totals!.installmentsCount}',
            '${AppStrings.overdueTotalAmount}: ${state.totals!.totalAmount.toStringAsFixed(2)}',
            '${AppStrings.overdueTotalRemaining}: ${state.totals!.totalRemaining.toStringAsFixed(2)}',
          ],
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.contractNumberPrefix,
          AppStrings.installmentNumberLabel,
          AppStrings.dueDateLabel,
          AppStrings.installmentAmount,
          AppStrings.remainingAmount,
          AppStrings.daysOverdueUnit,
        ],
        rows: state.installments.map(_overdueRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportExpectedRevenuePdf({
    required BuildContext context,
    required ExpectedRevenueSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.expectedRevenueTitle,
        fileName: AppStrings.expectedRevenueTitle,
        summaryLines: [
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.period,
          AppStrings.installmentsCount,
          AppStrings.expectedRevenueAmount,
        ],
        rows: state.items.map(_expectedRevenueRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportActiveContractsPdf({
    required BuildContext context,
    required ActiveContractsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.activeContractsTitle,
        fileName: AppStrings.activeContractsTitle,
        summaryLines: [
          '${AppStrings.contractsCount}: ${state.contracts.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.invoiceNumber,
          AppStrings.guarantorName,
          AppStrings.finalAmount,
          AppStrings.downPayment,
          AppStrings.paidTotal,
          AppStrings.balanceDue,
          AppStrings.monthlyAmount,
          AppStrings.startDate,
          AppStrings.endDate,
        ],
        rows: state.contracts.map(_activeContractRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportProfitPdf({
    required BuildContext context,
    required InstallmentProfitSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.installmentProfitTitle,
        fileName: AppStrings.installmentProfitTitle,
        summaryLines: [
          if (state.totals != null)
            '${AppStrings.totalProfit}: ${state.totals!.profitSum.toStringAsFixed(2)}',
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.contractNumberPrefix,
          AppStrings.totalAmount,
          AppStrings.interestInfo,
          AppStrings.profit,
          AppStrings.finalAmount,
        ],
        rows: state.items.map(_profitRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportGuarantorsPdf({
    required BuildContext context,
    required GuarantorsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.guarantorsReportTitle,
        fileName: AppStrings.guarantorsReportTitle,
        summaryLines: [
          '${AppStrings.count}: ${state.guarantors.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.guarantorName,
          AppStrings.guarantorCodeLabel,
          AppStrings.contractsCount,
          AppStrings.finalAmount,
          AppStrings.paidTotal,
          AppStrings.balanceDue,
        ],
        rows: state.guarantors.map(_guarantorRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportGuarantorDetailPdf({
    required BuildContext context,
    required GuarantorDetailSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.guarantorDetailsTitle,
        fileName:
            '${AppStrings.guarantorDetailsTitle}_${state.guarantorCode}',
        summaryLines: [
          '${AppStrings.guarantorName}: ${state.guarantorName}',
          '${AppStrings.guarantorCodeLabel}: ${state.guarantorCode}',
          '${AppStrings.contractsCount}: ${state.contracts.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.customerName,
          AppStrings.contractNumberPrefix,
          AppStrings.finalAmount,
          AppStrings.paidTotal,
          AppStrings.balanceDue,
        ],
        rows: state.contracts.map(_guarantorContractRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _dueRow(DueInstallmentModel item) => [
        item.customerName,
        '${item.contractId}',
        '${item.installmentNumber}',
        item.dueDate,
        item.amount.toStringAsFixed(2),
        item.remaining.toStringAsFixed(2),
        item.statusLabel,
      ];

  static List<String> _statementRow(InstallmentStatementModel item) => [
        item.customerName,
        '${item.contractId}',
        item.statusLabel,
        item.finalAmount.toStringAsFixed(2),
        item.downPayment.toStringAsFixed(2),
        item.paidTotal.toStringAsFixed(2),
        item.balanceDue.toStringAsFixed(2),
      ];

  static List<String> _overdueRow(OverdueInstallmentModel item) => [
        item.customerName,
        '${item.contractId}',
        '${item.installmentNumber}',
        item.dueDate,
        item.amount.toStringAsFixed(2),
        item.remainingAmount.toStringAsFixed(2),
        '${item.daysOverdue}',
      ];

  static List<String> _expectedRevenueRow(ExpectedRevenueModel item) => [
        '${CustomerPeriodHelper.monthLabel(item.month)} ${item.year}',
        '${item.installmentsCount}',
        item.expected.toStringAsFixed(2),
      ];

  static List<String> _activeContractRow(ActiveContractModel item) => [
        item.customerName,
        item.invoiceNumber,
        item.guarantorName,
        item.finalAmount.toStringAsFixed(2),
        item.downPayment.toStringAsFixed(2),
        item.paidTotal.toStringAsFixed(2),
        item.balanceDue.toStringAsFixed(2),
        item.monthlyAmount.toStringAsFixed(2),
        item.startDate,
        item.endDate,
      ];

  static List<String> _profitRow(InstallmentProfitModel item) => [
        item.customerName,
        '${item.id}',
        item.totalAmount.toStringAsFixed(2),
        '${item.interestTypeLabel} (${item.interestValue.toStringAsFixed(2)})',
        item.profit.toStringAsFixed(2),
        item.finalAmount.toStringAsFixed(2),
      ];

  static List<String> _guarantorRow(GuarantorModel item) => [
        item.guarantorName,
        item.guarantorCode,
        '${item.contractsCount}',
        item.finalSum.toStringAsFixed(2),
        item.paidSum.toStringAsFixed(2),
        item.balanceDueSum.toStringAsFixed(2),
      ];

  static List<String> _guarantorContractRow(GuarantorContractModel item) => [
        item.customerName,
        '${item.contractId}',
        item.finalAmount.toStringAsFixed(2),
        item.paidTotal.toStringAsFixed(2),
        item.balanceDue.toStringAsFixed(2),
      ];

  static String _buildDueMessage(DueInstallmentsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.dueInstallmentsTitle)
      ..writeln()
      ..writeln(_divider);

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.installmentsCount}: ${state.totals!.installmentsCount}',
        )
        ..writeln(
          '${AppStrings.installmentsAmountSum}: ${state.totals!.amountSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.amountToCollect}: ${state.totals!.remainingSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.installments,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${AppStrings.contractNumberPrefix}${item.contractId} — ${item.remaining.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildStatementsMessage(InstallmentStatementsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.installmentStatementsTitle)
      ..writeln()
      ..writeln(_divider);

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.contractsCount}: ${state.totals!.contractsCount}',
        )
        ..writeln(
          '${AppStrings.totalPaid}: ${state.totals!.paidTotalSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.totalBalanceDue}: ${state.totals!.balanceDueSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.statements,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${item.balanceDue.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildOverdueMessage(OverdueInstallmentsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.overdueInstallmentsTitle)
      ..writeln()
      ..writeln(_divider);

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.overdueInstallmentsCount}: ${state.totals!.installmentsCount}',
        )
        ..writeln(
          '${AppStrings.overdueTotalRemaining}: ${state.totals!.totalRemaining.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.installments,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${item.remainingAmount.toStringAsFixed(2)} ${AppStrings.currencyEgp} (${item.daysOverdue} ${AppStrings.daysOverdueUnit})',
    );
    return buffer.toString();
  }

  static String _buildExpectedRevenueMessage(ExpectedRevenueSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.expectedRevenueTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.count}: ${state.items.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${CustomerPeriodHelper.monthLabel(item.month)} ${item.year} — ${item.expected.toStringAsFixed(2)} ${AppStrings.currencyEgp} (${item.installmentsCount})',
    );
    return buffer.toString();
  }

  static String _buildActiveContractsMessage(ActiveContractsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.activeContractsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.contractsCount}: ${state.contracts.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.contracts,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${AppStrings.balanceDue}: ${item.balanceDue.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildProfitMessage(InstallmentProfitSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.installmentProfitTitle)
      ..writeln()
      ..writeln(_divider);

    if (state.totals != null) {
      buffer.writeln(
        '${AppStrings.totalProfit}: ${state.totals!.profitSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${AppStrings.profit}: ${item.profit.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildGuarantorsMessage(GuarantorsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.guarantorsReportTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.count}: ${state.guarantors.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.guarantors,
      lineBuilder: (item) =>
          '• ${item.guarantorName} — ${item.contractsCount} ${AppStrings.contractsUnit} — ${item.balanceDueSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildGuarantorDetailMessage(GuarantorDetailSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.guarantorDetailsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.guarantorName}: ${state.guarantorName}')
      ..writeln('${AppStrings.guarantorCodeLabel}: ${state.guarantorCode}')
      ..writeln('${AppStrings.contractsCount}: ${state.contracts.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.contracts,
      lineBuilder: (item) =>
          '• ${item.customerName} — ${item.balanceDue.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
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
      builder: (context) => const _InstallmentsWhatsAppPhoneSheet(),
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

class _InstallmentsWhatsAppPhoneSheet extends StatefulWidget {
  const _InstallmentsWhatsAppPhoneSheet();

  @override
  State<_InstallmentsWhatsAppPhoneSheet> createState() =>
      _InstallmentsWhatsAppPhoneSheetState();
}

class _InstallmentsWhatsAppPhoneSheetState
    extends State<_InstallmentsWhatsAppPhoneSheet> {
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
                InstallmentsReportShareHelper.showPhoneInvalidDialog(context);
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
