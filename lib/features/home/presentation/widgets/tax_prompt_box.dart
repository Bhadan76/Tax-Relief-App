import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Hero AI prompt section with pill search bar and quick-suggestion chips.
class TaxPromptBox extends StatefulWidget {
  const TaxPromptBox({
    super.key,
    required this.suggestions,
    required this.onSubmit,
    required this.onMoreTap,
    this.controller,
  });

  final TextEditingController? controller;
  final List<String> suggestions;
  final ValueChanged<String?> onSubmit;
  final VoidCallback onMoreTap;

  @override
  State<TaxPromptBox> createState() => _TaxPromptBoxState();
}

class _TaxPromptBoxState extends State<TaxPromptBox> {
  TextEditingController? _ownedController;

  TextEditingController get _controller =>
      widget.controller ?? (_ownedController ??= TextEditingController());

  @override
  void dispose() {
    _ownedController?.dispose();
    super.dispose();
  }

  void _submitCurrentText() {
    widget.onSubmit(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.whatsOnYourMind,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.55,
            color: const Color(0xFF3E3E3E),
          ),
        ),
        const SizedBox(height: 5),
        Text(AppStrings.askTaxQuestion, style: AppTextStyles.heroTitle),
        const SizedBox(height: 6),
        Text(
          AppStrings.askTaxSubtitle,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14.5,
            color: const Color(0xFF737373),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(color: AppColors.borderLight),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              InkWell(
                onTap: _submitCurrentText,
                customBorder: const CircleBorder(),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: SvgPicture.asset(
                    AppAssets.plus,
                    width: 16,
                    height: 16,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _submitCurrentText(),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: AppStrings.askForAnything,
                    hintStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: const Color(0xFF525252),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: _submitCurrentText,
                customBorder: const CircleBorder(),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: SvgPicture.asset(AppAssets.mic, width: 20, height: 20),
                ),
              ),
              const SizedBox(width: 6),
              Material(
                color: AppColors.textPrimary,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: _submitCurrentText,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 32,
                    height: 32,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.send,
                        width: 14,
                        height: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 13),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _SuggestionChip(
                emoji: '🔍',
                label: widget.suggestions.isNotEmpty
                    ? widget.suggestions[0]
                    : 'How can I reduce my income tax?',
                onTap: () {
                  final text = widget.suggestions.isNotEmpty
                      ? widget.suggestions[0]
                      : 'How can I reduce my income tax?';
                  _controller.text = text;
                  widget.onSubmit(text);
                },
              ),
              const SizedBox(width: 8),
              _SuggestionChip(
                emoji: '✨',
                label: widget.suggestions.length > 1
                    ? widget.suggestions[1]
                    : 'Tax deduction?',
                onTap: () {
                  final text = widget.suggestions.length > 1
                      ? widget.suggestions[1]
                      : 'Tax deduction?';
                  _controller.text = text;
                  widget.onSubmit(text);
                },
              ),
              const SizedBox(width: 8),
              Material(
                color: AppColors.moreButtonDark,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: widget.onMoreTap,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 26,
                    height: 26,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.moreDots,
                        width: 10.5,
                        height: 10.5,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({
    required this.emoji,
    required this.label,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.6)),
        boxShadow: AppDimensions.chipShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 13)),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textChip,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
