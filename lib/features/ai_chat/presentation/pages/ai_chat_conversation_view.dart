import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../data/models/chat_models.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/ai_chat_controller.dart';
import '../widgets/ai_composer_bar.dart';

/// Active AI Tax Assistant thread.
class AiChatConversationView extends GetView<AiChatController> {
  const AiChatConversationView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Obx(
              () => ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                itemCount: controller.messages.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  if (message.isUser) {
                    return _UserMessageBubble(message: message);
                  }
                  return _AiResponseCard(
                    message: message,
                    onCopy: () => controller.copyMessageText(message.text),
                    onThumbsUp: () =>
                        controller.setMessageFeedback(message.id, 1),
                    onThumbsDown: () =>
                        controller.setMessageFeedback(message.id, -1),
                    onSpeak: () => Get.snackbar(
                      'Voice Readout',
                      'Reading tax summary aloud...',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                    onRetry: () => controller.retryMessage(message.id),
                  );
                },
              ),
            ),
          ),
          AiComposerBar(
            onSendText: (text) => controller.sendComposerMessage(text),
            onAttach: controller.pickAttachment,
            attachmentLabel: controller.attachmentName,
            onClearAttachment: controller.clearAttachment,
            onCreditBadgeTap: controller.showOutOfCreditsDialog,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
      child: Row(
        children: [
          const AppBackButton(),
          const Spacer(),
          const TaxBrandLogo.authHeader(),
          const Spacer(),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'history') {
                controller.openHistory();
              } else if (value == 'credits') {
                controller.showOutOfCreditsDialog();
              }
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            itemBuilder: (_) => const [
              PopupMenuItem<String>(
                value: 'history',
                child: Text('Chat History'),
              ),
              PopupMenuItem<String>(
                value: 'credits',
                child: Text('Preview Out-of-Credits'),
              ),
            ],
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.chatMoreOptions,
                  width: 20,
                  height: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.8)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: InkWell(
              onTap: controller.startNewChatFlow,
              customBorder: const CircleBorder(),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.chatNewSquareEdit,
                  width: 16,
                  height: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserMessageBubble extends StatelessWidget {
  const _UserMessageBubble({required this.message});

  final ChatMessageModel message;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          constraints: const BoxConstraints(maxWidth: 300),
          padding: const EdgeInsets.fromLTRB(16, 11, 16, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF39D1EC), Color(0xFF168DB3)],
            ),
          ),
          child: Text(
            message.text,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              height: 1.38,
              color: Colors.white.withValues(alpha: 0.96),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.timestamp,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFA1A1AA),
              ),
            ),
            const SizedBox(width: 4),
            SvgPicture.asset(AppAssets.doubleCheckRead, width: 13, height: 13),
          ],
        ),
      ],
    );
  }
}

class _AiResponseCard extends StatelessWidget {
  const _AiResponseCard({
    required this.message,
    required this.onCopy,
    required this.onThumbsUp,
    required this.onThumbsDown,
    required this.onSpeak,
    required this.onRetry,
  });

  final ChatMessageModel message;
  final VoidCallback onCopy;
  final VoidCallback onThumbsUp;
  final VoidCallback onThumbsDown;
  final VoidCallback onSpeak;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                center: Alignment(-0.35, -0.35),
                colors: [
                  Colors.white,
                  Color(0xFFC4B5FD),
                  Color(0xFF818CF8),
                  Color(0xFFC084FC),
                ],
                stops: [0.0, 0.35, 0.65, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFA78BFA).withValues(alpha: 0.6),
                  blurRadius: 14,
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(15, 14, 15, 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1F9370DB),
                  blurRadius: 32,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFormattedBody(),
                if (message.bracketSnapshot != null) ...[
                  const SizedBox(height: 12),
                  _BracketFlowCard(snapshot: message.bracketSnapshot!),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    _ToolbarIcon(
                      iconAsset: AppAssets.chatCopy,
                      isActive: false,
                      onTap: onCopy,
                    ),
                    const SizedBox(width: 14),
                    _ToolbarIcon(
                      iconAsset: AppAssets.chatThumbsUp,
                      isActive: message.feedback == 1,
                      onTap: onThumbsUp,
                    ),
                    const SizedBox(width: 14),
                    _ToolbarIcon(
                      iconAsset: AppAssets.chatThumbsDown,
                      isActive: message.feedback == -1,
                      onTap: onThumbsDown,
                    ),
                    const SizedBox(width: 14),
                    _ToolbarIcon(
                      iconAsset: AppAssets.chatSpeaker,
                      isActive: false,
                      onTap: onSpeak,
                    ),
                    if (message.failed) ...[
                      const SizedBox(width: 14),
                      TextButton(
                        onPressed: onRetry,
                        child: const Text('Retry'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormattedBody() {
    final baseStyle = GoogleFonts.plusJakartaSans(
      fontSize: 13,
      height: 1.6,
      color: const Color(0xFF3F3F46),
    );
    final term = message.highlightedTerm;
    final amount = message.highlightedAmount;

    if (term == null || !message.text.contains(term)) {
      return Text(message.text, style: baseStyle);
    }

    final spans = <TextSpan>[];
    String remaining = message.text;
    final termIdx = remaining.indexOf(term);
    if (termIdx > 0) {
      spans.add(TextSpan(text: remaining.substring(0, termIdx)));
    }
    spans.add(
      TextSpan(
        text: term,
        style: baseStyle.copyWith(
          fontWeight: FontWeight.w600,
          color: const Color(0xFF18181B),
        ),
      ),
    );
    remaining = remaining.substring(termIdx + term.length);

    if (amount != null && remaining.contains(amount)) {
      final amtIdx = remaining.indexOf(amount);
      if (amtIdx > 0) {
        spans.add(TextSpan(text: remaining.substring(0, amtIdx)));
      }
      spans.add(
        TextSpan(
          text: amount,
          style: baseStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTeal,
          ),
        ),
      );
      remaining = remaining.substring(amtIdx + amount.length);
    }
    if (remaining.isNotEmpty) {
      spans.add(TextSpan(text: remaining));
    }

    return RichText(
      text: TextSpan(style: baseStyle, children: spans),
    );
  }
}

class _BracketFlowCard extends StatelessWidget {
  const _BracketFlowCard({required this.snapshot});

  final TaxBracketSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B5B75), Color(0xFF168DB3), Color(0xFF23819E)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF34D399),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                snapshot.headerLabel,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.55,
                  color: const Color(0xFFE9D5FF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFFC084FC).withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Gross',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          color: const Color(0xFFE9D5FF),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        snapshot.grossIncome,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00478F).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Taxable Income',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6EE7B7),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        snapshot.taxableIncome,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Standard Deduction applied',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10.5,
                  color: const Color(0xFFE9D5FF),
                ),
              ),
              Text(
                snapshot.deductionApplied,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToolbarIcon extends StatelessWidget {
  const _ToolbarIcon({
    required this.iconAsset,
    required this.isActive,
    required this.onTap,
  });

  final String iconAsset;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: SvgPicture.asset(
          iconAsset,
          width: 16,
          height: 16,
          colorFilter: isActive
              ? const ColorFilter.mode(AppColors.primaryTeal, BlendMode.srcIn)
              : null,
        ),
      ),
    );
  }
}
