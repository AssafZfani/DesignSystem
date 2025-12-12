import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/checkbox/checkbox.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/typography/typography.dart';

class ClCheckboxItem extends AnimationWidget {
  final String text;
  final String? subText;
  final CheckBoxState state;
  final bool isChecked;
  final bool isEnabled;
  final ValueChanged<bool?>? onPressed;
  final VoidCallback? onDisabledPressed;
  final bool isRTL;
  final Widget? leading;

  ClCheckboxItem({
    super.key,
    this.text = 'טקסט',
    this.subText,
    this.state = CheckBoxState.Default,
    this.isChecked = false,
    this.isEnabled = true,
    this.onPressed,
    this.onDisabledPressed,
    this.isRTL = true,
    this.leading,
  });

  @override
  State<ClCheckboxItem> createState() => _CheckBoxItemState();
}

class _CheckBoxItemState extends AnimationWidgetState<ClCheckboxItem> {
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
      isChecked = !isChecked;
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
  void didUpdateWidget(ClCheckboxItem oldWidget) {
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
              child: ClCheckbox(
                state: widget.state,
                isChecked: isChecked,
                isEnabled: widget.state != CheckBoxState.Disabled,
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
    CheckBoxState.Default => DSColors.bg01,
    CheckBoxState.Disabled => DSColors.bg_disabled02,
    CheckBoxState.Error => DSColors.alert02,
  };
}
