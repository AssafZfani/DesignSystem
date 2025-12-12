import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/corner_radius/corner_radius.dart';
import 'package:mobile_design/res/svgs.dart';

class ClIconButton extends AnimationWidget {
  final IconButtonSize size;
  final IconButtonState state;
  final IconButtonType type;
  final VoidCallback? onTap;
  final String icon;

  ClIconButton({
    super.key,
    this.size = IconButtonSize.S,
    this.state = IconButtonState.Default,
    this.type = IconButtonType.Ghost,
    this.onTap,
    this.icon = Svgs.information,
  }) : super(isEnabled: state != IconButtonState.Disabled);

  @override
  State<ClIconButton> createState() => _IconButtonState();
}

class _IconButtonState extends AnimationWidgetState<ClIconButton> {
  @override
  double get startScale => 0.94;

  @override
  VoidCallback get onTap => () {
    widget.onTap?.call();
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.lightImpact();
  };

  @override
  Widget get child => ScaleTransition(
    scale: isPressed ? animationDown : animationCancel,
    child: AnimatedContainer(
      duration: Duration(milliseconds: isPressed ? 100 : 200),
      curve: isPressed ? Curves.easeOutQuint : Curves.easeOutCubic,
      width: widget.size == IconButtonSize.M ? 40 : 32,
      height: widget.size == IconButtonSize.M ? 40 : 32,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(CornerRadius.cornerRadiusFull),
        color: getBackgroundColor(),
      ),
      child: Center(
        child: SvgPicture.asset(
          width: widget.size == IconButtonSize.M ? 24 : 20,
          height: widget.size == IconButtonSize.M ? 24 : 20,
          colorFilter: ColorFilter.mode(getIconColor(), BlendMode.srcIn),
          widget.icon,
        ),
      ),
    ),
  );

  Color getBackgroundColor() =>
      widget.state == IconButtonState.Disabled &&
          widget.type != IconButtonType.Ghost
      ? DSColors.bg_disabled01
      : switch (widget.type) {
          IconButtonType.Primary =>
            isPressed ? DSColors.bg_pressed03 : DSColors.bg05,
          IconButtonType.Ghost =>
            isPressed ? DSColors.bg_pressed03 : DSColors.bg00,
        };

  Color getIconColor() => widget.state == IconButtonState.Disabled
      ? DSColors.fg_disabled01
      : DSColors.fg01;
}

enum IconButtonSize { M, S }

enum IconButtonState { Default, Disabled }

enum IconButtonType { Primary, Ghost }
