import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/tab_bar_view/tab_bar.dart';
import 'package:mobile_design/tab_bar_view/widget/tab_badge.dart';
import 'package:mobile_design/typography/typography.dart';

class ClTab extends AnimationWidget {
  final TabItemData item;
  final Function? onTap;
  final bool isActive;

  ClTab({super.key, required this.item, this.onTap, required this.isActive})
    : super(isEnabled: true);

  @override
  State<ClTab> createState() => _ClTabState();
}

class _ClTabState extends AnimationWidgetState<ClTab> {
  @override
  double get startScale => 0.95;

  @override
  VoidCallback get onTap => () {
    setState(() {
      isPressed = false;
    });
    widget.onTap?.call();
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.lightImpact();
  };

  @override
  Widget get child {
    return ScaleTransition(
      scale: isPressed ? animationDown : animationCancel,
      child: SizedBox(
        height: 48,
        child: Padding(
          padding: EdgeInsets.only(top: Paddings.padding2),
          child: Row(
            children: [
              Title6(widget.item.title, color: _getStateColor()),
              if (widget.item.badgeCount > 0) ...[
                SizedBox(width: Paddings.padding2),
                ClTabBadge(
                  isActive: widget.isActive,
                  isPressed: isPressed,
                  count: widget.item.badgeCount,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getStateColor() {
    return widget.isActive
        ? isPressed
              ? DSColors.bg_pressed02
              : DSColors.fg01
        : isPressed
        ? DSColors.bg_pressed02
        : DSColors.fg03;
  }
}
