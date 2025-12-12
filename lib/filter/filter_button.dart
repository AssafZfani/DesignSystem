import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/filter/filter_item.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClFilterButton extends AnimationWidget {
  final FilterItem item;
  final VoidCallback? onPressed;
  final VoidCallback? onDeletePressed;
  final bool isRight;

  ClFilterButton({
    super.key,
    super.isEnabled,
    required this.item,
    required this.onPressed,
    required this.isRight,
    this.onDeletePressed,
  });

  @override
  State<ClFilterButton> createState() => _ClFilterButtonState();
}

class _ClFilterButtonState extends AnimationWidgetState<ClFilterButton> {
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
    widget.onPressed?.call();
  };

  @override
  Widget get child => Directionality(
    textDirection: widget.isRight ? TextDirection.rtl : TextDirection.ltr,
    child:
        Row(
              children: [
                if (widget.item.showSortIcon) ...[
                  _buildIconButton(Svgs.sort),
                  SizedBox(width: Paddings.padding2),
                ],
                Body2_Default(
                  widget.item.title,
                  color: _getTextAndIconColor(),
                  maxLines: 1,
                ),
                _buildSuffixButton(
                  widget.item.showCheckIcon
                      ? Svgs.vMark
                      : widget.item.isActive
                      ? Svgs.close_filter
                      : widget.item.showArrowIcon
                      ? Svgs.chevron_down_bold
                      : '',
                ),
              ],
            )
            .colorAnimation(
              color: _getBackgroundColor(),
              borderColor: _getBorderColor(),
              padding: EdgeInsets.only(
                right: widget.isRight ? Paddings.padding4 : 0,
                left: widget.isRight ? 0 : Paddings.padding4,
              ),
              height: 32,
              borderWidth: _getBorderWidth(),
            )
            .scaleAnimation(
              animationDown: animationDown,
              animationCancel: animationCancel,
            ),
  );

  Widget _buildSuffixButton(String icon) {
    if (icon.isEmpty) {
      return SizedBox(width: Paddings.padding4);
    }

    final container = Container(
      width: 28,
      height: 32,
      padding: EdgeInsets.only(
        right: widget.isRight ? Paddings.padding2 : Paddings.padding4,
        left: widget.isRight ? Paddings.padding4 : Paddings.padding2,
      ),
      child: _buildIconButton(icon),
    );

    if (widget.item.showCheckIcon) {
      return container;
    }

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTapUp: (details) => HapticFeedback.lightImpact(),
      onTap: widget.item.isActive ? widget.onDeletePressed : widget.onPressed,
      child: container,
    );
  }

  Widget _buildIconButton(String icon) => SvgPicture.asset(
    icon,
    width: 12,
    height: 12,
    colorFilter: ColorFilter.mode(_getTextAndIconColor(), BlendMode.srcIn),
  );

  Color _getBackgroundColor() {
    if (widget.item.isActive) {
      return isPressed ? DSColors.bg_pressed03 : DSColors.bg05;
    }
    return isPressed ? DSColors.bg_pressed04 : DSColors.bg00;
  }

  Color _getTextAndIconColor() => DSColors.fg01;

  Color _getBorderColor() => widget.item.isActive
      ? DSColors.border01
      : isPressed
      ? DSColors.border05
      : DSColors.border04;

  double _getBorderWidth() => widget.item.isActive ? 2 : 1;
}
