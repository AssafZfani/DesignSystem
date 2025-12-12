import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/typography/typography.dart';

class ClTabBadge extends StatelessWidget {
  final bool isActive;
  final bool isPressed;
  final int count;

  const ClTabBadge({
    super.key,
    required this.isActive,
    required this.count,
    required this.isPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 16,
          constraints: const BoxConstraints(minWidth: 16),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _getStateColor(false),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Body3_Emphasize(
              count > 99 ? '99+' : count.toString(),
              color: _getStateColor(true),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStateColor(bool isText) {
    if (isText) {
      return isActive
          ? (isPressed ? DSColors.fg00 : DSColors.fg00)
          : (isPressed ? DSColors.fg03 : DSColors.fg03);
    }
    return isActive
        ? (isPressed ? DSColors.bg_pressed02 : DSColors.bg01)
        : (isPressed ? DSColors.bg05 : DSColors.bg05);
  }
}
