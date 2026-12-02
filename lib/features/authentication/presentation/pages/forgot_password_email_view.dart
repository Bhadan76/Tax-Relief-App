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

/// Account recovery email entry screen.
class ForgotPasswordEmailView extends StatefulWidget {
  const ForgotPasswordEmailView({super.key});

  @override
  State<ForgotPasswordEmailView> createState() =>
      _ForgotPasswordEmailViewState();
}

class _ForgotPasswordEmailViewState extends State<ForgotPasswordEmailView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;

  AuthController get _controller => Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(
      text: _controller.recoveryEmail.value,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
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
                AppStrings.emailSentTitle,
                style: AppTextStyles.recoveryHeadline,
              ),
              const SizedBox(height: 4),
              Text(
                'A magic code to reset your password will be sent to your email.',
                style: AppTextStyles.bodyMuted.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 36),
              RoundedInputField(
                label: AppStrings.emailAddress,
                hintText: AppStrings.enterYourEmail,
                labelUppercase: true,
                borderColor: const Color(0x26A47547),
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                validator: AppValidators.email,
              ),
              const SizedBox(height: 28),
              Obx(
                () => PrimaryPillButton(
                  label: AppStrings.sendCode,
                  height: AppDimensions.buttonHeight,
                  isLoading: _controller.isLoading.value,
                  onPressed: () {
                    if (!(_formKey.currentState?.validate() ?? false)) return;
                    _controller.sendRecoveryEmail(
                      email: _emailController.text.trim(),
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
