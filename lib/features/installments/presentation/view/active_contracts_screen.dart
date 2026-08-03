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
import 'package:insta_soft_app/features/installments/presentation/view/widgets/active_contract_card.dart';

class ActiveContractsScreen extends StatefulWidget {
  const ActiveContractsScreen({super.key});

  @override
  State<ActiveContractsScreen> createState() => _ActiveContractsScreenState();
}

class _ActiveContractsScreenState extends State<ActiveContractsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<InstallmentsCubit>().loadActiveContracts();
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
      context.read<InstallmentsCubit>().loadMoreActiveContracts();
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
          AppStrings.activeContractsTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
        actions: [
          BlocBuilder<InstallmentsCubit, InstallmentsState>(
            buildWhen: (previous, current) =>
                current is ActiveContractsLoading ||
                current is ActiveContractsSuccess ||
                current is ActiveContractsEmpty ||
                current is ActiveContractsFailure ||
                current is InstallmentsInitial,
            builder: (context, state) {
              final success = state is ActiveContractsSuccess ? state : null;
              final canShare = success != null && success.contracts.isNotEmpty;
              return IconButton(
                tooltip: AppStrings.share,
                onPressed: canShare
                    ? () => InstallmentsReportShareHelper.shareActiveContracts(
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
            current is ActiveContractsLoading ||
            current is ActiveContractsSuccess ||
            current is ActiveContractsEmpty ||
            current is ActiveContractsFailure ||
            current is InstallmentsInitial,
        builder: (context, state) {
          if (state is ActiveContractsLoading || state is InstallmentsInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is ActiveContractsFailure) {
            return _ErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<InstallmentsCubit>().retryActiveContracts(),
            );
          }

          if (state is ActiveContractsEmpty) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () =>
                  context.read<InstallmentsCubit>().retryActiveContracts(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppSpacing.xl),
                children: [
                  SizedBox(height: AppSpacing.massive),
                  Icon(
                    Icons.description_outlined,
                    size: AppIconSize.xxl * 1.6,
                    color: AppColors.secondaryText,
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Text(
                    AppStrings.noActiveContracts,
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

          if (state is ActiveContractsSuccess) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () =>
                  context.read<InstallmentsCubit>().retryActiveContracts(),
              child: ListView.separated(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppSpacing.lg),
                itemCount:
                    state.contracts.length + (state.isLoadingMore ? 1 : 0),
                separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
                itemBuilder: (context, index) {
                  if (index >= state.contracts.length) {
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

                  return ActiveContractCard(contract: state.contracts[index]);
                },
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
