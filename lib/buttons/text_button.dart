import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClTextButton extends AnimationWidget {
  final TextButtonSize size;
  final TextButtonState state;
  final TextButtonType type;
  final TextButtonIconDirection iconDirection;
  final String text;
  final String icon;
  final VoidCallback? onTap;
  final bool isRTL;

  ClTextButton({
    super.key,
    this.size = TextButtonSize.M,
    this.state = TextButtonState.Default,
    this.type = TextButtonType.Primary,
    this.iconDirection = TextButtonIconDirection.BothOff,
    this.text = 'כפתור',
    this.icon = Svgs.information,
    this.onTap,
    this.isRTL = true,
  });

  @override
  State<ClTextButton> createState() => _TextButtonState();
}

class _TextButtonState extends AnimationWidgetState<ClTextButton> {
  @override
  double get startScale => 0.98;

  @override
  VoidCallback get onTap => () {
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.lightImpact();
    widget.onTap?.call();
  };

  @override
  Widget get child => Directionality(
    textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
    child: Container(
      height: 32,
      child: ScaleTransition(
        scale: isPressed ? animationDown : animationCancel,
        child: Row(
          children: [
            if (widget.iconDirection == TextButtonIconDirection.Before)
              Row(
                children: [
                  SvgPicture.asset(
                    width: 16,
                    height: 16,
                    colorFilter: ColorFilter.mode(
                      getTextBorderAndIconColor(),
                      BlendMode.srcIn,
                    ),
                    widget.icon,
                  ),
                  SizedBox(width: 4),
                ],
              ),
            Stack(
              children: [
                widget.size == TextButtonSize.M
                    ? Body1_Accent(
                        widget.text,
                        color: getTextBorderAndIconColor(),
                      )
                    : Body2_Accent(
                        widget.text,
                        color: getTextBorderAndIconColor(),
                      ),
                Positioned(
                  bottom: widget.size == TextButtonSize.M ? 2 : 1,
                  right: 0,
                  left: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 1.3,
                          color: getTextBorderAndIconColor(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (widget.iconDirection == TextButtonIconDirection.After)
              Row(
                children: [
                  SizedBox(width: 4),
                  SvgPicture.asset(
                    width: 16,
                    height: 16,
                    colorFilter: ColorFilter.mode(
                      getTextBorderAndIconColor(),
                      BlendMode.srcIn,
                    ),
                    widget.icon,
                  ),
                ],
              ),
          ],
        ),
      ),
    ),
  );

  Color getTextBorderAndIconColor() => widget.state == TextButtonState.Disabled
      ? DSColors.fg_disabled01
      : widget.type == TextButtonType.Primary
      ? (isPressed ? DSColors.fg02 : DSColors.fg01)
      : (isPressed ? DSColors.fg_pressed02 : DSColors.fg05);
}

enum TextButtonSize { M, S }

enum TextButtonState { Default, Disabled }

enum TextButtonType { Primary, Emphasize }

enum TextButtonIconDirection { BothOff, Before, After }
