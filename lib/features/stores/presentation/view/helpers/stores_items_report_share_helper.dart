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
import 'package:insta_soft_app/features/stores/data/models/item_purchase_total_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_total_model.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';

class StoresItemsReportShareHelper {
  StoresItemsReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> shareItemSalesTotals({
    required BuildContext context,
    required ItemSalesTotalsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportSalesPdf(
        context: context,
        title: AppStrings.itemSalesTotalsTitle,
        items: state.items,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
        includeUnit: false,
      ),
      message: () => _buildSalesMessage(
        title: AppStrings.itemSalesTotalsTitle,
        items: state.items,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> shareItemSalesTotalsByUnit({
    required BuildContext context,
    required ItemSalesTotalsByUnitSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportSalesPdf(
        context: context,
        title: AppStrings.itemSalesTotalsByUnitTitle,
        items: state.items,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
        includeUnit: true,
      ),
      message: () => _buildSalesMessage(
        title: AppStrings.itemSalesTotalsByUnitTitle,
        items: state.items,
        period: state.period,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
      ),
    );
  }

  static Future<void> shareItemPurchaseTotals({
    required BuildContext context,
    required ItemPurchaseTotalsSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportPurchasePdf(context: context, state: state),
      message: () => _buildPurchaseMessage(state),
    );
  }

  static Future<void> _share({
    required BuildContext context,
    required Future<void> Function() onPdf,
    required String Function() message,
  }) async {
    final action = await showReportShareBottomSheet(
      context,
      whatsAppSubtitle: AppStrings.shareViaWhatsAppStoresSubtitle,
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

  static Future<void> _exportSalesPdf({
    required BuildContext context,
    required String title,
    required List<ItemSalesTotalModel> items,
    required int period,
    required String? dateFrom,
    required String? dateTo,
    required bool includeUnit,
  }) async {
    try {
      final headers = <String>[
        AppStrings.itemCode,
        AppStrings.itemName,
        if (includeUnit) AppStrings.unit,
        AppStrings.soldQuantityLabel,
        AppStrings.returnedQuantityLabel,
        AppStrings.netQuantityLabel,
        AppStrings.totalSalesLabel,
        AppStrings.returnedSalesLabel,
        AppStrings.netSalesLabel,
      ];

      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          '${AppStrings.period}: ${_periodLabel(period, dateFrom, dateTo)}',
          '${AppStrings.count}: ${items.length}',
          AppStrings.appName,
        ],
        headers: headers,
        rows: items
            .map((item) => _salesRow(item, includeUnit: includeUnit))
            .toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportPurchasePdf({
    required BuildContext context,
    required ItemPurchaseTotalsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.itemPurchaseTotalsTitle,
        fileName: AppStrings.itemPurchaseTotalsTitle,
        summaryLines: [
          '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.purchasedQuantityLabel,
          AppStrings.returnedQuantityLabel,
          AppStrings.netQuantityLabel,
          AppStrings.totalPurchasesLabel,
          AppStrings.returnedPurchasesLabel,
          AppStrings.netPurchasesLabel,
        ],
        rows: state.items.map(_purchaseRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _salesRow(
    ItemSalesTotalModel item, {
    required bool includeUnit,
  }) {
    return [
      item.itemCode,
      item.name,
      if (includeUnit) (item.unit ?? '-'),
      _num(item.qty),
      _num(item.returnQty),
      _num(item.netQty),
      _num(item.total),
      _num(item.returnTotal),
      _num(item.netTotal),
    ];
  }

  static List<String> _purchaseRow(ItemPurchaseTotalModel item) => [
        item.itemCode,
        item.name,
        _num(item.qty),
        _num(item.returnQty),
        _num(item.netQty),
        _num(item.total),
        _num(item.returnTotal),
        _num(item.netTotal),
      ];

  static String _buildSalesMessage({
    required String title,
    required List<ItemSalesTotalModel> items,
    required int period,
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

    _appendItems(
      buffer: buffer,
      items: items,
      lineBuilder: (item) {
        final unit = (item.unit ?? '').trim();
        final unitPart = unit.isEmpty ? '' : ' ($unit)';
        return '• ${item.name}$unitPart — ${AppStrings.netSalesLabel}: ${_num(item.netTotal)} ${AppStrings.currencyEgp}';
      },
    );
    return buffer.toString();
  }

  static String _buildPurchaseMessage(ItemPurchaseTotalsSuccess state) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(AppStrings.itemPurchaseTotalsTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln(
        '📅 ${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
      )
      ..writeln('${AppStrings.count}: ${state.items.length}');

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.netPurchasesLabel}: ${_num(item.netTotal)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static void _appendItems<T>({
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

  static String _periodLabel(int period, String? dateFrom, String? dateTo) {
    if (dateFrom != null && dateTo != null) {
      return '$dateFrom → $dateTo';
    }
    return CustomerPeriodHelper.labelFor(period);
  }

  static String _num(num value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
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
      builder: (context) => const _StoresItemsWhatsAppPhoneSheet(),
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

class _StoresItemsWhatsAppPhoneSheet extends StatefulWidget {
  const _StoresItemsWhatsAppPhoneSheet();

  @override
  State<_StoresItemsWhatsAppPhoneSheet> createState() =>
      _StoresItemsWhatsAppPhoneSheetState();
}

class _StoresItemsWhatsAppPhoneSheetState
    extends State<_StoresItemsWhatsAppPhoneSheet> {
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
                StoresItemsReportShareHelper.showPhoneInvalidDialog(context);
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
