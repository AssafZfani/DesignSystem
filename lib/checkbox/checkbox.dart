import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';

class ClCheckbox extends AnimationWidget {
  final CheckBoxState state;
  final bool isChecked;
  final bool isEnabled;
  final ValueChanged<bool?>? onPressed;

  ClCheckbox({
    super.key,
    this.state = CheckBoxState.Default,
    this.isChecked = false,
    this.isEnabled = true,
    this.onPressed,
  }) : super(isEnabled: isEnabled);

  @override
  State<ClCheckbox> createState() => _CheckBoxState();
}

class _CheckBoxState extends AnimationWidgetState<ClCheckbox> {
  bool isChecked = false;

  @override
  VoidCallback get onTap => () {
    widget.onPressed?.call(isChecked);
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
      isChecked = !isChecked;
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
  void didUpdateWidget(covariant ClCheckbox oldWidget) {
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
        isChecked ? Svgs.checkbox_checked : Svgs.checkbox_unchecked,
      ),
    ),
  );

  Color getColorByState() => switch (widget.state) {
    CheckBoxState.Default => DSColors.bg01,
    CheckBoxState.Disabled => DSColors.bg_disabled02,
    CheckBoxState.Error => DSColors.alert02,
  };
}

enum CheckBoxState { Default, Disabled, Error }
