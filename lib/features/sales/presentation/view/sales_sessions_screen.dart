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
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';
import 'package:insta_soft_app/features/sales/presentation/view/helpers/sales_report_share_helper.dart';

class SalesSessionsScreen extends StatefulWidget {
  const SalesSessionsScreen({super.key});

  @override
  State<SalesSessionsScreen> createState() => _SalesSessionsScreenState();
}

class _SalesSessionsScreenState extends State<SalesSessionsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<SalesCubit>().loadSalesSessions();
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
      context.read<SalesCubit>().loadMoreSessions();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesCubit, SalesState>(
      buildWhen: (previous, current) =>
          current is SalesSessionsLoading ||
          current is SalesSessionsSuccess ||
          current is SalesSessionsEmpty ||
          current is SalesSessionsFailure ||
          current is SalesInitial,
      builder: (context, state) {
        final success = state is SalesSessionsSuccess ? state : null;
        final canShare = success != null && success.sessions.isNotEmpty;

        return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.salesShiftsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.share,
            onPressed: canShare
                ? () => SalesReportShareHelper.shareSalesSessionsReport(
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
            child: BlocBuilder<SalesCubit, SalesState>(
              buildWhen: (previous, current) =>
                  current is SalesSessionsSuccess ||
                  current is SalesSessionsEmpty,
              builder: (context, state) {
                final period = switch (state) {
                  SalesSessionsSuccess s => s.period,
                  SalesSessionsEmpty s => s.period,
                  _ => CustomerPeriodHelper.defaultPeriod,
                };
                final dateFrom = switch (state) {
                  SalesSessionsSuccess s => s.dateFrom,
                  SalesSessionsEmpty s => s.dateFrom,
                  _ => null,
                };
                final dateTo = switch (state) {
                  SalesSessionsSuccess s => s.dateTo,
                  SalesSessionsEmpty s => s.dateTo,
                  _ => null,
                };

                return CustomerPeriodSelectorWidget(
                  period: period,
                  dateFrom: dateFrom,
                  dateTo: dateTo,
                  onPeriodSelected: (value) {
                    context.read<SalesCubit>().changeSessionsPeriod(value);
                  },
                  onCustomRangeSelected: (from, to) {
                    context.read<SalesCubit>().changeSessionsDateRange(
                      dateFrom: from,
                      dateTo: to,
                    );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SalesCubit, SalesState>(
              buildWhen: (previous, current) =>
                  current is SalesSessionsLoading ||
                  current is SalesSessionsSuccess ||
                  current is SalesSessionsEmpty ||
                  current is SalesSessionsFailure,
              builder: (context, state) {
                if (state is SalesSessionsLoading || state is SalesInitial) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is SalesSessionsFailure) {
                  return _ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<SalesCubit>().retrySalesSessions(),
                  );
                }

                if (state is SalesSessionsEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<SalesCubit>().retrySalesSessions(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.25,
                        ),
                        Center(
                          child: Text(
                            AppStrings.noSalesSessions,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is SalesSessionsSuccess) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<SalesCubit>().retrySalesSessions(),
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
                          state.sessions.length + (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.sessions.length) {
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

                        return _SessionTile(
                          session: state.sessions[index],
                          onTap: () {
                            context.push(
                              AppRoutes.salesSessionDetail,
                              extra: state.sessions[index].sessionNum,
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
      },
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session, required this.onTap});

  final SalesSessionModel session;
  final VoidCallback onTap;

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
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      session.name,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '#${session.sessionNum}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                '${session.date}  •  ${session.timeIn} → ${session.timeOut}',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                '${AppStrings.sessionUser}: ${session.user}',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${AppStrings.total}: ${session.total.toStringAsFixed(2)}',
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '${AppStrings.sessionPay}: ${session.pay.toStringAsFixed(2)}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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
