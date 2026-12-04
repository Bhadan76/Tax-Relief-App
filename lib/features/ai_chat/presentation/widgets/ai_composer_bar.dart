import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';

/// Dark floating AI chat prompt composer.
class AiComposerBar extends StatefulWidget {
  const AiComposerBar({
    super.key,
    required this.onCreditBadgeTap,
    this.controller,
    this.onSend,
    this.onSendText,
    this.onAttach,
    this.attachmentLabel,
    this.onClearAttachment,
    this.creditBadgeText = '1 Credit/Message',
  });

  final TextEditingController? controller;
  final VoidCallback? onSend;
  final Future<void> Function(String text)? onSendText;
  final VoidCallback? onAttach;
  final String? attachmentLabel;
  final VoidCallback? onClearAttachment;
  final VoidCallback onCreditBadgeTap;
  final String creditBadgeText;

  @override
  State<AiComposerBar> createState() => _AiComposerBarState();
}

class _AiComposerBarState extends State<AiComposerBar> {
  TextEditingController? _ownedController;

  TextEditingController get _controller =>
      widget.controller ?? (_ownedController ??= TextEditingController());

  @override
  void dispose() {
    _ownedController?.dispose();
    super.dispose();
  }

  Future<void> _handleSend() async {
    if (widget.onSendText != null) {
      final text = _controller.text.trim();
      if (text.isEmpty) return;
      await widget.onSendText!(text);
      _controller.clear();
      return;
    }
    widget.onSend?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF181A1F),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x28000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                'Ask anything',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: widget.onCreditBadgeTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B2820),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppAssets.coinStar,
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.creditBadgeText,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFFBBF24),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (widget.attachmentLabel != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.attach_file,
                    color: Color(0xFF9CA3AF),
                    size: 15,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      widget.attachmentLabel!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: widget.onClearAttachment,
                    child: const Icon(
                      Icons.close,
                      color: Color(0xFF9CA3AF),
                      size: 15,
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              if (widget.onAttach != null)
                IconButton(
                  onPressed: widget.onAttach,
                  tooltip: 'Attach a file',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(
                    Icons.attach_file,
                    color: Color(0xFF9CA3AF),
                    size: 19,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => unawaited(_handleSend()),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: AppColors.white,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: 'Type your question...',
                    hintStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Color(0xFF282B33),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppAssets.chatMicWhite,
                    width: 15,
                    height: 15,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: AppColors.white,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: () => unawaited(_handleSend()),
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 34,
                    height: 34,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.chatSendDark,
                        width: 15,
                        height: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
