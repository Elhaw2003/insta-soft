import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_details_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_report_share_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_balance_tile_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_balances_search_field_widget.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/shimmer/customer_balances_list_shimmer.dart';

class CustomerBalancesScreen extends StatefulWidget {
  const CustomerBalancesScreen({
    super.key,
    required this.title,
    required this.onLoad,
  });

  final String title;
  final Future<void> Function(
    CustomerBalancesCubit cubit, {
    bool forceRefresh,
  })
  onLoad;

  @override
  State<CustomerBalancesScreen> createState() => _CustomerBalancesScreenState();
}

class _CustomerBalancesScreenState extends State<CustomerBalancesScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    widget.onLoad(context.read<CustomerBalancesCubit>());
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
      context.read<CustomerBalancesCubit>().loadMore();
    }
  }

  Future<void> _onSharePressed(CustomerBalancesSuccess state) async {
    await CustomerReportShareHelper.shareCustomerBalancesReport(
      context: context,
      reportTitle: widget.title,
      state: state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerBalancesCubit, CustomerBalancesState>(
      buildWhen: (previous, current) =>
          current is CustomerBalancesInitial ||
          current is CustomerBalancesLoading ||
          current is CustomerBalancesSuccess ||
          current is CustomerBalancesEmpty ||
          current is CustomerBalancesFailure,
      builder: (context, state) {
        final successState =
            state is CustomerBalancesSuccess ? state : null;
        final canShare =
            successState != null && successState.customers.isNotEmpty;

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
                child: CustomerBalancesSearchFieldWidget(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {});
                    context.read<CustomerBalancesCubit>().onSearchChanged(value);
                  },
                  onClear: () {
                    setState(() {});
                    context.read<CustomerBalancesCubit>().clearSearch();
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

  Widget _buildList(CustomerBalancesState state) {
    if (state is CustomerBalancesLoading ||
        state is CustomerBalancesInitial) {
      return const CustomerBalancesListShimmer();
    }

    if (state is CustomerBalancesFailure) {
      return _ErrorView(
        message: state.message,
        onRetry: () => widget.onLoad(
          context.read<CustomerBalancesCubit>(),
          forceRefresh: true,
        ),
      );
    }

    if (state is CustomerBalancesEmpty) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => widget.onLoad(
          context.read<CustomerBalancesCubit>(),
          forceRefresh: true,
        ),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.25),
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

    if (state is CustomerBalancesSuccess) {
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => widget.onLoad(
          context.read<CustomerBalancesCubit>(),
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
              state.customers.length +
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

            final customersStart = state.totals != null ? 1 : 0;
            final customerIndex = index - customersStart;

            if (customerIndex >= state.customers.length) {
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

            final customer = state.customers[customerIndex];
            return CustomerBalanceTileWidget(
              customer: customer,
              onProfilePressed: () {
                context.push(
                  AppRoutes.customerDetails,
                  extra: CustomerDetailsArgs(
                    customerCode: customer.code,
                    phone: customer.phone,
                  ),
                );
              },
              onSharePressed: () {
                CustomerReportShareHelper.shareSingleCustomerBalance(
                  context: context,
                  customer: customer,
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
              '${AppStrings.customersCount}: $count',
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
