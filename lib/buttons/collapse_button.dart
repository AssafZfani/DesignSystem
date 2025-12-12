import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClCollapseButton extends AnimationWidget {
  final CollapseButtonSize size;
  final bool isRTL;
  final bool showMore;
  final VoidCallback? onTap;

  ClCollapseButton({
    super.key,
    this.size = CollapseButtonSize.M,
    this.isRTL = true,
    this.showMore = false,
    this.onTap,
  });

  @override
  State<ClCollapseButton> createState() => _CollapseButtonState();
}

class _CollapseButtonState extends AnimationWidgetState<ClCollapseButton> {
  late bool isOpen;
  late final AnimationController controller;
  late final Animation<double> arrowAnimationDown;
  late final Animation<double> arrowAnimationUp;

  @override
  double get startScale => 0.98;

  @override
  VoidCallback get onTap => () {
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
    toggle();
    HapticFeedback.lightImpact();
    widget.onTap?.call();
  };

  @override
  void initState() {
    super.initState();

    isOpen = widget.showMore;

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    arrowAnimationDown = Tween<double>(
      begin: 0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInQuint));

    arrowAnimationUp = Tween<double>(
      begin: -0.5,
      end: 0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutQuint));

    if (isOpen) {
      controller.forward();
    } else {
      controller.reverse();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void toggle() {
    if (isOpen) {
      controller.reverse();
    } else {
      controller.forward();
    }
    setState(() {
      isOpen = !isOpen;
    });
  }

  @override
  Widget get child => Directionality(
    textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
    child: Container(
      height: 32,
      child: ScaleTransition(
        scale: isPressed ? animationDown : animationCancel,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: Stack(
                children: [
                  widget.size == CollapseButtonSize.M
                      ? Body1_Accent(
                          isOpen
                              ? (widget.isRTL ? 'הצג פחות' : 'Show less')
                              : (widget.isRTL ? 'הצג יותר' : 'Show more'),
                          color: getTextAndIconColor(),
                        )
                      : Body2_Accent(
                          isOpen
                              ? (widget.isRTL ? 'הצג פחות' : 'Show less')
                              : (widget.isRTL ? 'הצג יותר' : 'Show more'),
                          color: getTextAndIconColor(),
                        ),
                  Positioned(
                    bottom: widget.size == CollapseButtonSize.M ? 2 : 1,
                    right: 0,
                    left: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            width: widget.size == CollapseButtonSize.M
                                ? 1.5
                                : 1.3,
                            color: getBorderColor(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4),
            Container(
              child: RotationTransition(
                turns: isOpen ? arrowAnimationUp : arrowAnimationDown,
                child: SvgPicture.asset(
                  width: 16,
                  height: 16,
                  isOpen ? Svgs.chevron_up_bold : Svgs.chevron_down_bold,
                  colorFilter: ColorFilter.mode(
                    getTextAndIconColor(),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Color getTextAndIconColor() =>
      isPressed ? DSColors.bg_pressed01 : DSColors.fg01;

  Color getBorderColor() => isPressed ? DSColors.border02 : DSColors.border01;
}

enum CollapseButtonSize { M, S }
