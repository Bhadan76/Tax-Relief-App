import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../../../../core/widgets/rounded_input_field.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/auth_controller.dart';

/// Log In view.
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  late final TapGestureRecognizer _registerTapRecognizer;

  AuthController get _controller => Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    _registerTapRecognizer = TapGestureRecognizer()
      ..onTap = () => Get.offNamed<void>(Routes.register);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _registerTapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.auth,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.authHorizontalPadding,
          27,
          AppDimensions.authHorizontalPadding,
          32,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TaxBrandLogo.authHeader(),
              const SizedBox(height: 45),
              Text(AppStrings.welcomeBackKicker, style: AppTextStyles.kicker),
              const SizedBox(height: 6),
              Text(AppStrings.loginTitle, style: AppTextStyles.authHeadline),
              const SizedBox(height: 28),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.emailAddress,
                  hintText: AppStrings.enterYourEmail,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.email,
                  externalError: _controller.loginEmailError.value.isEmpty
                      ? null
                      : _controller.loginEmailError.value,
                  onChanged: (_) => _controller.loginEmailError.value = '',
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.password,
                  hintText: '*******',
                  controller: _passwordController,
                  obscureText: _controller.obscureLoginPassword.value,
                  showObscureToggle: true,
                  textInputAction: TextInputAction.done,
                  borderRadius: 37,
                  onToggleObscure: _controller.obscureLoginPassword.toggle,
                  validator: AppValidators.loginPassword,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Get.toNamed<void>(Routes.forgotPassword),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      AppStrings.forgotPassword,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.linkBlue,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => PrimaryPillButton(
                  label: AppStrings.logIn,
                  isLoading: _controller.isLoading.value,
                  onPressed: () {
                    if (!(_formKey.currentState?.validate() ?? false)) return;
                    _controller.submitLogin(
                      email: _emailController.text.trim(),
                      password: _passwordController.text,
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      letterSpacing: -0.14,
                    ),
                    children: [
                      const TextSpan(
                        text: AppStrings.dontHaveAccount,
                        style: TextStyle(
                          color: AppColors.textBody,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: AppStrings.register,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: _registerTapRecognizer,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
