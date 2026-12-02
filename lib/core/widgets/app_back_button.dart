import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Circular 32x32 elevated back button.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      elevation: 4,
      shadowColor: const Color(0x14000000),
      child: InkWell(
        onTap: onTap ?? () => Get.back<void>(),
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: AppDimensions.backButtonSize,
          height: AppDimensions.backButtonSize,
          child: Center(
            child: Transform.rotate(
              angle: -135 * math.pi / 180,
              child: SvgPicture.asset(
                AppAssets.backArrow,
                width: 9.76,
                height: 9.76,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
