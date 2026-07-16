import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/login/data/models/login_request_model.dart';
import 'package:insta_soft_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:insta_soft_app/features/login/presentation/cubit/login_state.dart';
import 'package:insta_soft_app/features/login/presentation/view/widgets/login_footer_widget.dart';
import 'package:insta_soft_app/features/login/presentation/view/widgets/login_form_fields_widget.dart';
import 'package:insta_soft_app/features/login/presentation/view/widgets/login_header_widget.dart';
import 'package:insta_soft_app/features/login/presentation/view/widgets/login_actions_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _userNameFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  bool _obscurePassword = true;
  String? _loginErrorMessage;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    _userNameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await context.read<LoginCubit>().login(
      LoginRequestModel(
        userName: _userNameController.text.trim(),
        password: _passwordController.text.trim(),
      ),
    );
  }

  void _onForgotPasswordPressed() {
    // TODO: navigate to forgot password
  }

  void _onServicesPressed() {
    // TODO: navigate to services
  }

  Future<void> _callNumber(String phone) async {
    final normalized = phone.replaceAll(' ', '');
    final uri = Uri(scheme: 'tel', path: normalized);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          if (mounted) setState(() => _loginErrorMessage = state.message);
        }
        if (state is LoginSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "تم تسجيل الدخول بنجاح",
                style: AppTextStyles.subtitle.copyWith(color: AppColors.white),
              ),
              backgroundColor: AppColors.success,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LoginHeaderWidget(),
                    SizedBox(height: AppSpacing.xl),
                    LoginFormFieldsWidget(
                      userNameController: _userNameController,
                      passwordController: _passwordController,
                      userNameFocusNode: _userNameFocusNode,
                      passwordFocusNode: _passwordFocusNode,
                      obscurePassword: _obscurePassword,
                      onTogglePasswordVisibility: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                    SizedBox(height: AppSpacing.md),
                    if (_loginErrorMessage != null)
                      _LoginErrorContainer(message: _loginErrorMessage!),
                    if (_loginErrorMessage != null)
                      SizedBox(height: AppSpacing.sm),
                    LoginActionsWidget(
                      onLoginPressed: _onLoginPressed,
                      onForgotPasswordPressed: _onForgotPasswordPressed,
                      isLoading: state is LoginLoading,
                    ),
                    SizedBox(height: AppSpacing.xxxl),
                    LoginFooterWidget(
                      onServicesPressed: _onServicesPressed,
                      onSupportPressed: () =>
                          _callNumber(AppStrings.supportPhone),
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

class _LoginErrorContainer extends StatelessWidget {
  const _LoginErrorContainer({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.error),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Container(
            margin: EdgeInsets.only(top: AppSpacing.xs),
            width: AppSpacing.sm,
            height: AppSpacing.sm,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.error,
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
