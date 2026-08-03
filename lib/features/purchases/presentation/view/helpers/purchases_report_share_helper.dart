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
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_movement_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_total_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_bucket_model.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';

class PurchasesReportShareHelper {
  PurchasesReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> sharePurchaseInvoicesReport({
    required BuildContext context,
    required PurchaseInvoicesSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInvoicesPdf(
        context: context,
        title: AppStrings.purchaseInvoicesTitle,
        state: (
          invoices: state.invoices,
          totals: state.totals,
          period: state.period,
          dateFrom: state.dateFrom,
          dateTo: state.dateTo,
        ),
      ),
      message: () => _buildInvoicesMessage(
        title: AppStrings.purchaseInvoicesTitle,
        invoices: state.invoices,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseReturnInvoicesReport({
    required BuildContext context,
    required PurchaseReturnInvoicesSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInvoicesPdf(
        context: context,
        title: AppStrings.purchaseReturnInvoicesTitle,
        state: (
          invoices: state.invoices,
          totals: state.totals,
          period: state.period,
          dateFrom: state.dateFrom,
          dateTo: state.dateTo,
        ),
      ),
      message: () => _buildInvoicesMessage(
        title: AppStrings.purchaseReturnInvoicesTitle,
        invoices: state.invoices,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseNetReport({
    required BuildContext context,
    required PurchaseNetSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportNetPdf(
        context: context,
        title: AppStrings.purchaseNetTitle,
        buckets: state.buckets,
        groupBy: state.groupBy,
        includeReturns: state.includeReturns,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
      message: () => _buildNetMessage(
        title: AppStrings.purchaseNetTitle,
        buckets: state.buckets,
        groupBy: state.groupBy,
        includeReturns: state.includeReturns,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseReturnsNetReport({
    required BuildContext context,
    required PurchaseReturnsNetSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportNetPdf(
        context: context,
        title: AppStrings.purchaseReturnsNetTitle,
        buckets: state.buckets,
        groupBy: state.groupBy,
        includeReturns: false,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
      message: () => _buildNetMessage(
        title: AppStrings.purchaseReturnsNetTitle,
        buckets: state.buckets,
        groupBy: state.groupBy,
        includeReturns: false,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseItemsMovementReport({
    required BuildContext context,
    required PurchaseItemsMovementSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportItemsMovementPdf(
        context: context,
        title: AppStrings.purchaseItemMovementTitle,
        items: state.items,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
      message: () => _buildItemsMovementMessage(
        title: AppStrings.purchaseItemMovementTitle,
        items: state.items,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseReturnItemsMovementReport({
    required BuildContext context,
    required PurchaseReturnItemsMovementSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportItemsMovementPdf(
        context: context,
        title: AppStrings.purchaseReturnItemMovementTitle,
        items: state.items,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
      message: () => _buildItemsMovementMessage(
        title: AppStrings.purchaseReturnItemMovementTitle,
        items: state.items,
        totals: state.totals,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> sharePurchaseItemTotalsReport({
    required BuildContext context,
    required PurchaseItemTotalsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportItemTotalsPdf(context: context, state: state),
      message: () => _buildItemTotalsMessage(state),
    );
  }

  static Future<void> _share({
    required BuildContext context,
    required Future<void> Function() onPdf,
    required String Function() message,
  }) async {
    final action = await showReportShareBottomSheet(
      context,
      whatsAppSubtitle: AppStrings.shareViaWhatsAppPurchasesSubtitle,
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
    required String title,
    required ({
      List<PurchaseInvoiceModel> invoices,
      dynamic totals,
      int? period,
      String? dateFrom,
      String? dateTo,
    }) state,
  }) async {
    try {
      final totals = state.totals;
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          if (totals != null)
            '${AppStrings.total}: ${totals.total.toStringAsFixed(2)}',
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
    required String title,
    required List<PurchaseNetBucketModel> buckets,
    required String groupBy,
    required bool includeReturns,
    required int? period,
    required String? dateFrom,
    required String? dateTo,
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
      if (includeReturns) {
        headers.addAll([AppStrings.returnsTotal, AppStrings.netPurchases]);
      }

      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          _periodLabel(period, dateFrom, dateTo),
          '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(groupBy)}',
          if (includeReturns)
            '${AppStrings.includeReturns}: ${AppStrings.confirm}',
          AppStrings.appName,
        ],
        headers: headers,
        rows: buckets
            .map((b) => _netBucketRow(b, includeReturns: includeReturns))
            .toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportItemsMovementPdf({
    required BuildContext context,
    required String title,
    required List<PurchaseItemMovementModel> items,
    required dynamic totals,
    required int? period,
    required String? dateFrom,
    required String? dateTo,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          _periodLabel(period, dateFrom, dateTo),
          if (totals != null) ...[
            '${AppStrings.qtySum}: ${totals.qtySum.toStringAsFixed(2)}',
            '${AppStrings.totalSum}: ${totals.totalSum.toStringAsFixed(2)}',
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
        rows: items.map(_itemRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportItemTotalsPdf({
    required BuildContext context,
    required PurchaseItemTotalsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.purchaseItemTotalsTitle,
        fileName: AppStrings.purchaseItemTotalsTitle,
        summaryLines: [
          _periodLabel(state.period, state.dateFrom, state.dateTo),
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemName,
          AppStrings.itemCode,
          AppStrings.unit,
          AppStrings.purchaseQty,
          AppStrings.purchaseReturnQty,
          AppStrings.netQty,
          AppStrings.purchaseTotal,
          AppStrings.returnsTotal,
          AppStrings.netPurchases,
        ],
        rows: state.items.map(_itemTotalRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _invoiceRow(PurchaseInvoiceModel invoice) => [
        invoice.invoiceNumber,
        invoice.accountName,
        invoice.date,
        invoice.beforeTotal.toStringAsFixed(2),
        invoice.discount.toStringAsFixed(2),
        invoice.tax.toStringAsFixed(2),
        invoice.total.toStringAsFixed(2),
      ];

  static List<String> _netBucketRow(
    PurchaseNetBucketModel bucket, {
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

  static List<String> _itemRow(PurchaseItemMovementModel item) => [
        item.itemName,
        item.invoiceNumber,
        item.date,
        item.unit,
        item.qty.toStringAsFixed(2),
        item.price.toStringAsFixed(2),
        item.total.toStringAsFixed(2),
      ];

  static List<String> _itemTotalRow(PurchaseItemTotalModel item) => [
        item.name,
        item.itemCode,
        item.unit,
        item.qty.toStringAsFixed(2),
        item.returnQty.toStringAsFixed(2),
        item.netQty.toStringAsFixed(2),
        item.total.toStringAsFixed(2),
        item.returnTotal.toStringAsFixed(2),
        item.netTotal.toStringAsFixed(2),
      ];

  static String _buildInvoicesMessage({
    required String title,
    required List<PurchaseInvoiceModel> invoices,
    required dynamic totals,
    required int? period,
    required String? dateFrom,
    required String? dateTo,
  }) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(title)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(period, dateFrom, dateTo)}',
      )
      ..writeln('${AppStrings.invoicesCount}: ${invoices.length}');

    if (totals != null) {
      buffer
        ..writeln(
          '${AppStrings.beforeTotal}: ${totals.beforeTotal.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.discount}: ${totals.discount.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.tax}: ${totals.tax.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        )
        ..writeln(
          '${AppStrings.total}: ${totals.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: invoices,
      lineBuilder: (invoice) =>
          '• #${invoice.invoiceNumber} — ${invoice.accountName} — ${invoice.total.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildNetMessage({
    required String title,
    required List<PurchaseNetBucketModel> buckets,
    required String groupBy,
    required bool includeReturns,
    required int? period,
    required String? dateFrom,
    required String? dateTo,
  }) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(title)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(period, dateFrom, dateTo)}',
      )
      ..writeln(
        '${AppStrings.groupByLabel}: ${ReportGroupByHelper.labelFor(groupBy)}',
      );

    _appendReportDateAndItems(
      buffer: buffer,
      items: buckets,
      lineBuilder: (bucket) {
        final value = includeReturns && bucket.netTotal != null
            ? bucket.netTotal!.toStringAsFixed(2)
            : bucket.total.toStringAsFixed(2);
        return '• ${bucket.label} — $value ${AppStrings.currencyEgp} (${bucket.invoicesCount})';
      },
    );
    return buffer.toString();
  }

  static String _buildItemsMovementMessage({
    required String title,
    required List<PurchaseItemMovementModel> items,
    required dynamic totals,
    required int? period,
    required String? dateFrom,
    required String? dateTo,
  }) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(title)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(period, dateFrom, dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${items.length}');

    if (totals != null) {
      buffer
        ..writeln(
          '${AppStrings.qtySum}: ${totals.qtySum.toStringAsFixed(2)}',
        )
        ..writeln(
          '${AppStrings.totalSum}: ${totals.totalSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
        );
    }

    _appendReportDateAndItems(
      buffer: buffer,
      items: items,
      lineBuilder: (item) =>
          '• ${item.itemName} — ${item.qty.toStringAsFixed(2)} × ${item.price.toStringAsFixed(2)} = ${item.total.toStringAsFixed(2)}',
    );
    return buffer.toString();
  }

  static String _buildItemTotalsMessage(PurchaseItemTotalsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.purchaseItemTotalsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.items.length}');

    _appendReportDateAndItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.netPurchases}: ${item.netTotal.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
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
      builder: (context) => const _PurchasesWhatsAppPhoneSheet(),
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

class _PurchasesWhatsAppPhoneSheet extends StatefulWidget {
  const _PurchasesWhatsAppPhoneSheet();

  @override
  State<_PurchasesWhatsAppPhoneSheet> createState() =>
      _PurchasesWhatsAppPhoneSheetState();
}

class _PurchasesWhatsAppPhoneSheetState
    extends State<_PurchasesWhatsAppPhoneSheet> {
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
                PurchasesReportShareHelper.showPhoneInvalidDialog(context);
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
