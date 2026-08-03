import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/helpers/report_group_by_helper.dart';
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
import 'package:insta_soft_app/features/sales/data/models/sales_invoice_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_item_movement_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_bucket_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_detail_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';

class SalesReportShareHelper {
  SalesReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> shareSalesInvoicesReport({
    required BuildContext context,
    required SalesInvoicesSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInvoicesPdf(context: context, state: state),
      message: () => _buildInvoicesMessage(state),
    );
  }

  static Future<void> shareSalesNetReport({
    required BuildContext context,
    required SalesNetSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportNetPdf(context: context, state: state),
      message: () => _buildNetMessage(state),
    );
  }

  static Future<void> shareSalesReturnsReport({
    required BuildContext context,
    required SalesReturnsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportReturnsPdf(context: context, state: state),
      message: () => _buildReturnsMessage(state),
    );
  }

  static Future<void> shareSalesItemsMovementReport({
    required BuildContext context,
    required SalesItemsMovementSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportItemsMovementPdf(context: context, state: state),
      message: () => _buildItemsMovementMessage(state),
    );
  }

  static Future<void> shareSalesSessionsReport({
    required BuildContext context,
    required SalesSessionsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportSessionsPdf(context: context, state: state),
      message: () => _buildSessionsMessage(state),
    );
  }

  static Future<void> shareSalesSessionDetailReport({
    required BuildContext context,
    required SalesSessionDetailSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportSessionDetailPdf(context: context, state: state),
      message: () => _buildSessionDetailMessage(state.detail),
    );
  }

  static Future<void> _share({
    required BuildContext context,
    required Future<void> Function() onPdf,
    required String Function() message,
  }) async {
    final action = await showReportShareBottomSheet(
      context,
      whatsAppSubtitle: AppStrings.shareViaWhatsAppSalesSubtitle,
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

  static Future<void> _exportInvoicesPdf({
    required BuildContext context,
    required SalesInvoicesSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.salesInvoicesTitle,
        fileName: AppStrings.salesInvoicesTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          if (state.totals != null)
            '${AppStrings.total}: ${state.totals!.total.toStringAsFixed(2)}',
          '${AppStrings.invoicesCount}: ${state.invoices.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.invoiceNumber,
          AppStrings.accountName,
          AppStrings.date,
          AppStrings.beforeTotal,
          AppStrings.discount,
          AppStrings.tax,
          AppStrings.total,
        ],
        rows: state.invoices.map(_invoiceRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportNetPdf({
    required BuildContext context,
    required SalesNetSuccess state,
  }) async {
    try {
      final headers = <String>[
        AppStrings.period,
        AppStrings.invoicesCount,
        AppStrings.total,
        AppStrings.discount,
        AppStrings.tax,
        AppStrings.invoicePaid,
        AppStrings.invoiceResidual,
      ];
      if (state.includeReturns) {
        headers.addAll([AppStrings.returnsTotal, AppStrings.netSales]);
      }

      await ReportPdfExporter.shareTableReport(
        title: AppStrings.salesNetTitle,
        fileName: AppStrings.salesNetTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(state.groupBy)}',
          '${AppStrings.includeReturns}: ${state.includeReturns ? AppStrings.confirm : AppStrings.cancel}',
          AppStrings.appName,
        ],
        headers: headers,
        rows: state.buckets
            .map((b) => _netBucketRow(b, includeReturns: state.includeReturns))
            .toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportReturnsPdf({
    required BuildContext context,
    required SalesReturnsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.salesReturnsTitle,
        fileName: AppStrings.salesReturnsTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(state.groupBy)}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.period,
          AppStrings.invoicesCount,
          AppStrings.total,
          AppStrings.discount,
          AppStrings.tax,
          AppStrings.invoicePaid,
          AppStrings.invoiceResidual,
        ],
        rows: state.buckets
            .map((b) => _netBucketRow(b, includeReturns: false))
            .toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportItemsMovementPdf({
    required BuildContext context,
    required SalesItemsMovementSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.salesItemMovementTitle,
        fileName: AppStrings.salesItemMovementTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          if (state.totals != null) ...[
            '${AppStrings.qtySum}: ${state.totals!.qtySum.toStringAsFixed(2)}',
            '${AppStrings.totalSum}: ${state.totals!.totalSum.toStringAsFixed(2)}',
          ],
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemName,
          AppStrings.invoiceNumber,
          AppStrings.date,
          AppStrings.unit,
          AppStrings.qty,
          AppStrings.price,
          AppStrings.total,
        ],
        rows: state.items.map(_itemRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportSessionsPdf({
    required BuildContext context,
    required SalesSessionsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.salesShiftsTitle,
        fileName: AppStrings.salesShiftsTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          '${AppStrings.count}: ${state.sessions.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.sessionNumber,
          AppStrings.sessionName,
          AppStrings.date,
          AppStrings.sessionUser,
          AppStrings.total,
          AppStrings.sessionPay,
        ],
        rows: state.sessions.map(_sessionRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportSessionDetailPdf({
    required BuildContext context,
    required SalesSessionDetailSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTextReport(
        title: AppStrings.salesSessionDetailTitle,
        fileName:
            '${AppStrings.salesSessionDetailTitle}_${state.detail.session.sessionNum}',
        body: _buildSessionDetailMessage(state.detail),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _invoiceRow(SalesInvoiceModel invoice) => [
        invoice.invoiceNumber,
        invoice.accountName,
        invoice.date,
        invoice.beforeTotal.toStringAsFixed(2),
        invoice.discount.toStringAsFixed(2),
        invoice.tax.toStringAsFixed(2),
        invoice.total.toStringAsFixed(2),
      ];

  static List<String> _netBucketRow(
    SalesNetBucketModel bucket, {
    required bool includeReturns,
  }) {
    final row = <String>[
      bucket.label,
      '${bucket.invoicesCount}',
      bucket.total.toStringAsFixed(2),
      bucket.discount.toStringAsFixed(2),
      bucket.tax.toStringAsFixed(2),
      bucket.paid.toStringAsFixed(2),
      bucket.residual.toStringAsFixed(2),
    ];
    if (includeReturns) {
      row
        ..add(bucket.returnsTotal?.toStringAsFixed(2) ?? '-')
        ..add(bucket.netTotal?.toStringAsFixed(2) ?? '-');
    }
    return row;
  }

  static List<String> _itemRow(SalesItemMovementModel item) => [
        item.itemName,
        item.invoiceNumber,
        item.date,
        item.unit,
        item.qty.toStringAsFixed(2),
        item.price.toStringAsFixed(2),
        item.total.toStringAsFixed(2),
      ];

  static List<String> _sessionRow(SalesSessionModel session) => [
        session.sessionNum,
        session.name,
        session.date,
        session.user,
        session.total.toStringAsFixed(2),
        session.pay.toStringAsFixed(2),
      ];

  static String _buildInvoicesMessage(SalesInvoicesSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesInvoicesTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.invoicesCount}: ${state.invoices.length}');

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.beforeTotal}: ${state.totals!.beforeTotal.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.discount}: ${state.totals!.discount.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.tax}: ${state.totals!.tax.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.total}: ${state.totals!.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.invoices,
      lineBuilder: (invoice) =>
          '• #${invoice.invoiceNumber} — ${invoice.accountName} — ${invoice.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildNetMessage(SalesNetSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesNetTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln(
        '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(state.groupBy)}',
      );

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.buckets,
      lineBuilder: (bucket) {
        final value = state.includeReturns && bucket.netTotal != null
            ? bucket.netTotal!.toStringAsFixed(2)
            : bucket.total.toStringAsFixed(2);
        return '• ${bucket.label} — $value ${AppStrings.currencyEgp} (${bucket.invoicesCount})';
      },
    );
    return buffer.toString();
  }

  static String _buildReturnsMessage(SalesReturnsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesReturnsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln(
        '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(state.groupBy)}',
      );

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.buckets,
      lineBuilder: (bucket) =>
          '• ${bucket.label} — ${bucket.total.toStringAsFixed(2)} ${AppStrings.currencyEgp} (${bucket.invoicesCount})',
    );
    return buffer.toString();
  }

  static String _buildItemsMovementMessage(SalesItemsMovementSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesItemMovementTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.items.length}');

    if (state.totals != null) {
      buffer
        ..writeln(
          '${AppStrings.qtySum}: ${state.totals!.qtySum.toStringAsFixed(2)}',
        )
        ..writeln(
          '${AppStrings.totalSum}: ${state.totals!.totalSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.itemName} — ${item.qty.toStringAsFixed(2)} × ${item.price.toStringAsFixed(2)} = ${item.total.toStringAsFixed(2)}',
    );
    return buffer.toString();
  }

  static String _buildSessionsMessage(SalesSessionsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesShiftsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.sessions.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.sessions,
      lineBuilder: (session) =>
          '• #${session.sessionNum} ${session.name} — ${session.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildSessionDetailMessage(SalesSessionDetailModel detail) {
    final session = detail.session;
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.salesSessionDetailTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.sessionNumber}: ${session.sessionNum}')
      ..writeln('${AppStrings.sessionName}: ${session.name}')
      ..writeln('${AppStrings.date}: ${session.date}')
      ..writeln('${AppStrings.timeIn}: ${session.timeIn}')
      ..writeln('${AppStrings.timeOut}: ${session.timeOut}')
      ..writeln('${AppStrings.sessionUser}: ${session.user}')
      ..writeln(
        '${AppStrings.openingBalanceAmount}: ${session.openingBalance.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        '${AppStrings.total}: ${session.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln(
        '${AppStrings.sessionPay}: ${session.pay.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      )
      ..writeln()
      ..writeln(
        '${AppStrings.invoicesCount}: ${detail.totals.invoicesCount}',
      )
      ..writeln(
        '${AppStrings.sessionSales}: ${detail.totals.sales.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      );

    if (detail.treasuries.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(AppStrings.treasuries);
      for (final t in detail.treasuries) {
        buffer.writeln(
          '• ${t.name}: ${t.income.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
      }
    }

    if (detail.invoices.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(AppStrings.sessionInvoices);
      final limit = detail.invoices.length > _messageItemLimit
          ? _messageItemLimit
          : detail.invoices.length;
      for (var i = 0; i < limit; i++) {
        final inv = detail.invoices[i];
        buffer.writeln(
          '• #${inv.invoiceNumber} — ${inv.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
      }
      if (detail.invoices.length > limit) {
        buffer.writeln('… +${detail.invoices.length - limit}');
      }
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
      builder: (context) => const _SalesWhatsAppPhoneSheet(),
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

class _SalesWhatsAppPhoneSheet extends StatefulWidget {
  const _SalesWhatsAppPhoneSheet();

  @override
  State<_SalesWhatsAppPhoneSheet> createState() =>
      _SalesWhatsAppPhoneSheetState();
}

class _SalesWhatsAppPhoneSheetState extends State<_SalesWhatsAppPhoneSheet> {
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
                SalesReportShareHelper.showPhoneInvalidDialog(context);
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
