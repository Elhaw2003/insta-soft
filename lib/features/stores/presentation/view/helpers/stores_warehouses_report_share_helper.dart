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
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_item_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_item_model.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';

class StoresWarehousesReportShareHelper {
  StoresWarehousesReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';
  static const _messageItemLimit = 25;

  static Future<void> shareInventory({
    required BuildContext context,
    required StoreInventorySuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInventoryPdf(
        context: context,
        title: AppStrings.storeInventoryTitle,
        state: state,
      ),
      message: () => _buildInventoryMessage(
        title: AppStrings.storeInventoryTitle,
        state: state,
      ),
    );
  }

  static Future<void> shareInventoryCost({
    required BuildContext context,
    required StoreInventoryCostSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInventoryCostPdf(
        context: context,
        title: AppStrings.storeInventoryCostTitle,
        state: state,
      ),
      message: () => _buildInventoryCostMessage(
        title: AppStrings.storeInventoryCostTitle,
        state: state,
      ),
    );
  }

  static Future<void> shareInventoryPeriod({
    required BuildContext context,
    required StoreInventoryDatedSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInventoryDatedPdf(
        context: context,
        title: AppStrings.storeInventoryPeriodTitle,
        state: state,
      ),
      message: () => _buildInventoryDatedMessage(
        title: AppStrings.storeInventoryPeriodTitle,
        state: state,
      ),
    );
  }

  static Future<void> shareInventoryCostPeriod({
    required BuildContext context,
    required StoreInventoryDatedCostSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportInventoryDatedCostPdf(
        context: context,
        title: AppStrings.storeInventoryCostPeriodTitle,
        state: state,
      ),
      message: () => _buildInventoryDatedCostMessage(
        title: AppStrings.storeInventoryCostPeriodTitle,
        state: state,
      ),
    );
  }

  static Future<void> shareMovement({
    required BuildContext context,
    required StoreMovementSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportMovementPdf(context: context, state: state),
      message: () => _buildMovementMessage(state),
    );
  }

  static Future<void> shareMovementCost({
    required BuildContext context,
    required StoreMovementCostSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportMovementCostPdf(context: context, state: state),
      message: () => _buildMovementCostMessage(state),
    );
  }

  static Future<void> shareBalances({
    required BuildContext context,
    required StoreBalancesSuccess state,
  }) {
    return _share(
      context: context,
      onPdf: () => _exportBalancesPdf(context: context, state: state),
      message: () => _buildBalancesMessage(state),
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

  static Future<void> _exportInventoryPdf({
    required BuildContext context,
    required String title,
    required StoreInventorySuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: _inventorySummary(
          stores: state.stores,
          storeCode: state.selectedStoreCode,
          reportType: state.reportType,
          unit: state.unit,
          count: state.items.length,
        ),
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.qty,
        ],
        rows: state.items.map(_inventoryRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportInventoryCostPdf({
    required BuildContext context,
    required String title,
    required StoreInventoryCostSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          ..._inventorySummary(
            stores: state.stores,
            storeCode: state.selectedStoreCode,
            reportType: state.reportType,
            unit: state.unit,
            count: state.items.length,
          ),
          if (state.costSum.isNotEmpty)
            '${AppStrings.totalCostLabel}: ${state.costSum}',
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.qty,
          AppStrings.unitCostLabel,
          AppStrings.totalCostLabel,
        ],
        rows: state.items.map(_inventoryCostRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportInventoryDatedPdf({
    required BuildContext context,
    required String title,
    required StoreInventoryDatedSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          ..._inventorySummary(
            stores: state.stores,
            storeCode: state.selectedStoreCode,
            reportType: state.reportType,
            unit: state.unit,
            count: state.items.length,
          ),
          '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.qty,
        ],
        rows: state.items.map(_inventoryRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportInventoryDatedCostPdf({
    required BuildContext context,
    required String title,
    required StoreInventoryDatedCostSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: title,
        fileName: title,
        summaryLines: [
          ..._inventorySummary(
            stores: state.stores,
            storeCode: state.selectedStoreCode,
            reportType: state.reportType,
            unit: state.unit,
            count: state.items.length,
          ),
          '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
          if (state.costSum.isNotEmpty)
            '${AppStrings.totalCostLabel}: ${state.costSum}',
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.qty,
          AppStrings.unitCostLabel,
          AppStrings.totalCostLabel,
        ],
        rows: state.items.map(_inventoryCostRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportMovementPdf({
    required BuildContext context,
    required StoreMovementSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.storeMovementTitle,
        fileName: AppStrings.storeMovementTitle,
        summaryLines: [
          '${AppStrings.storeLabel}: ${_storeName(state.stores, state.selectedStoreCode)}',
          '${AppStrings.unit}: ${_unitLabel(state.unit)}',
          '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.openingBalanceLabel,
          AppStrings.incomingQuantityLabel,
          AppStrings.outgoingQuantityLabel,
          AppStrings.currentBalanceLabel,
        ],
        rows: state.items.map(_movementRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportMovementCostPdf({
    required BuildContext context,
    required StoreMovementCostSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.storeMovementCostTitle,
        fileName: AppStrings.storeMovementCostTitle,
        summaryLines: [
          '${AppStrings.storeLabel}: ${_storeName(state.stores, state.selectedStoreCode)}',
          '${AppStrings.unit}: ${_unitLabel(state.unit)}',
          '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
          if (state.costSum.isNotEmpty)
            '${AppStrings.totalCostLabel}: ${state.costSum}',
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.openingBalanceLabel,
          AppStrings.incomingQuantityLabel,
          AppStrings.outgoingQuantityLabel,
          AppStrings.currentBalanceLabel,
          AppStrings.openingCostLabel,
          AppStrings.incomingCostLabel,
          AppStrings.outgoingCostLabel,
          AppStrings.totalCostLabel,
        ],
        rows: state.items.map(_movementCostRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static Future<void> _exportBalancesPdf({
    required BuildContext context,
    required StoreBalancesSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTableReport(
        title: AppStrings.storeBalancesByStoreTitle,
        fileName: AppStrings.storeBalancesByStoreTitle,
        summaryLines: [
          '${AppStrings.storeLabel}: ${_storeName(state.stores, state.selectedStoreCode)}',
          '${AppStrings.count}: ${state.items.length}',
          AppStrings.appName,
        ],
        headers: [
          AppStrings.itemCode,
          AppStrings.itemName,
          AppStrings.unit,
          AppStrings.buyPriceLabel,
          AppStrings.balanceLabel,
          AppStrings.balanceCostLabel,
        ],
        rows: state.items.map(_balanceRow).toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      _showPdfError(context);
    }
  }

  static List<String> _inventorySummary({
    required List<StockStoreModel> stores,
    required String? storeCode,
    required InventoryReportType reportType,
    required InventoryUnit unit,
    required int count,
  }) {
    return [
      '${AppStrings.storeLabel}: ${_storeName(stores, storeCode)}',
      '${AppStrings.reportTypeLabel}: ${_reportTypeLabel(reportType)}',
      '${AppStrings.unit}: ${_unitLabel(unit)}',
      '${AppStrings.count}: $count',
      AppStrings.appName,
    ];
  }

  static List<String> _inventoryRow(InventoryItemModel item) => [
        item.itemCode,
        item.name,
        item.unit,
        _num(item.qty),
      ];

  static List<String> _inventoryCostRow(InventoryCostItemModel item) => [
        item.itemCode,
        item.name,
        item.unit,
        _num(item.qty),
        _num(item.unitCost),
        _num(item.totalCost),
      ];

  static List<String> _movementRow(StoreMovementItemModel item) => [
        item.itemCode,
        item.name,
        item.unit,
        _num(item.openingQty),
        _num(item.inQty),
        _num(item.outQty),
        _num(item.currentQty),
      ];

  static List<String> _movementCostRow(StoreMovementCostItemModel item) => [
        item.itemCode,
        item.name,
        item.unit,
        _num(item.openingQty),
        _num(item.inQty),
        _num(item.outQty),
        _num(item.currentQty),
        _num(item.openingCost),
        _num(item.inCost),
        _num(item.outCost),
        _num(item.currentCost),
      ];

  static List<String> _balanceRow(StoreBalanceItemModel item) => [
        item.itemCode,
        item.name,
        item.unit,
        _num(item.buyPrice),
        _num(item.balance),
        _num(item.cost),
      ];

  static String _buildInventoryMessage({
    required String title,
    required StoreInventorySuccess state,
  }) {
    final buffer = _header(
      title: title,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.reportTypeLabel}: ${_reportTypeLabel(state.reportType)}',
        '${AppStrings.unit}: ${_unitLabel(state.unit)}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.qty}: ${_num(item.qty)} ${item.unit}',
    );
    return buffer.toString();
  }

  static String _buildInventoryCostMessage({
    required String title,
    required StoreInventoryCostSuccess state,
  }) {
    final buffer = _header(
      title: title,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.reportTypeLabel}: ${_reportTypeLabel(state.reportType)}',
        '${AppStrings.unit}: ${_unitLabel(state.unit)}',
        if (state.costSum.isNotEmpty)
          '${AppStrings.totalCostLabel}: ${state.costSum}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${_num(item.qty)} × ${_num(item.unitCost)} = ${_num(item.totalCost)}',
    );
    return buffer.toString();
  }

  static String _buildInventoryDatedMessage({
    required String title,
    required StoreInventoryDatedSuccess state,
  }) {
    final buffer = _header(
      title: title,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
        '${AppStrings.unit}: ${_unitLabel(state.unit)}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.qty}: ${_num(item.qty)} ${item.unit}',
    );
    return buffer.toString();
  }

  static String _buildInventoryDatedCostMessage({
    required String title,
    required StoreInventoryDatedCostSuccess state,
  }) {
    final buffer = _header(
      title: title,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
        if (state.costSum.isNotEmpty)
          '${AppStrings.totalCostLabel}: ${state.costSum}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${_num(item.totalCost)} ${AppStrings.currencyEgp}',
    );
    return buffer.toString();
  }

  static String _buildMovementMessage(StoreMovementSuccess state) {
    final buffer = _header(
      title: AppStrings.storeMovementTitle,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.currentBalanceLabel}: ${_num(item.currentQty)}',
    );
    return buffer.toString();
  }

  static String _buildMovementCostMessage(StoreMovementCostSuccess state) {
    final buffer = _header(
      title: AppStrings.storeMovementCostTitle,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: [
        '${AppStrings.period}: ${_periodLabel(state.period, state.dateFrom, state.dateTo)}',
        if (state.costSum.isNotEmpty)
          '${AppStrings.totalCostLabel}: ${state.costSum}',
        '${AppStrings.count}: ${state.items.length}',
      ],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.totalCostLabel}: ${_num(item.currentCost)}',
    );
    return buffer.toString();
  }

  static String _buildBalancesMessage(StoreBalancesSuccess state) {
    final buffer = _header(
      title: AppStrings.storeBalancesByStoreTitle,
      storeName: _storeName(state.stores, state.selectedStoreCode),
      extraLines: ['${AppStrings.count}: ${state.items.length}'],
    );

    _appendItems(
      buffer: buffer,
      items: state.items,
      lineBuilder: (item) =>
          '• ${item.name} — ${AppStrings.balanceLabel}: ${_num(item.balance)} — ${AppStrings.balanceCostLabel}: ${_num(item.cost)}',
    );
    return buffer.toString();
  }

  static StringBuffer _header({
    required String title,
    required String storeName,
    required List<String> extraLines,
  }) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(title)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.storeLabel}: $storeName');

    for (final line in extraLines) {
      buffer.writeln(line);
    }
    return buffer;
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

  static String _storeName(List<StockStoreModel> stores, String? code) {
    if (code == null || code.isEmpty) return '-';
    for (final store in stores) {
      if (store.code == code) return store.name;
    }
    return code;
  }

  static String _reportTypeLabel(InventoryReportType type) {
    return type == InventoryReportType.detailed
        ? AppStrings.reportTypeDetailed
        : AppStrings.reportTypeSummary;
  }

  static String _unitLabel(InventoryUnit unit) {
    return unit == InventoryUnit.large
        ? AppStrings.unitLarge
        : AppStrings.unitSmall;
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
      builder: (context) => const _StoresWhatsAppPhoneSheet(),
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

class _StoresWhatsAppPhoneSheet extends StatefulWidget {
  const _StoresWhatsAppPhoneSheet();

  @override
  State<_StoresWhatsAppPhoneSheet> createState() =>
      _StoresWhatsAppPhoneSheetState();
}

class _StoresWhatsAppPhoneSheetState extends State<_StoresWhatsAppPhoneSheet> {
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
                StoresWarehousesReportShareHelper.showPhoneInvalidDialog(
                  context,
                );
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
