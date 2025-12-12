import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClContextMenuItem extends AnimationWidget {
  final String title;

  final bool isLocked;
  final bool isAlert;
  final bool isCheckable;
  final bool isChecked;

  final String? prefixIcon;
  final String? suffixIcon;
  final Color? prefixIconColor;
  final Color? suffixIconColor;

  final bool isBigDivider;
  final Function onPressed;
  final bool isLastIndex;

  // Default constructor
  ClContextMenuItem({
    super.key,
    required this.title,
    this.isLocked = false,
    this.isAlert = false,
    this.isCheckable = false,
    this.isBigDivider = false,
    this.isChecked = false,
    required this.onPressed,
    this.isLastIndex = false,
    this.prefixIcon,
    this.prefixIconColor,
    this.suffixIcon,
    this.suffixIconColor,
    bool isEnabled = true,
  }) : super(isEnabled: isEnabled);

  // Checked constructor
  ClContextMenuItem.checked({
    super.key,
    required this.title,
    this.isLocked = false,
    this.isAlert = false,
    this.isBigDivider = false,
    required this.onPressed,
    this.isLastIndex = false,
    this.suffixIcon,
    this.suffixIconColor,
    this.isChecked = false,
    bool isEnabled = true,
  }) : isCheckable = true,
       prefixIcon = null,
       prefixIconColor = null,
       super(isEnabled: isEnabled);

  @override
  State<ClContextMenuItem> createState() => _ClContextMenuItemState();
}

class _ClContextMenuItemState extends AnimationWidgetState<ClContextMenuItem> {
  bool isPressed = false;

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
    widget.onPressed();
  };

  @override
  Widget get child => Container(
    decoration: BoxDecoration(
      color: isPressed ? DSColors.bg_pressed04 : DSColors.fg00,
      border: widget.isLastIndex
          ? null
          : Border(
              bottom: BorderSide(
                width: widget.isBigDivider ? 8.0 : 0.5,
                color: DSColors.neutral_100,
              ),
            ),
    ),
    padding: EdgeInsets.symmetric(horizontal: Paddings.padding5),
    height: widget.isBigDivider ? 52 : 44,
    child: _buildRowContent(),
  );

  Widget _buildRowContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (widget.prefixIcon != null || widget.isCheckable) ...[
              _buildPrefixIcon(),
              SizedBox(width: Paddings.padding4),
            ],
            _buildTitleText(),
          ],
        ),
        if (widget.suffixIcon != null || widget.isLocked) ...[
          SizedBox(width: Paddings.padding7),
          _buildSuffixIcon(),
        ],
      ],
    ).scaleAnimation(
      animationDown: animationDown,
      animationCancel: animationCancel,
    );
  }

  Widget _buildTitleText() {
    return Body1_Default(widget.title, color: _getTextColor());
  }

  Widget _buildPrefixIcon() {
    if (widget.isChecked) {
      return SvgPicture.asset(
        Svgs.vMark,
        width: 20,
        height: 20,
        colorFilter: ColorFilter.mode(
          widget.isAlert
              ? DSColors.alert02
              : !widget.isEnabled
              ? DSColors.fg_disabled01
              : DSColors.fg01,
          BlendMode.srcIn,
        ),
      );
    }
    if (widget.prefixIcon != null) {
      return SvgPicture.asset(
        widget.prefixIcon!,
        width: 20,
        height: 20,
        colorFilter: _getIconColor(widget.prefixIconColor),
      );
    }

    return SizedBox(width: 20, height: 20);
  }

  Widget _buildSuffixIcon() {
    return Row(
      children: [
        if (widget.isLocked) ...[
          SvgPicture.asset(
            Svgs.locker,
            width: 14,
            height: 14,
            colorFilter: ColorFilter.mode(DSColors.fg02, BlendMode.srcIn),
          ),
          SizedBox(width: Paddings.padding3),
        ],
        if (widget.suffixIcon != null)
          SizedBox(
            width: 20,
            height: 20,
            child: SvgPicture.asset(
              widget.suffixIcon!,
              colorFilter: _getIconColor(widget.suffixIconColor),
            ),
          ),
      ],
    );
  }

  ColorFilter? _getIconColor(Color? userColor) {
    Color? color;

    if (userColor != null) {
      color = userColor;
    } else if (!widget.isEnabled) {
      color = DSColors.fg_disabled01;
    } else if (widget.isAlert) {
      color = DSColors.alert02;
    }

    return color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null;
  }

  Color _getTextColor() {
    if (!widget.isEnabled || widget.isLocked) {
      return DSColors.fg_disabled01;
    } else if (widget.isAlert) {
      return DSColors.alert02;
    } else {
      return DSColors.fg01;
    }
  }
}
