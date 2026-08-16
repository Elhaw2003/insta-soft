import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_report_share_helper.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/shimmer/supplier_balances_list_shimmer.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/supplier_balance_tile_widget.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/supplier_balances_search_field_widget.dart';

class SupplierBalancesScreen extends StatefulWidget {
  const SupplierBalancesScreen({
    super.key,
    required this.title,
    required this.onLoad,
  });

  final String title;
  final Future<void> Function(
    SupplierBalancesCubit cubit, {
    bool forceRefresh,
  })
  onLoad;

  @override
  State<SupplierBalancesScreen> createState() => _SupplierBalancesScreenState();
}

class _SupplierBalancesScreenState extends State<SupplierBalancesScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    widget.onLoad(context.read<SupplierBalancesCubit>());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<SupplierBalancesCubit>().loadMore();
    }
  }

  Future<void> _onSharePressed(SupplierBalancesSuccess state) async {
    await SupplierReportShareHelper.shareSupplierBalancesReport(
      context: context,
      reportTitle: widget.title,
      state: state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
      buildWhen: (previous, current) =>
          current is SupplierBalancesInitial ||
          current is SupplierBalancesLoading ||
          current is SupplierBalancesSuccess ||
          current is SupplierBalancesEmpty ||
          current is SupplierBalancesFailure,
      builder: (context, state) {
        final successState =
            state is SupplierBalancesSuccess ? state : null;
        final canShare =
            successState != null && successState.suppliers.isNotEmpty;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            foregroundColor: AppColors.primaryDark,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              widget.title,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xl,
              ),
            ),
            actions: [
              IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => _onSharePressed(successState)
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
                child: SupplierBalancesSearchFieldWidget(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {});
                    context
                        .read<SupplierBalancesCubit>()
                        .onSearchChanged(value);
                  },
                  onClear: () {
                    setState(() {});
                    context.read<SupplierBalancesCubit>().clearSearch();
                  },
                ),
              ),
              Expanded(child: _buildList(state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildList(SupplierBalancesState state) {
    if (state is SupplierBalancesLoading || state is SupplierBalancesInitial) {
      return const SupplierBalancesListShimmer();
    }

    if (state is SupplierBalancesFailure) {
      return _ErrorView(
        message: state.message,
        onRetry: () => widget.onLoad(
          context.read<SupplierBalancesCubit>(),
          forceRefresh: true,
        ),
      );
    }

    if (state is SupplierBalancesEmpty) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => widget.onLoad(
          context.read<SupplierBalancesCubit>(),
          forceRefresh: true,
        ),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.25),
            Center(
              child: Text(
                AppStrings.noSuppliersFound,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (state is SupplierBalancesSuccess) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => widget.onLoad(
          context.read<SupplierBalancesCubit>(),
          forceRefresh: true,
        ),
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
              state.suppliers.length +
              (state.isLoadingMore ? 1 : 0) +
              (state.totals != null ? 1 : 0),
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
          itemBuilder: (context, index) {
            if (state.totals != null && index == 0) {
              return _TotalsHeader(
                count: state.totals!.count,
                balanceSum: state.totals!.balanceSum,
              );
            }

            final suppliersStart = state.totals != null ? 1 : 0;
            final supplierIndex = index - suppliersStart;

            if (supplierIndex >= state.suppliers.length) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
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

            final supplier = state.suppliers[supplierIndex];
            return SupplierBalanceTileWidget(
              supplier: supplier,
              onSharePressed: () {
                SupplierReportShareHelper.shareSingleSupplierBalance(
                  context: context,
                  supplier: supplier,
                );
              },
            );
          },
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _TotalsHeader extends StatelessWidget {
  const _TotalsHeader({required this.count, required this.balanceSum});

  final int count;
  final num balanceSum;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${AppStrings.suppliersCount}: $count',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            '${AppStrings.balanceSum}: ${balanceSum.toStringAsFixed(2)}',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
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
