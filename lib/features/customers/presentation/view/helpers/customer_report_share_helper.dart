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
import 'package:insta_soft_app/features/customers/data/models/customer_balance_model.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';

class CustomerReportShareHelper {
  CustomerReportShareHelper._();

  static const _divider = '━━━━━━━━━━━━━━';

  static Future<void> shareCustomerBalancesReport({
    required BuildContext context,
    required String reportTitle,
    required CustomerBalancesSuccess state,
  }) async {
    final action = await showReportShareBottomSheet(context);
    if (action == null || !context.mounted) return;

    if (action == ReportShareAction.savePdf) {
      await _exportBalancesPdf(
        context: context,
        reportTitle: reportTitle,
        state: state,
      );
      return;
    }

    if (action != ReportShareAction.whatsApp) return;

    final message = buildBalancesMessage(
      reportTitle: reportTitle,
      state: state,
    );

    final phone = await _pickPhoneFromContacts(
      context: context,
      contacts: state.customers
          .where((c) => WhatsAppLauncher.normalizePhone(c.phone) != null)
          .map((c) => (name: c.name, phone: c.phone!))
          .toList(),
    );
    if (phone == null || !context.mounted) return;

    await _launchWhatsApp(context: context, message: message, phone: phone);
  }

  static Future<void> shareCustomerDetailsReport({
    required BuildContext context,
    required CustomerStatisticsSuccess state,
    String? preferredPhone,
  }) async {
    final action = await showReportShareBottomSheet(context);
    if (action == null || !context.mounted) return;

    if (action == ReportShareAction.savePdf) {
      await _exportDetailsPdf(context: context, state: state);
      return;
    }

    if (action != ReportShareAction.whatsApp) return;

    final message = buildDetailsMessage(state: state);
    final phone = await _resolveCustomerPhone(
      context: context,
      preferredPhone: preferredPhone,
    );
    if (phone == null || !context.mounted) return;

    await _launchWhatsApp(context: context, message: message, phone: phone);
  }

  static Future<void> shareSingleCustomerBalance({
    required BuildContext context,
    required CustomerBalanceModel customer,
  }) async {
    final action = await showReportShareBottomSheet(context);
    if (action == null || !context.mounted) return;

    if (action == ReportShareAction.savePdf) {
      await _exportSingleBalancePdf(context: context, customer: customer);
      return;
    }

    if (action != ReportShareAction.whatsApp) return;

    final message = buildSingleBalanceMessage(customer);
    final phone = await _resolveCustomerPhone(
      context: context,
      preferredPhone: customer.phone,
    );
    if (phone == null || !context.mounted) return;

    await _launchWhatsApp(context: context, message: message, phone: phone);
  }

  /// Opens WhatsApp directly when a valid phone exists.
  /// Otherwise shows a polite dialog to enter another number.
  static Future<String?> _resolveCustomerPhone({
    required BuildContext context,
    required String? preferredPhone,
  }) async {
    final normalized = WhatsAppLauncher.normalizePhone(preferredPhone);
    if (normalized != null) {
      return preferredPhone!.trim();
    }

    final sendToOther = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        title: Text(
          AppStrings.noCustomerPhoneTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.lg,
          ),
        ),
        content: Text(
          AppStrings.noCustomerPhoneMessage,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
            height: 1.45,
          ),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              AppStrings.cancel,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              AppStrings.sendToAnotherNumber,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );

    if (sendToOther != true || !context.mounted) return null;
    return _askManualPhone(context);
  }

  static Future<String?> _askManualPhone(BuildContext context) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          title: Text(
            AppStrings.enterPhoneNumber,
            style: AppTextStyles.title.copyWith(
              color: AppColors.primaryDark,
              fontSize: AppFontSize.lg,
            ),
          ),
          content: CustomTextFieldWidget(
            controller: controller,
            hintText: AppStrings.phoneHintExample,
            keyboardType: TextInputType.phone,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                AppStrings.cancel,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                final phone = controller.text.trim();
                if (WhatsAppLauncher.normalizePhone(phone) == null) {
                  _showPhoneInvalidDialog(context);
                  return;
                }
                Navigator.of(context).pop(phone);
              },
              child: Text(
                AppStrings.sendViaWhatsApp,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    ).whenComplete(controller.dispose);
  }

  static Future<String?> _pickPhoneFromContacts({
    required BuildContext context,
    required List<({String name, String phone})> contacts,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xxl),
        ),
      ),
      builder: (context) {
        return _WhatsAppPhonePickerSheet(contacts: contacts);
      },
    );
  }

  static Future<void> _exportBalancesPdf({
    required BuildContext context,
    required String reportTitle,
    required CustomerBalancesSuccess state,
  }) async {
    try {
      final summary = <String>[
        '${AppStrings.customersCount}: ${state.customers.length}',
        if (state.totals != null)
          '${AppStrings.balanceSum}: ${state.totals!.balanceSum.toStringAsFixed(2)}',
        AppStrings.appName,
      ];

      await ReportPdfExporter.shareTableReport(
        title: reportTitle,
        fileName: reportTitle,
        summaryLines: summary,
        headers: [
          AppStrings.customerName,
          AppStrings.customerCodeHint,
          AppStrings.balance,
          AppStrings.creditLimit,
          AppStrings.phone,
        ],
        rows: state.customers
            .map(
              (c) => [
                c.name,
                c.code,
                c.balance.toStringAsFixed(2),
                c.creditLimit.toStringAsFixed(2),
                c.phone ?? '-',
              ],
            )
            .toList(),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.pdfExportFailed)),
      );
    }
  }

  static Future<void> _exportDetailsPdf({
    required BuildContext context,
    required CustomerStatisticsSuccess state,
  }) async {
    try {
      await ReportPdfExporter.shareTextReport(
        title: AppStrings.customerProfile,
        fileName:
            '${AppStrings.customerProfile}_${state.statistics.customer.code}',
        body: buildDetailsMessage(state: state),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.pdfExportFailed)),
      );
    }
  }

  static Future<void> _exportSingleBalancePdf({
    required BuildContext context,
    required CustomerBalanceModel customer,
  }) async {
    try {
      await ReportPdfExporter.shareTextReport(
        title: AppStrings.customerBalancesTitle,
        fileName: '${AppStrings.customerBalancesTitle}_${customer.code}',
        body: buildSingleBalanceMessage(customer),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.pdfExportFailed)),
      );
    }
  }

  static String buildSingleBalanceMessage(CustomerBalanceModel customer) {
    final location = (customer.address ?? '').trim();
    final customerLine = location.isEmpty
        ? customer.name
        : '${customer.name} | $location';

    return '''
${AppStrings.whatsAppGreeting}

${AppStrings.whatsAppAccountIntro}

$_divider

👤 ${AppStrings.customerLabel}
$customerLine

💰 ${AppStrings.currentBalanceLabel}
${customer.balance.toStringAsFixed(2)} ${AppStrings.currencyEgp}

📅 ${AppStrings.reportDateLabel}
${_todayFormatted()}

$_divider

${AppStrings.whatsAppThanks}

${AppStrings.whatsAppFooterBrand}
''';
  }

  static String buildDetailsMessage({required CustomerStatisticsSuccess state}) {
    final customer = state.statistics.customer;
    final current = state.statistics.current;
    final periodLabel = state.dateFrom != null && state.dateTo != null
        ? '${state.dateFrom} → ${state.dateTo}'
        : CustomerPeriodHelper.labelFor(
            state.period ?? CustomerPeriodHelper.defaultPeriod,
          );

    return '''
${AppStrings.whatsAppGreeting}

${AppStrings.whatsAppAccountIntro}

$_divider

👤 ${AppStrings.customerLabel}
${customer.name}

💰 ${AppStrings.currentBalanceLabel}
${customer.balance.toStringAsFixed(2)} ${AppStrings.currencyEgp}

📅 ${AppStrings.period}
$periodLabel

${AppStrings.sales}: ${current.sales.toStringAsFixed(2)} ${AppStrings.currencyEgp}
${AppStrings.profit}: ${current.profit.toStringAsFixed(2)} ${AppStrings.currencyEgp}
${AppStrings.returns}: ${current.returns.toStringAsFixed(2)} ${AppStrings.currencyEgp}

📅 ${AppStrings.reportDateLabel}
${_todayFormatted()}

$_divider

${AppStrings.whatsAppThanks}

${AppStrings.whatsAppFooterBrand}
''';
  }

  static String buildBalancesMessage({
    required String reportTitle,
    required CustomerBalancesSuccess state,
  }) {
    final buffer = StringBuffer()
      ..writeln(AppStrings.whatsAppGreeting)
      ..writeln()
      ..writeln(reportTitle)
      ..writeln()
      ..writeln(_divider)
      ..writeln('${AppStrings.customersCount}: ${state.customers.length}');

    if (state.totals != null) {
      buffer.writeln(
        '${AppStrings.balanceSum}: ${state.totals!.balanceSum.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      );
    }

    buffer
      ..writeln()
      ..writeln('📅 ${AppStrings.reportDateLabel}')
      ..writeln(_todayFormatted())
      ..writeln(_divider);

    final limit = state.customers.length > 25 ? 25 : state.customers.length;
    for (var i = 0; i < limit; i++) {
      final c = state.customers[i];
      buffer.writeln(
        '• ${c.name} — ${c.balance.toStringAsFixed(2)} ${AppStrings.currencyEgp}',
      );
    }
    if (state.customers.length > limit) {
      buffer.writeln('… +${state.customers.length - limit}');
    }

    buffer
      ..writeln()
      ..writeln(_divider)
      ..writeln()
      ..writeln(AppStrings.whatsAppThanks)
      ..writeln()
      ..writeln(AppStrings.whatsAppFooterBrand);
    return buffer.toString();
  }

  static String _todayFormatted() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    return '$day/$month/${now.year}';
  }

  static Future<void> _showPhoneInvalidDialog(BuildContext context) {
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
}

class _WhatsAppPhonePickerSheet extends StatefulWidget {
  const _WhatsAppPhonePickerSheet({required this.contacts});

  final List<({String name, String phone})> contacts;

  @override
  State<_WhatsAppPhonePickerSheet> createState() =>
      _WhatsAppPhonePickerSheetState();
}

class _WhatsAppPhonePickerSheetState extends State<_WhatsAppPhonePickerSheet> {
  late final TextEditingController _phoneController;
  String? _selectedPhone;

  @override
  void initState() {
    super.initState();
    _selectedPhone =
        widget.contacts.isNotEmpty ? widget.contacts.first.phone : null;
    _phoneController = TextEditingController(text: _selectedPhone ?? '');
  }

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
          if (widget.contacts.isNotEmpty) ...[
            Text(
              AppStrings.fromSystemNumbers,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 180),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: widget.contacts.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final contact = widget.contacts[index];
                  final selected = _selectedPhone == contact.phone;
                  return Material(
                    color: selected
                        ? AppColors.primaryLight
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      onTap: () {
                        setState(() {
                          _selectedPhone = contact.phone;
                          _phoneController.text = contact.phone;
                        });
                      },
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          children: [
                            Icon(
                              selected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    contact.name,
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: AppColors.primaryDark,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    contact.phone,
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: AppColors.secondaryText,
                                      fontSize: AppFontSize.sm,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: AppSpacing.lg),
          ],
          Text(
            AppStrings.orEnterAnotherNumber,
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
            onChanged: (value) {
              setState(() => _selectedPhone = value.trim());
            },
          ),
          SizedBox(height: AppSpacing.lg),
          CustomButtonWidget(
            title: AppStrings.sendViaWhatsApp,
            onPressed: () {
              final phone = _phoneController.text.trim();
              if (WhatsAppLauncher.normalizePhone(phone) == null) {
                CustomerReportShareHelper._showPhoneInvalidDialog(context);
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
