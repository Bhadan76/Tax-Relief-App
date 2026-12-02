import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

/// Shared key-value metadata row reused in Sending Fax, Fax Sent, Failed, and Details.
class FaxMetadataRow extends StatelessWidget {
  const FaxMetadataRow({
    super.key,
    required this.label,
    required this.value,
    this.iconAsset,
    this.stackedLabel = false,
  });

  final String label;
  final String value;
  final String? iconAsset;
  final bool stackedLabel;

  @override
  Widget build(BuildContext context) {
    if (stackedLabel) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.manrope(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
              color: AppColors.textSubtle,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          if (iconAsset != null) ...[
            SvgPicture.asset(iconAsset!, width: 15, height: 15),
            const SizedBox(width: 10),
          ],
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
