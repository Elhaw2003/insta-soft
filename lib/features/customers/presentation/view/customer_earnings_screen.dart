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
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_earning_tile_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_earnings_sort_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/shimmer/customer_balances_list_shimmer.dart';

class CustomerEarningsScreen extends StatefulWidget {
  const CustomerEarningsScreen({super.key});

  @override
  State<CustomerEarningsScreen> createState() => _CustomerEarningsScreenState();
}

class _CustomerEarningsScreenState extends State<CustomerEarningsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<CustomerBalancesCubit>().loadCustomerEarnings();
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
      context.read<CustomerBalancesCubit>().loadMoreEarnings();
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
          AppStrings.customerEarningsTitle,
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
                  current is CustomerEarningsSuccess ||
                  current is CustomerEarningsEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  CustomerEarningsSuccess s => s.period,
                  CustomerEarningsEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  CustomerEarningsSuccess s => s.dateFrom,
                  CustomerEarningsEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  CustomerEarningsSuccess s => s.dateTo,
                  CustomerEarningsEmpty s => s.dateTo,
                  _ => null,
                };
                final sort = switch (state) {
                  CustomerEarningsSuccess s => s.sort,
                  CustomerEarningsEmpty s => s.sort,
                  _ => CustomerBalancesCubit.defaultEarningsSort,
                };

                return Column(
                  children: [
                    CustomerPeriodSelectorWidget(
                      period: period,
                      dateFrom: dateFrom,
                      dateTo: dateTo,
                      onPeriodSelected: (value) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeEarningsPeriod(value);
                      },
                      onCustomRangeSelected: (from, to) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeEarningsDateRange(
                              dateFrom: from,
                              dateTo: to,
                            );
                      },
                    ),
                    SizedBox(height: AppSpacing.sm),
                    CustomerEarningsSortWidget(
                      sort: sort,
                      onSortChanged: (value) {
                        context
                            .read<CustomerBalancesCubit>()
                            .changeEarningsSort(value);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
              buildWhen: (previous, current) =>
                  current is CustomerEarningsLoading ||
                  current is CustomerEarningsSuccess ||
                  current is CustomerEarningsEmpty ||
                  current is CustomerEarningsFailure,
              builder: (context, state) {
                if (state is CustomerEarningsLoading ||
                    state is CustomerBalancesInitial) {
                  return const CustomerBalancesListShimmer();
                }

                if (state is CustomerEarningsFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerEarnings(),
                  );
                }

                if (state is CustomerEarningsEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerEarnings(),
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

                if (state is CustomerEarningsSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => context
                        .read<CustomerBalancesCubit>()
                        .retryCustomerEarnings(),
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
                          state.earnings.length +
                          (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.earnings.length) {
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

                        final earning = state.earnings[index];
                        return CustomerEarningTileWidget(
                          earning: earning,
                          onProfilePressed: () {
                            context.push(
                              AppRoutes.customerDetails,
                              extra: CustomerDetailsArgs(
                                customerCode: earning.code,
                                phone: earning.phone,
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
