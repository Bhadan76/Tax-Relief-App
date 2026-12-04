import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../../../../core/widgets/rounded_input_field.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/profile_controller.dart';

/// Edit Profile form.
class EditProfileView extends GetView<ProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.auth,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
        child: Column(
          children: [
            const Row(
              children: [
                AppBackButton(),
                Spacer(),
                TaxBrandLogo.authHeader(),
                Spacer(),
                SizedBox(width: 32),
              ],
            ),
            const SizedBox(height: 22),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFCD34D),
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: Obx(() {
                    final path = controller.selectedAvatarPath.value;
                    if (path == null) {
                      return Center(
                        child: SvgPicture.asset(
                          AppAssets.avatarIllustratedFace,
                          width: 56,
                          height: 56,
                        ),
                      );
                    }
                    return ClipOval(
                      child: Image.file(
                        File(path),
                        width: 82,
                        height: 82,
                        fit: BoxFit.cover,
                      ),
                    );
                  }),
                ),
                Positioned(
                  right: -2,
                  bottom: 0,
                  child: GestureDetector(
                    onTap: controller.pickAvatar,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        boxShadow: AppDimensions.cardShadow,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.cameraIcon,
                          width: 14,
                          height: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Obx(
              () => Text(
                controller.profile.value.fullName,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Obx(
              () => Text(
                controller.profile.value.email,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            const SizedBox(height: 28),
            RoundedInputField(
              label: 'Full Name',
              hintText: 'Enter Your Full Name',
              controller: controller.fullNameController,
            ),
            const SizedBox(height: 16),
            RoundedInputField(
              label: 'Email Address',
              hintText: 'Enter Your Email',
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              readOnly: true,
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Phone number', style: AppTextStyles.fieldLabel),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Obx(
                  () => Container(
                    height: AppDimensions.inputHeight,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusInput,
                      ),
                      border: Border.all(color: AppColors.borderInput),
                      boxShadow: AppDimensions.inputShadow,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.phoneCode.value,
                        icon: SvgPicture.asset(
                          AppAssets.chevronDown,
                          width: 12,
                          height: 12,
                        ),
                        style: AppTextStyles.fieldInput,
                        items: ProfileController.availablePhoneCodes
                            .map(
                              (code) => DropdownMenuItem<String>(
                                value: code,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: Text(code),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: controller.selectPhoneCode,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: AppDimensions.inputHeight,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusInput,
                      ),
                      border: Border.all(color: AppColors.borderInput),
                      boxShadow: AppDimensions.inputShadow,
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      style: AppTextStyles.fieldInput,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: '82 555 1234',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            PrimaryPillButton(
              label: 'Save Changes',
              backgroundColor: AppColors.buttonDarkAlt,
              onPressed: controller.saveProfileChanges,
            ),
          ],
        ),
      ),
    );
  }
}
