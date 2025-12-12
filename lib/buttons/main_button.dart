import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/corner_radius/corner_radius.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:rive/rive.dart';

class ClMainButton extends AnimationWidget {
  final MainButtonSize size;
  final MainButtonState state;
  final MainButtonType type;
  final MainButtonIconDirection iconDirection;
  final VoidCallback? onTap;
  final String text;
  final String icon;
  final bool isRTL;
  final EdgeInsets padding;
  final bool wrapContent;

  ClMainButton({
    super.key,
    this.size = MainButtonSize.M,
    this.state = MainButtonState.Default,
    this.type = MainButtonType.Primary,
    this.iconDirection = MainButtonIconDirection.BothOff,
    this.onTap,
    this.text = 'כפתור',
    this.icon = Svgs.information,
    this.isRTL = true,
    this.padding = EdgeInsets.zero,
    this.wrapContent = false,
  }) : super(isEnabled: state != MainButtonState.Disabled);

  @override
  State<ClMainButton> createState() => _MainButtonState();
}

class _MainButtonState extends AnimationWidgetState<ClMainButton> {
  bool startOpacityAnimation = false;
  bool startSpinnerAnimation = false;

  @override
  double get startScale => 0.98;

  @override
  VoidCallback get onTap => () {
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
      startOpacityAnimation = widget.state == MainButtonState.Spinner;
    });
    Future.delayed(Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          startSpinnerAnimation = true;
        });
      }
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.lightImpact();
    Future.delayed(
      Duration(milliseconds: widget.state == MainButtonState.Spinner ? 700 : 0),
      () {
        widget.onTap?.call();
      },
    );
  };

  @override
  Widget get child => Container(
    width: widget.wrapContent ? null : MediaQuery.of(context).size.width,
    padding: widget.padding,
    child: ScaleTransition(
      scale: isPressed ? animationDown : animationCancel,
      child: AnimatedContainer(
        duration: Duration(milliseconds: !isPressed ? 100 : 200),
        curve: !isPressed ? Curves.easeOutQuint : Curves.easeOutCubic,
        height: widget.size == MainButtonSize.M ? 48 : 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(CornerRadius.cornerRadius3),
          border: Border.all(color: getBorderColor()),
          color: getBackgroundColor(),
        ),
        child: Directionality(
          textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
          child:
              widget.state == MainButtonState.Spinner && startSpinnerAnimation
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: Paddings.padding7),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: widget.size == MainButtonSize.M ? 8 : 0,
                    ),
                    child: RiveAnimation.asset(
                      'lib/assets/rives/loader.riv',
                      onInit: (artBoard) {
                        artBoard.addController(
                          SimpleAnimation(
                            'Timeline ${widget.type == MainButtonType.Primary || widget.type == MainButtonType.Danger || widget.type == MainButtonType.Warning ? 1 : 2}',
                          )..isActive = true,
                        );
                      },
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.iconDirection ==
                            MainButtonIconDirection.BothOn ||
                        widget.iconDirection == MainButtonIconDirection.Before)
                      Row(
                        children: [
                          SizedBox(
                            width: widget.size == MainButtonSize.M
                                ? Paddings.padding6
                                : Paddings.padding3,
                          ),
                          SvgPicture.asset(
                            width: widget.size == MainButtonSize.M ? 20 : 16,
                            height: widget.size == MainButtonSize.M ? 20 : 16,
                            colorFilter: ColorFilter.mode(
                              getTextAndIconColor(),
                              BlendMode.srcIn,
                            ),
                            widget.icon,
                          ),
                          SizedBox(
                            width: widget.size == MainButtonSize.M
                                ? Paddings.padding3
                                : Paddings.padding2,
                          ),
                        ],
                      ),
                    if (widget.iconDirection == MainButtonIconDirection.After)
                      SizedBox(
                        width: widget.size == MainButtonSize.M
                            ? Paddings.padding7
                            : Paddings.padding4,
                      ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal:
                            widget.iconDirection ==
                                MainButtonIconDirection.BothOff
                            ? widget.size == MainButtonSize.M
                                  ? Paddings.padding7
                                  : Paddings.padding4
                            : 0,
                      ),
                      child: AnimatedOpacity(
                        opacity: !startOpacityAnimation ? 1 : 0,
                        curve: Curves.easeInOutCubic,
                        duration: Duration(milliseconds: 500),
                        child: widget.size == MainButtonSize.M
                            ? Body1_Accent(
                                widget.text,
                                color: getTextAndIconColor(),
                              )
                            : Body2_Accent(
                                widget.text,
                                color: getTextAndIconColor(),
                              ),
                      ),
                    ),
                    if (widget.iconDirection == MainButtonIconDirection.After ||
                        widget.iconDirection == MainButtonIconDirection.BothOn)
                      Row(
                        children: [
                          SizedBox(
                            width: widget.size == MainButtonSize.M
                                ? Paddings.padding3
                                : Paddings.padding2,
                          ),
                          SvgPicture.asset(
                            width: widget.size == MainButtonSize.M ? 20 : 16,
                            height: widget.size == MainButtonSize.M ? 20 : 16,
                            colorFilter: ColorFilter.mode(
                              getTextAndIconColor(),
                              BlendMode.srcIn,
                            ),
                            widget.iconDirection ==
                                    MainButtonIconDirection.BothOn
                                ? Svgs.arrow_left
                                : widget.icon,
                          ),
                          SizedBox(
                            width: widget.size == MainButtonSize.M
                                ? Paddings.padding6
                                : Paddings.padding3,
                          ),
                        ],
                      ),
                    if (widget.iconDirection == MainButtonIconDirection.Before)
                      SizedBox(
                        width: widget.size == MainButtonSize.M
                            ? Paddings.padding7
                            : Paddings.padding4,
                      ),
                  ],
                ),
        ),
      ),
    ),
  );

  Color getBorderColor() => widget.type == MainButtonType.Tertiary
      ? widget.state == MainButtonState.Disabled
            ? DSColors.bg_disabled01
            : DSColors.border01
      : Colors.transparent;

  Color getBackgroundColor() =>
      widget.state == MainButtonState.Disabled &&
          widget.type != MainButtonType.Tertiary
      ? DSColors.bg_disabled01
      : switch (widget.type) {
          MainButtonType.Primary =>
            isPressed ? DSColors.bg_pressed01 : DSColors.bg01,
          MainButtonType.Secondary =>
            isPressed ? DSColors.bg_pressed03 : DSColors.bg05,
          MainButtonType.Tertiary =>
            isPressed ? DSColors.bg_pressed04 : DSColors.fg00,
          MainButtonType.Danger =>
            isPressed ? DSColors.alert01 : DSColors.alert02,
          MainButtonType.Warning =>
            isPressed ? DSColors.warning01 : DSColors.warning02,
        };

  Color getTextAndIconColor() => widget.state == MainButtonState.Disabled
      ? DSColors.fg_disabled01
      : switch (widget.type) {
          MainButtonType.Primary ||
          MainButtonType.Danger ||
          MainButtonType.Warning => DSColors.fg00,
          MainButtonType.Secondary || MainButtonType.Tertiary => DSColors.fg01,
        };
}

enum MainButtonSize { M, S }

enum MainButtonState { Default, Disabled, Spinner }

enum MainButtonType { Primary, Secondary, Tertiary, Danger, Warning }

enum MainButtonIconDirection { BothOff, Before, After, BothOn }
