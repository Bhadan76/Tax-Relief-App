import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';

/// Gradient intensity presets across screens.
enum EtherealGradientStyle { welcome, auth, home }

/// Shared scaffold rendering the ethereal cloud backdrop, soft top cyan glow,
/// and system overlay configuration across TaxRelief screens.
class EtherealScaffold extends StatelessWidget {
  const EtherealScaffold({
    super.key,
    required this.body,
    this.gradientStyle = EtherealGradientStyle.auth,
    this.resizeToAvoidBottomInset = true,
    this.bottomOverlay,
  });

  final Widget body;
  final EtherealGradientStyle gradientStyle;
  final bool resizeToAvoidBottomInset;
  final Widget? bottomOverlay;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        body: Stack(
          fit: StackFit.expand,
          children: [
            _buildBackgroundLayer(),
            _buildTopCyanGlow(context),
            SafeArea(bottom: bottomOverlay == null, child: body),
            ?bottomOverlay,
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundLayer() {
    final Decoration overlayDecoration = switch (gradientStyle) {
      EtherealGradientStyle.welcome => BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.51),
      ),
      EtherealGradientStyle.auth => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.06, -1.0),
          end: Alignment(-0.06, 1.0),
          stops: [0.797, 0.987],
          colors: [Color(0xA8FFFFFF), AppColors.white],
        ),
      ),
      EtherealGradientStyle.home => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.449, 0.997],
          colors: [Color(0x8CFFFFFF), AppColors.white],
        ),
      ),
    };

    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppAssets.etherealBg,
            fit: BoxFit.cover,
            alignment: gradientStyle == EtherealGradientStyle.home
                ? Alignment.topCenter
                : Alignment.center,
          ),
          DecoratedBox(decoration: overlayDecoration),
        ],
      ),
    );
  }

  Widget _buildTopCyanGlow(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Positioned(
      top: -280,
      left: -width * 0.15,
      right: -width * 0.15,
      height: 430,
      child: IgnorePointer(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 110, sigmaY: 110),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryCyanGlow.withValues(alpha: 0.36),
            ),
          ),
        ),
      ),
    );
  }
}
