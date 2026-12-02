import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';

/// Displays the TaxRelief gpt. brand wordmark.
class TaxBrandLogo extends StatelessWidget {
  const TaxBrandLogo.splash({super.key, this.width = 334, this.height = 112})
    : _isCompactAuth = false;

  const TaxBrandLogo.welcome({super.key, this.width = 197, this.height = 66})
    : _isCompactAuth = false;

  const TaxBrandLogo.authHeader({super.key, this.width = 123, this.height = 41})
    : _isCompactAuth = true;

  final double width;
  final double height;
  final bool _isCompactAuth;

  @override
  Widget build(BuildContext context) {
    if (_isCompactAuth) {
      return SizedBox(
        width: width,
        height: height,
        child: Image.asset(AppAssets.logo, fit: BoxFit.fill),
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: -height * 1.0611,
              height: height * 2.9806,
              child: Image.asset(AppAssets.logoRaw, fit: BoxFit.fill),
            ),
          ],
        ),
      ),
    );
  }
}
