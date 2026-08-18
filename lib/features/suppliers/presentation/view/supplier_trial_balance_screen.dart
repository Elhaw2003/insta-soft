import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/shimmer/supplier_balances_list_shimmer.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/widgets/supplier_trial_balance_tile_widget.dart';

class SupplierTrialBalanceScreen extends StatefulWidget {
  const SupplierTrialBalanceScreen({super.key});

  @override
  State<SupplierTrialBalanceScreen> createState() =>
      _SupplierTrialBalanceScreenState();
}

class _SupplierTrialBalanceScreenState
    extends State<SupplierTrialBalanceScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<SupplierBalancesCubit>().loadSupplierTrialBalance();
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
      context.read<SupplierBalancesCubit>().loadMoreTrialBalance();
    }
  }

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
          AppStrings.supplierTrialBalanceTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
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
            child: BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
              buildWhen: (previous, current) =>
                  current is SupplierTrialBalanceSuccess ||
                  current is SupplierTrialBalanceEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  SupplierTrialBalanceSuccess s => s.period,
                  SupplierTrialBalanceEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  SupplierTrialBalanceSuccess s => s.dateFrom,
                  SupplierTrialBalanceEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  SupplierTrialBalanceSuccess s => s.dateTo,
                  SupplierTrialBalanceEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeTrialBalancePeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<SupplierBalancesCubit>()
                        .changeTrialBalanceDateRange(
                          dateFrom: from,
                          dateTo: to,
                        );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SupplierBalancesCubit, SupplierBalancesState>(
              buildWhen: (previous, current) =>
                  current is SupplierTrialBalanceLoading ||
                  current is SupplierTrialBalanceSuccess ||
                  current is SupplierTrialBalanceEmpty ||
                  current is SupplierTrialBalanceFailure,
              builder: (context, state) {
                if (state is SupplierTrialBalanceLoading ||
                    state is SupplierBalancesInitial) {
                  return const SupplierBalancesListShimmer(height: 2.8);
                }

                if (state is SupplierTrialBalanceFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierTrialBalance(),
                  );
                }

                if (state is SupplierTrialBalanceEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierTrialBalance(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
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

                if (state is SupplierTrialBalanceSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<SupplierBalancesCubit>()
                        .retrySupplierTrialBalance(),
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
                          state.items.length + (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.items.length) {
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

                        return SupplierTrialBalanceTileWidget(
                          item: state.items[index],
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
