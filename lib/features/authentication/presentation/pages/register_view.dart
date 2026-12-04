import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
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

/// Create Account view.
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  late final TapGestureRecognizer _loginTapRecognizer;

  AuthController get _controller => Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    _loginTapRecognizer = TapGestureRecognizer()
      ..onTap = () => Get.offNamed<void>(Routes.login);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _loginTapRecognizer.dispose();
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
              Text(AppStrings.getStartedKicker, style: AppTextStyles.kicker),
              const SizedBox(height: 6),
              Text(
                AppStrings.createAccountTitle,
                style: AppTextStyles.authHeadline,
              ),
              const SizedBox(height: 28),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.fullName,
                  hintText: AppStrings.enterYourFullName,
                  controller: _nameController,
                  validator: AppValidators.fullName,
                  externalError: _controller.registerNameError.value.isEmpty
                      ? null
                      : _controller.registerNameError.value,
                  onChanged: (_) => _controller.registerNameError.value = '',
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.emailAddress,
                  hintText: AppStrings.enterYourEmail,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.email,
                  externalError: _controller.registerEmailError.value.isEmpty
                      ? null
                      : _controller.registerEmailError.value,
                  onChanged: (_) => _controller.registerEmailError.value = '',
                ),
              ),
              const SizedBox(height: 16),
              _PhoneNumberRow(
                controller: _controller,
                phoneController: _phoneController,
              ),
              Obx(
                () => _controller.registerPhoneCodeError.value.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(left: 12, top: 4),
                        child: Text(
                          _controller.registerPhoneCodeError.value,
                          style: AppTextStyles.fieldLabel.copyWith(
                            fontSize: 11,
                            color: AppColors.errorRed,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.password,
                  hintText: '*******',
                  controller: _passwordController,
                  obscureText: _controller.obscureRegisterPassword.value,
                  showObscureToggle: true,
                  onToggleObscure: _controller.obscureRegisterPassword.toggle,
                  validator: AppValidators.password,
                  externalError: _controller.registerPasswordError.value.isEmpty
                      ? null
                      : _controller.registerPasswordError.value,
                  onChanged: (_) =>
                      _controller.registerPasswordError.value = '',
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => RoundedInputField(
                  label: AppStrings.confirmPassword,
                  hintText: '*******',
                  controller: _confirmPasswordController,
                  obscureText: _controller.obscureRegisterConfirmPassword.value,
                  showObscureToggle: true,
                  textInputAction: TextInputAction.done,
                  onToggleObscure:
                      _controller.obscureRegisterConfirmPassword.toggle,
                  validator: (val) => AppValidators.confirmPassword(
                    val,
                    _passwordController.text,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => PrimaryPillButton(
                  label: AppStrings.createAccount,
                  isLoading: _controller.isLoading.value,
                  onPressed: () {
                    if (!(_formKey.currentState?.validate() ?? false)) return;
                    _controller.submitRegister(
                      fullName: _nameController.text.trim(),
                      email: _emailController.text.trim(),
                      phoneNumber: _phoneController.text.trim(),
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
                        text: AppStrings.alreadyHaveAccount,
                        style: TextStyle(
                          color: AppColors.textBody,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: AppStrings.logInInline,
                        style: const TextStyle(
                          color: AppColors.primaryTeal,
                          fontWeight: FontWeight.w700,
                        ),
                        recognizer: _loginTapRecognizer,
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

class _PhoneNumberRow extends StatelessWidget {
  const _PhoneNumberRow({
    required this.controller,
    required this.phoneController,
  });

  final AuthController controller;
  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.phoneNumber, style: AppTextStyles.fieldLabel),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Container(
                width: 93,
                height: AppDimensions.inputHeight,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusInput,
                  ),
                  border: Border.all(color: AppColors.borderInput),
                  boxShadow: AppDimensions.inputShadow,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: controller.selectedCountryCode.value,
                    isExpanded: true,
                    icon: SvgPicture.asset(
                      AppAssets.chevronDown,
                      width: 12,
                      height: 7.4,
                    ),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF1C1B1B),
                    ),
                    items: controller.countryCodes
                        .map(
                          (code) => DropdownMenuItem<String>(
                            value: code,
                            child: Text(code),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) controller.setCountryCode(value);
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Obx(() {
                final serverError = controller.registerPhoneError.value;
                return FormField<String>(
                  initialValue: phoneController.text,
                  validator: AppValidators.phone,
                  builder: (fieldState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: AppDimensions.inputHeight,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusInput,
                            ),
                            border: Border.all(
                              color:
                                  fieldState.hasError || serverError.isNotEmpty
                                  ? AppColors.errorRed
                                  : AppColors.borderInput,
                            ),
                            boxShadow: AppDimensions.inputShadow,
                          ),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF1C1B1B),
                            ),
                            onChanged: (value) {
                              fieldState.didChange(value);
                              controller.registerPhoneError.value = '';
                            },
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: '82 555 1234',
                              hintStyle: AppTextStyles.fieldHint,
                            ),
                          ),
                        ),
                        if (fieldState.hasError || serverError.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              serverError.isNotEmpty
                                  ? serverError
                                  : fieldState.errorText ?? '',
                              style: AppTextStyles.fieldLabel.copyWith(
                                fontSize: 11,
                                color: AppColors.errorRed,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ],
    );
  }
}
