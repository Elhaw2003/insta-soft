import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_details_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_trial_balance_tile_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/shimmer/customer_balances_list_shimmer.dart';

class CustomerTrialBalanceScreen extends StatefulWidget {
  const CustomerTrialBalanceScreen({super.key});

  @override
  State<CustomerTrialBalanceScreen> createState() =>
      _CustomerTrialBalanceScreenState();
}

class _CustomerTrialBalanceScreenState
    extends State<CustomerTrialBalanceScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<CustomerBalancesCubit>().loadCustomerTrialBalance();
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
      context.read<CustomerBalancesCubit>().loadMoreTrialBalance();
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
          AppStrings.customerTrialBalanceTitle,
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
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerTrialBalanceSuccess ||
                  current is CustomerTrialBalanceEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  CustomerTrialBalanceSuccess s => s.period,
                  CustomerTrialBalanceEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  CustomerTrialBalanceSuccess s => s.dateFrom,
                  CustomerTrialBalanceEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  CustomerTrialBalanceSuccess s => s.dateTo,
                  CustomerTrialBalanceEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context
                        .read<CustomerBalancesCubit>()
                        .changeTrialBalancePeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context
                        .read<CustomerBalancesCubit>()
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
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerTrialBalanceLoading ||
                  current is CustomerTrialBalanceSuccess ||
                  current is CustomerTrialBalanceEmpty ||
                  current is CustomerTrialBalanceFailure,
              builder: (context, state) {
                if (state is CustomerTrialBalanceLoading ||
                    state is CustomerBalancesInitial) {
                  return const CustomerBalancesListShimmer(height: 2.8);
                }

                if (state is CustomerTrialBalanceFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerTrialBalance(),
                  );
                }

                if (state is CustomerTrialBalanceEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerTrialBalance(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noCustomersFound,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is CustomerTrialBalanceSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerTrialBalance(),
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

                        final item = state.items[index];
                        return CustomerTrialBalanceTileWidget(
                          item: item,
                          onProfilePressed: () {
                            context.push(
                              AppRoutes.customerDetails,
                              extra: CustomerDetailsArgs(
                                customerCode: item.code,
                              ),
                            );
                          },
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
