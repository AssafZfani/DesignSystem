import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClFilterIconButton extends AnimationWidget {
  final VoidCallback? onPressed;
  final int activeItemsCount;
  final bool isRight;

  ClFilterIconButton({
    super.key,
    this.activeItemsCount = 0,
    this.onPressed,
    this.isRight = true,
  });

  @override
  State<ClFilterIconButton> createState() => _ClFilterIconButtonState();
}

class _ClFilterIconButtonState
    extends AnimationWidgetState<ClFilterIconButton> {
  @override
  double get startScale => 0.95;

  @override
  VoidCallback get onTap => () {
    if (!widget.isEnabled) return;
    HapticFeedback.lightImpact();
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
    widget.onPressed?.call();
  };

  @override
  Widget get child => Directionality(
    textDirection: widget.isRight ? TextDirection.rtl : TextDirection.ltr,
    child:
        Row(
              children: [
                SvgPicture.asset(
                  Svgs.filter,
                  colorFilter: ColorFilter.mode(
                    _getIconColor(),
                    BlendMode.srcIn,
                  ),
                  width: 16,
                  height: 16,
                ),
                if (widget.activeItemsCount > 0) ...[
                  SizedBox(width: Paddings.padding2),
                  Body1_Default(
                    widget.activeItemsCount.toString(),
                    color: DSColors.fg01,
                  ),
                ],
              ],
            )
            .colorAnimation(
              color: _getBackgroundColor(),
              borderColor: _getBorderColor(),
              padding: widget.activeItemsCount > 0
                  ? EdgeInsets.symmetric(vertical: 2, horizontal: 10)
                  : EdgeInsets.symmetric(horizontal: 7, vertical: 6),
              height: 32,
              borderWidth: _getBorderWidth(),
            )
            .scaleAnimation(
              animationDown: animationDown,
              animationCancel: animationCancel,
            ),
  );

  Color _getBackgroundColor() {
    if (widget.activeItemsCount > 0) {
      return isPressed ? DSColors.bg_pressed03 : DSColors.bg05;
    }
    return isPressed ? DSColors.bg_pressed04 : DSColors.bg00;
  }

  Color _getIconColor() => DSColors.fg01;

  Color _getBorderColor() => widget.activeItemsCount > 0
      ? DSColors.border01
      : isPressed
      ? DSColors.border05
      : DSColors.border04;

  double _getBorderWidth() => widget.activeItemsCount > 0 ? 2 : 1;
}
