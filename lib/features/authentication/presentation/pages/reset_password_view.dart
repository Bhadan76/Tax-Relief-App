import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../../../../core/widgets/rounded_input_field.dart';
import '../controllers/auth_controller.dart';
import '../widgets/password_changed_dialog.dart';

/// Reset password view.
class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  AuthController get _controller => Get.find<AuthController>();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.auth,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 20, 32, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackButton(),
              const SizedBox(height: 28),
              Text(
                AppStrings.accountRecoveryKicker,
                style: AppTextStyles.kicker,
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.resetPassword,
                style: AppTextStyles.recoveryHeadline,
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.resetPasswordSubtitle,
                style: AppTextStyles.bodyMuted.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 36),
              Obx(() {
                if (_controller.resetToken.value.isNotEmpty) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [
                    RoundedInputField(
                      label: AppStrings.password,
                      hintText: '*******',
                      controller: _currentPasswordController,
                      obscureText: _controller.obscureCurrentPassword.value,
                      showObscureToggle: true,
                      onToggleObscure:
                          _controller.obscureCurrentPassword.toggle,
                      validator: AppValidators.password,
                    ),
                    const SizedBox(height: 22),
                  ],
                );
              }),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.newPassword,
                  hintText: '*******',
                  controller: _newPasswordController,
                  obscureText: _controller.obscureNewPassword.value,
                  showObscureToggle: true,
                  onToggleObscure: _controller.obscureNewPassword.toggle,
                  validator: AppValidators.password,
                ),
              ),
              const SizedBox(height: 22),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.confirmPassword,
                  hintText: '*******',
                  controller: _confirmPasswordController,
                  obscureText: _controller.obscureResetConfirmPassword.value,
                  showObscureToggle: true,
                  textInputAction: TextInputAction.done,
                  onToggleObscure:
                      _controller.obscureResetConfirmPassword.toggle,
                  validator: (val) => AppValidators.confirmPassword(
                    val,
                    _newPasswordController.text,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => PrimaryPillButton(
                  label: AppStrings.saveChanges,
                  height: AppDimensions.buttonHeight,
                  isLoading: _controller.isLoading.value,
                  onPressed: () {
                    if (!(_formKey.currentState?.validate() ?? false)) return;
                    _controller.submitResetPassword(
                      currentPassword: _currentPasswordController.text,
                      newPassword: _newPasswordController.text,
                      onSuccess: () {
                        PasswordChangedDialog.show(
                          context,
                          onGoHome: _controller.goToHomepageFromReset,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
