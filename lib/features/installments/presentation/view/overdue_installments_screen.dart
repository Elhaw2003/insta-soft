import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/presentation/cubit/installments_cubit.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_report_share_helper.dart';
import 'package:insta_soft_app/features/installments/presentation/view/widgets/overdue_installment_card.dart';
import 'package:insta_soft_app/features/installments/presentation/view/widgets/overdue_installments_list_shimmer.dart';
import 'package:insta_soft_app/features/installments/presentation/view/widgets/overdue_installments_summary.dart';

class OverdueInstallmentsScreen extends StatefulWidget {
  const OverdueInstallmentsScreen({super.key});

  @override
  State<OverdueInstallmentsScreen> createState() =>
      _OverdueInstallmentsScreenState();
}

class _OverdueInstallmentsScreenState extends State<OverdueInstallmentsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<InstallmentsCubit>().loadOverdueInstallments();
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
      context.read<InstallmentsCubit>().loadMoreOverdueInstallments();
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
          AppStrings.overdueInstallmentsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<InstallmentsCubit, InstallmentsState>(
            buildWhen: (previous, current) =>
                current is OverdueInstallmentsLoading ||
                current is OverdueInstallmentsSuccess ||
                current is OverdueInstallmentsEmpty ||
                current is OverdueInstallmentsFailure ||
                current is InstallmentsInitial,
            builder: (context, state) {
              final success = state is OverdueInstallmentsSuccess ? state : null;
              final canShare = success != null && success.installments.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => InstallmentsReportShareHelper.shareOverdueInstallments(
                          context: context,
                          state: success,
                        )
                    : null,
                icon: const Icon(Icons.share_outlined),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<InstallmentsCubit, InstallmentsState>(
        buildWhen: (previous, current) =>
            current is OverdueInstallmentsLoading ||
            current is OverdueInstallmentsSuccess ||
            current is OverdueInstallmentsEmpty ||
            current is OverdueInstallmentsFailure ||
            current is InstallmentsInitial,
        builder: (context, state) {
          if (state is OverdueInstallmentsLoading ||
              state is InstallmentsInitial) {
            return const OverdueInstallmentsListShimmer();
          }

          if (state is OverdueInstallmentsFailure) {
            return _ErrorView(
              message: state.message,
              onRetry: () => context
                  .read<InstallmentsCubit>()
                  .retryOverdueInstallments(),
            );
          }

          if (state is OverdueInstallmentsEmpty) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => context
                  .read<InstallmentsCubit>()
                  .retryOverdueInstallments(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppSpacing.xl),
                children: [
                  if (state.totals != null) ...[
                    OverdueInstallmentsSummary(totals: state.totals!),
                    SizedBox(height: AppSpacing.xxxl),
                  ] else
                    SizedBox(height: AppSpacing.massive),
                  Icon(
                    Icons.warning_amber_rounded,
                    size: AppIconSize.xxl * 1.6,
                    color: AppColors.secondaryText,
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Text(
                    AppStrings.noOverdueInstallments,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is OverdueInstallmentsSuccess) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => context
                  .read<InstallmentsCubit>()
                  .retryOverdueInstallments(),
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.md,
                      AppSpacing.lg,
                      AppSpacing.sm,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: state.totals == null
                          ? const SizedBox.shrink()
                          : OverdueInstallmentsSummary(totals: state.totals!),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    sliver: SliverList.separated(
                      itemCount:
                          state.installments.length +
                          (state.isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        if (index >= state.installments.length) {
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

                        return OverdueInstallmentCard(
                          installment: state.installments[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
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
            Icon(
              Icons.error_outline_rounded,
              size: AppIconSize.xxl * 1.4,
              color: AppColors.error,
            ),
            SizedBox(height: AppSpacing.lg),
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
