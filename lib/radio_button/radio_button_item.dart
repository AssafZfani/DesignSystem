import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/radio_button/radio_button.dart';
import 'package:mobile_design/typography/typography.dart';

class ClRadioButtonItem extends AnimationWidget {
  final String text;
  final String? subText;
  final RadioButtonState state;
  final bool isChecked;
  final bool isEnabled;
  final ValueChanged<bool?>? onPressed;
  final VoidCallback? onDisabledPressed;
  final bool isRTL;
  final Widget? leading;

  ClRadioButtonItem({
    super.key,
    this.text = 'טקסט',
    this.subText,
    this.state = RadioButtonState.Default,
    this.isChecked = false,
    this.isEnabled = true,
    this.onPressed,
    this.onDisabledPressed,
    this.isRTL = true,
    this.leading,
  });

  @override
  State<ClRadioButtonItem> createState() => _RadioButtonItemState();
}

class _RadioButtonItemState extends AnimationWidgetState<ClRadioButtonItem> {
  late bool isChecked;

  @override
  double get startScale => 0.99;

  @override
  VoidCallback get onTap => () {
    if (!widget.isEnabled) {
      widget.onDisabledPressed?.call();
      return;
    }
    setState(() {
      isPressed = false;
      isChecked = true;
    });
    controllerDown.reset();
    controllerCancel.forward();
    HapticFeedback.selectionClick();
    widget.onPressed?.call(isChecked);
  };

  @override
  void initState() {
    isChecked = widget.isChecked;
    super.initState();
  }

  @override
  void didUpdateWidget(ClRadioButtonItem oldWidget) {
    if (oldWidget.isChecked != widget.isChecked) {
      setState(() {
        isChecked = widget.isChecked;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget get child => Container(
    padding: EdgeInsets.only(
      right: widget.isRTL
          ? (widget.leading != null ? 0 : Paddings.padding7)
          : Paddings.padding6,
      left: widget.isRTL
          ? Paddings.padding6
          : (widget.leading != null ? 0 : Paddings.padding7),
      top: Paddings.padding3,
      bottom: Paddings.padding3,
    ),
    child: ScaleTransition(
      scale: isPressed ? animationDown : animationCancel,
      child: Directionality(
        textDirection: widget.isRTL ? TextDirection.ltr : TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AbsorbPointer(
              child: ClRadioButton(
                state: widget.state,
                isChecked: isChecked,
                isEnabled: widget.state != RadioButtonState.Disabled,
              ),
            ),
            Flexible(
              child: Row(
                children: [
                  SizedBox(width: Paddings.padding6),
                  Flexible(
                    fit: FlexFit.tight,
                    child: Directionality(
                      textDirection: widget.isRTL
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Body1_Default(
                            widget.text,
                            color: getColorByState(),
                            softWrap: true,
                            textOverflow: TextOverflow.visible,
                            maxLines: 3,
                          ),
                          if (widget.subText != null)
                            Body2_Default(widget.subText, color: DSColors.fg02),
                        ],
                      ),
                    ),
                  ),
                  widget.leading ?? SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Color getColorByState() => switch (widget.state) {
    RadioButtonState.Default => DSColors.bg01,
    RadioButtonState.Disabled => DSColors.bg_disabled02,
    RadioButtonState.Error => DSColors.alert02,
  };
}
