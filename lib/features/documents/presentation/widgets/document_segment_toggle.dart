import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

/// Shared pill toggle for switching between My Documents and IRS Forms.
class DocumentSegmentToggle extends StatelessWidget {
  const DocumentSegmentToggle({
    super.key,
    required this.isIrsFormsSelected,
    required this.onSelectMyDocs,
    required this.onSelectIrsForms,
  });

  final bool isIrsFormsSelected;
  final VoidCallback onSelectMyDocs;
  final VoidCallback onSelectIrsForms;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: _PillSegment(
            label: 'My Documents',
            isActive: !isIrsFormsSelected,
            onTap: onSelectMyDocs,
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: _PillSegment(
            label: 'IRS Forms',
            isActive: isIrsFormsSelected,
            onTap: onSelectIrsForms,
          ),
        ),
      ],
    );
  }
}

class _PillSegment extends StatelessWidget {
  const _PillSegment({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: isActive ? AppColors.chipActiveDark : AppColors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isActive ? AppColors.chipActiveDark : AppColors.borderLight,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isActive ? AppColors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
