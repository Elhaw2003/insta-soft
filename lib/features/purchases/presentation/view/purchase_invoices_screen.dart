import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/helpers/purchases_report_share_helper.dart';

class PurchaseInvoicesScreen extends StatefulWidget {
  const PurchaseInvoicesScreen({super.key});

  @override
  State<PurchaseInvoicesScreen> createState() => _PurchaseInvoicesScreenState();
}

class _PurchaseInvoicesScreenState extends State<PurchaseInvoicesScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<PurchasesCubit>().loadPurchaseInvoices();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<PurchasesCubit>().loadMoreInvoices();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PurchasesCubit, PurchasesState>(
      buildWhen: (previous, current) =>
          current is PurchaseInvoicesLoading ||
          current is PurchaseInvoicesSuccess ||
          current is PurchaseInvoicesEmpty ||
          current is PurchaseInvoicesFailure ||
          current is PurchasesInitial,
      builder: (context, state) {
        final success = state is PurchaseInvoicesSuccess ? state : null;
        final canShare = success != null && success.invoices.isNotEmpty;

        return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.purchaseInvoicesTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => PurchasesReportShareHelper.sharePurchaseInvoicesReport(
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
            child: BlocBuilder<PurchasesCubit, PurchasesState>(
              buildWhen: (previous, current) =>
                  current is PurchaseInvoicesSuccess ||
                  current is PurchaseInvoicesEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  PurchaseInvoicesSuccess s => s.period,
                  PurchaseInvoicesEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  PurchaseInvoicesSuccess s => s.dateFrom,
                  PurchaseInvoicesEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  PurchaseInvoicesSuccess s => s.dateTo,
                  PurchaseInvoicesEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context.read<PurchasesCubit>().changeInvoicesPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context.read<PurchasesCubit>().changeInvoicesDateRange(
                      dateFrom: from,
                      dateTo: to,
                    );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<PurchasesCubit, PurchasesState>(
              buildWhen: (previous, current) =>
                  current is PurchaseInvoicesLoading ||
                  current is PurchaseInvoicesSuccess ||
                  current is PurchaseInvoicesEmpty ||
                  current is PurchaseInvoicesFailure,
              builder: (context, state) {
                if (state is PurchaseInvoicesLoading ||
                    state is PurchasesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is PurchaseInvoicesFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<PurchasesCubit>().retryPurchaseInvoices(),
                  );
                }

                if (state is PurchaseInvoicesEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<PurchasesCubit>()
                        .retryPurchaseInvoices(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(AppSpacing.lg),
                      children: [
                        if (state.totals != null) ...[
                          _TotalsHeader(totals: state.totals!),
                          SizedBox(height: AppSpacing.xl),
                        ],
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.2,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noPurchaseInvoices,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is PurchaseInvoicesSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<PurchasesCubit>()
                        .retryPurchaseInvoices(),
                    child: ListView.separated(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      itemCount:
                          state.invoices.length +
                          (state.totals != null ? 1 : 0) +
                          (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (state.totals != null && index == 0) {
                          return _TotalsHeader(totals: state.totals!);
                        }

                        final start = state.totals != null ? 1 : 0;
                        final invoiceIndex = index - start;

                        if (invoiceIndex >= state.invoices.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: AppSpacing.md,
                            ),
                            child: Center(
                              child: SizedBox(
                                width: AppSpacing.xxl,
                                height: AppSpacing.xxl,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          );
                        }

                        return _InvoiceTile(
                          invoice: state.invoices[invoiceIndex],
                        );
                      },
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

class _TotalsHeader extends StatelessWidget {
  const _TotalsHeader({required this.totals});

  final PurchaseInvoicesTotalsModel totals;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          _TotalsRow(
            label: AppStrings.beforeTotal,
            value: totals.beforeTotal.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.discount,
            value: totals.discount.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.tax,
            value: totals.tax.toStringAsFixed(2),
          ),
          SizedBox(height: AppSpacing.sm),
          _TotalsRow(
            label: AppStrings.total,
            value: totals.total.toStringAsFixed(2),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({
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
              color: AppColors.primaryDark,
              fontWeight: emphasized ? FontWeight.w700 : FontWeight.w600,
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

class _InvoiceTile extends StatelessWidget {
  const _InvoiceTile({required this.invoice});

  final PurchaseInvoiceModel invoice;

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
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          childrenPadding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.secondaryText,
          title: Text(
            '${AppStrings.invoiceNumber}: ${invoice.invoiceNumber}',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${invoice.accountName}  •  ${invoice.date}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(
              label: AppStrings.beforeTotal,
              value: invoice.beforeTotal.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.discount,
              value: invoice.discount.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.tax,
              value: invoice.tax.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.total,
              value: invoice.total.toStringAsFixed(2),
              valueColor: AppColors.primaryDark,
            ),
            if (invoice.items.isNotEmpty) ...[
              SizedBox(height: AppSpacing.md),
              _ShowItemsButton(
                itemsCount: invoice.items.length,
                onPressed: () => _showInvoiceItemsSheet(context, invoice),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

void _showInvoiceItemsSheet(
  BuildContext context,
  PurchaseInvoiceModel invoice,
) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.35,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.xl),
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: AppSpacing.sm),
                Container(
                  width: AppSpacing.xxxl,
                  height: AppSpacing.xs,
                  decoration: BoxDecoration(
                    color: AppColors.greyLight,
                    borderRadius: BorderRadius.circular(AppRadius.circle),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${AppStrings.invoiceNumber}: ${invoice.invoiceNumber}',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.primaryDark,
                          fontSize: AppFontSize.lg,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Text(
                        '${AppStrings.showInvoiceItems} (${invoice.items.length})',
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: AppColors.greyLight),
                Expanded(
                  child: invoice.items.isEmpty
                      ? Center(
                          child: Text(
                            AppStrings.noInvoiceItems,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        )
                      : ListView.separated(
                          controller: scrollController,
                          padding: EdgeInsets.all(AppSpacing.lg),
                          itemCount: invoice.items.length,
                          separatorBuilder: (_, _) =>
                              SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, index) {
                            return _InvoiceItemCard(
                              item: invoice.items[index],
                              index: index + 1,
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _ShowItemsButton extends StatelessWidget {
  const _ShowItemsButton({
    required this.itemsCount,
    required this.onPressed,
  });

  final int itemsCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryLight,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: AppFontSize.lg,
                color: AppColors.primary,
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  AppStrings.showInvoiceItems,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.circle),
                ),
                child: Text(
                  '$itemsCount',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: AppFontSize.sm,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.xs),
              Icon(
                Icons.keyboard_arrow_up_rounded,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InvoiceItemCard extends StatelessWidget {
  const _InvoiceItemCard({required this.item, required this.index});

  final PurchaseInvoiceItemModel item;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.greyLight.withValues(alpha: 0.7),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppSpacing.xl,
                height: AppSpacing.xl,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Text(
                  '$index',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  item.name,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _ItemMetric(
                  label: AppStrings.qty,
                  value: item.qty.toStringAsFixed(2),
                ),
              ),
              Expanded(
                child: _ItemMetric(
                  label: AppStrings.price,
                  value: item.price.toStringAsFixed(2),
                ),
              ),
              Expanded(
                child: _ItemMetric(
                  label: AppStrings.total,
                  value: item.lineTotal.toStringAsFixed(2),
                  emphasized: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ItemMetric extends StatelessWidget {
  const _ItemMetric({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.subtitle.copyWith(
            color: emphasized ? AppColors.primaryDark : AppColors.primaryText,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.subtitle.copyWith(
              color: valueColor ?? AppColors.primaryText,
              fontWeight: FontWeight.w600,
            ),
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
