import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';

class ClRadioButton extends AnimationWidget {
  final RadioButtonState state;
  final bool isChecked;
  final bool isEnabled;
  final ValueChanged<bool?>? onPressed;

  ClRadioButton({
    super.key,
    this.state = RadioButtonState.Default,
    this.isChecked = false,
    this.isEnabled = true,
    this.onPressed,
  }) : super(isEnabled: isEnabled);

  @override
  State<ClRadioButton> createState() => _RadioButtonState();
}

class _RadioButtonState extends AnimationWidgetState<ClRadioButton> {
  bool isChecked = false;

  @override
  VoidCallback get onTap => () {
    widget.onPressed?.call(isChecked);
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
      isChecked = true;
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.selectionClick();
  };

  @override
  void initState() {
    isChecked = widget.isChecked;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant ClRadioButton oldWidget) {
    if (oldWidget.isChecked != widget.isChecked) {
      setState(() {
        isChecked = widget.isChecked;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget get child => Padding(
    padding: const EdgeInsets.all(4),
    child: ScaleTransition(
      scale: isPressed ? animationDown : animationCancel,
      child: SvgPicture.asset(
        colorFilter: ColorFilter.mode(getColorByState(), BlendMode.srcIn),
        isChecked ? Svgs.radio_button_checked : Svgs.radio_button_unchecked,
      ),
    ),
  );

  Color getColorByState() => switch (widget.state) {
    RadioButtonState.Default => DSColors.bg01,
    RadioButtonState.Disabled => DSColors.bg_disabled02,
    RadioButtonState.Error => DSColors.alert02,
  };
}

enum RadioButtonState { Default, Disabled, Error }
