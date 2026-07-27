import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:insta_soft_app/features/auth/presentation/cubit/auth_state.dart';

class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          current is AuthLogoutSuccess || current is AuthLogoutFailure,
      listener: (context, state) {
        if (state is AuthLogoutSuccess) {
          Navigator.of(context).pop();
          context.go(AppRoutes.login);
        }
        if (state is AuthLogoutFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      buildWhen: (previous, current) =>
          current is AuthLogoutLoading ||
          current is AuthLogoutFailure ||
          current is AuthLogoutSuccess ||
          current is AuthInitial,
      builder: (context, state) {
        final isLoading = state is AuthLogoutLoading;

        return PopScope(
          canPop: !isLoading,
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                padding: EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.xxl),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFFF3FAFF),
                      Color(0xFFFFF5F5),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryDark.withValues(alpha: 0.14),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.error.withValues(alpha: 0.18),
                            AppColors.primary.withValues(alpha: 0.16),
                          ],
                        ),
                      ),
                      child: Icon(
                        Icons.logout_rounded,
                        size: AppIconSize.xl,
                        color: AppColors.error,
                      ),
                    ),
                    SizedBox(height: AppSpacing.lg),
                    Text(
                      AppStrings.logoutConfirmationTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    Text(
                      AppStrings.logoutConfirmationMessage,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xxl),
                    Row(
                      children: [
                        Expanded(
                          child: _DialogActionButton(
                            label: AppStrings.cancel,
                            onPressed: isLoading
                                ? null
                                : () => Navigator.of(context).pop(),
                            backgroundColor: AppColors.primaryLight,
                            foregroundColor: AppColors.primaryDark,
                          ),
                        ),
                        SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: _DialogActionButton(
                            label: AppStrings.confirm,
                            isLoading: isLoading,
                            onPressed: isLoading
                                ? null
                                : () => context.read<AuthCubit>().logout(),
                            backgroundColor: AppColors.error,
                            foregroundColor: AppColors.white,
                            icon: Icons.logout_rounded,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DialogActionButton extends StatefulWidget {
  const _DialogActionButton({
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData? icon;
  final bool isLoading;

  @override
  State<_DialogActionButton> createState() => _DialogActionButtonState();
}

class _DialogActionButtonState extends State<_DialogActionButton> {
  bool _pressed = false;

  Future<void> _handleTap() async {
    if (widget.onPressed == null || widget.isLoading) return;

    setState(() => _pressed = true);
    await Future<void>.delayed(const Duration(milliseconds: 90));
    if (!mounted) return;
    setState(() => _pressed = false);
    await Future<void>.delayed(const Duration(milliseconds: 40));
    if (!mounted) return;
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.93 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Material(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        elevation: _pressed ? 0 : 1,
        shadowColor: widget.backgroundColor.withValues(alpha: 0.35),
        child: InkWell(
          onTap: widget.onPressed == null || widget.isLoading
              ? null
              : _handleTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.sm,
            ),
            child: widget.isLoading
                ? Center(
                    child: SizedBox(
                      width: AppIconSize.md,
                      height: AppIconSize.md,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: widget.foregroundColor,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.icon != null) ...[
                        Icon(
                          widget.icon,
                          size: AppIconSize.sm,
                          color: widget.foregroundColor,
                        ),
                        SizedBox(width: AppSpacing.xs),
                      ],
                      Flexible(
                        child: Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.subtitle.copyWith(
                            color: widget.foregroundColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
