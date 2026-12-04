import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../theme/app_text_styles.dart';

/// Rounded pill text input with label, subtle shadow, and optional obscure toggle.
class RoundedInputField extends StatelessWidget {
  const RoundedInputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.showObscureToggle = false,
    this.onToggleObscure,
    this.validator,
    this.labelUppercase = false,
    this.borderRadius = AppDimensions.radiusInput,
    this.borderColor = AppColors.borderInput,
    this.readOnly = false,
    this.onChanged,
    this.externalError,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final bool showObscureToggle;
  final VoidCallback? onToggleObscure;
  final FormFieldValidator<String>? validator;
  final bool labelUppercase;
  final double borderRadius;
  final Color borderColor;
  final bool readOnly;
  final ValueChanged<String>? onChanged;
  final String? externalError;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          labelUppercase ? label.toUpperCase() : label,
          style: labelUppercase
              ? AppTextStyles.fieldLabel.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: const Color(0xFF45464D),
                )
              : AppTextStyles.fieldLabel,
        ),
        const SizedBox(height: 4),
        FormField<String>(
          initialValue: controller.text,
          validator: validator,
          builder: (fieldState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: AppDimensions.inputHeight,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(borderRadius),
                    border: Border.all(
                      color: fieldState.hasError || externalError != null
                          ? AppColors.errorRed
                          : borderColor,
                      width: 1,
                    ),
                    boxShadow: AppDimensions.inputShadow,
                  ),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          readOnly: readOnly,
                          keyboardType: keyboardType,
                          textInputAction: textInputAction,
                          obscureText: obscureText,
                          obscuringCharacter: '*',
                          style: AppTextStyles.fieldInput,
                          onChanged: (value) {
                            fieldState.didChange(value);
                            onChanged?.call(value);
                          },
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            hintText: hintText,
                            hintStyle: AppTextStyles.fieldHint,
                          ),
                        ),
                      ),
                      if (showObscureToggle)
                        GestureDetector(
                          onTap: onToggleObscure,
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: obscureText
                                ? SvgPicture.asset(
                                    AppAssets.eyeOff,
                                    width: 16,
                                    height: 16,
                                  )
                                : const Icon(
                                    Icons.visibility_outlined,
                                    size: 16,
                                    color: AppColors.textSubtle,
                                  ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (fieldState.hasError || externalError != null) ...[
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(
                      externalError ?? fieldState.errorText ?? '',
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
        ),
      ],
    );
  }
}
