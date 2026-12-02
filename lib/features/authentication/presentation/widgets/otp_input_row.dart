import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

/// Presentation variants for 6-digit OTP entry.
enum OtpBoxStyle { standaloneCards, groupedWithDash }

/// Interactive 6-digit OTP entry widget supporting auto-advance and backspace.
class OtpInputRow extends StatefulWidget {
  const OtpInputRow({
    super.key,
    required this.onChanged,
    this.initialValue = '',
    this.style = OtpBoxStyle.standaloneCards,
  });

  final ValueChanged<String> onChanged;
  final String initialValue;
  final OtpBoxStyle style;

  @override
  State<OtpInputRow> createState() => _OtpInputRowState();
}

class _OtpInputRowState extends State<OtpInputRow> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  int _focusedIndex = -1;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(6, (index) {
      final char = index < widget.initialValue.length
          ? widget.initialValue[index]
          : '';
      return TextEditingController(text: char);
    });
    _focusNodes = List.generate(6, (index) {
      final node = FocusNode();
      node.addListener(() {
        if (mounted) {
          setState(() {
            _focusedIndex = node.hasFocus ? index : _findFocusedIndex();
          });
        }
      });
      return node;
    });
  }

  int _findFocusedIndex() {
    for (var i = 0; i < _focusNodes.length; i++) {
      if (_focusNodes[i].hasFocus) return i;
    }
    return -1;
  }

  void _emitCode() {
    final code = _controllers.map((c) => c.text).join();
    widget.onChanged(code);
  }

  void _handleDigitChange(int index, String value) {
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'\D'), '');
      for (var i = 0; i < 6 && i < digits.length; i++) {
        _controllers[i].text = digits[i];
      }
      final nextIndex = digits.length.clamp(0, 5);
      _focusNodes[nextIndex].requestFocus();
      _emitCode();
      return;
    }

    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    _emitCode();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.style == OtpBoxStyle.groupedWithDash) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final boxWidth = ((constraints.maxWidth - 45) / 6).clamp(26.0, 52.8);
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildGroupedBox(0, boxWidth, isLeftEdge: true),
              const SizedBox(width: 1.5),
              _buildGroupedBox(1, boxWidth),
              const SizedBox(width: 1.5),
              _buildGroupedBox(2, boxWidth, isRightEdge: true),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: SizedBox(
                  width: 22,
                  child: Divider(color: AppColors.textPrimary, thickness: 1.2),
                ),
              ),
              _buildGroupedBox(3, boxWidth, isLeftEdge: true),
              const SizedBox(width: 1.5),
              _buildGroupedBox(4, boxWidth),
              const SizedBox(width: 1.5),
              _buildGroupedBox(5, boxWidth, isRightEdge: true),
            ],
          );
        },
      );
    }

    final firstEmpty = _controllers.indexWhere((c) => c.text.isEmpty);
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = ((constraints.maxWidth - 32) / 6).clamp(28.0, 54.0);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (index) {
            final isFocused =
                _focusedIndex == index ||
                (_focusedIndex == -1 && index == firstEmpty);
            return Container(
              width: boxWidth,
              height: AppDimensions.otpBoxHeight,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusOtp),
                border: Border.all(
                  color: isFocused
                      ? AppColors.primaryTeal
                      : AppColors.borderSlate,
                  width: isFocused ? 1.5 : 1.0,
                ),
              ),
              alignment: Alignment.center,
              child: _OtpTextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSlateDark,
                ),
                onChanged: (value) => _handleDigitChange(index, value),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildGroupedBox(
    int index,
    double width, {
    bool isLeftEdge = false,
    bool isRightEdge = false,
  }) {
    final radius = BorderRadius.horizontal(
      left: isLeftEdge ? const Radius.circular(8.8) : Radius.zero,
      right: isRightEdge ? const Radius.circular(8.8) : Radius.zero,
    );
    final isFocused = _focusedIndex == index;
    return Container(
      width: width,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: radius,
        border: isFocused
            ? Border.all(color: AppColors.primaryTeal, width: 1.2)
            : null,
        boxShadow: const [
          BoxShadow(
            color: Color(0x3DE4E5E7),
            blurRadius: 2.2,
            offset: Offset(0, 1.1),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: _OtpTextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        style: GoogleFonts.plusJakartaSans(
          fontSize: 15.4,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF191919),
        ),
        onChanged: (value) => _handleDigitChange(index, value),
      ),
    );
  }
}

class _OtpTextField extends StatelessWidget {
  const _OtpTextField({
    required this.controller,
    required this.focusNode,
    required this.style,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final TextStyle style;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      maxLength: 1,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: style,
      onChanged: onChanged,
      decoration: const InputDecoration(
        counterText: '',
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        isDense: true,
      ),
    );
  }
}
