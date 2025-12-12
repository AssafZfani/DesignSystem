import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';

class ClToggle extends AnimationWidget {
  final ToggleState? state;
  final bool isOn;
  final ValueChanged<bool>? onChanged;
  final bool isRight;

  ClToggle({
    super.key,
    this.state = ToggleState.Default,
    this.isOn = true,
    this.onChanged,
    this.isRight = true,
  }) : super(isEnabled: state != ToggleState.Disabled);

  @override
  State<ClToggle> createState() => _ClToggleState();
}

class _ClToggleState extends AnimationWidgetState<ClToggle> {
  late bool isOn;
  late AnimationController _animationController;

  @override
  double get startScale => 0.94;

  @override
  VoidCallback get onTap => () {
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.lightImpact();
    setState(() {
      isOn = !isOn;
    });
    _animationController.animateTo(
      isOn ? 1 : 0,
      curve: Curves.easeOutQuint,
      duration: const Duration(milliseconds: 400),
    );
    widget.onChanged?.call(isOn);
  };

  @override
  void initState() {
    super.initState();
    isOn = widget.isOn;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _animationController.value = isOn ? 1 : 0;
  }

  @override
  Widget get child => ScaleTransition(
    scale: isPressed ? animationDown : animationCancel,
    child: Stack(
      alignment: Alignment.center,
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOutQuint,
          width: 48,
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: getTrackColor(),
          ),
        ),
        Positioned(
          right: widget.isRight ? 2 : null,
          left: widget.isRight ? null : 2,
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              final offset = _animationController.value * 18;
              return Transform.translate(
                offset: Offset(offset * (widget.isRight ? -1 : 1), 0),
                child: child,
              );
            },
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.state == ToggleState.Default
                    ? DSColors.fg00
                    : DSColors.fg_disabled02,
              ),
              child: Center(
                child: AnimatedOpacity(
                  opacity: isOn ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutQuint,
                  child: SvgPicture.asset(
                    Svgs.toggle_check,
                    colorFilter: ColorFilter.mode(
                      widget.state == ToggleState.Disabled
                          ? DSColors.fg04
                          : isPressed
                          ? DSColors.bg_pressed02
                          : DSColors.fg01,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ClToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOn != isOn) {
      setState(() {
        isOn = widget.isOn;
      });
      _animationController.animateTo(
        isOn ? 1 : 0,
        curve: Curves.easeOutQuint,
        duration: const Duration(milliseconds: 400),
      );
    }
  }

  Color getTrackColor() {
    if (widget.state == ToggleState.Disabled) {
      return isOn ? DSColors.bg_disabled02 : DSColors.bg_disabled01;
    } else if (isOn) {
      return isPressed ? DSColors.bg_pressed02 : DSColors.bg01;
    } else {
      return isPressed ? DSColors.bg_pressed03 : DSColors.bg04;
    }
  }
}

enum ToggleState { Default, Disabled }
