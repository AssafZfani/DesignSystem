import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/main_button.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/dialog/bold_text.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/typography/typography.dart';

class ClDialog extends StatefulWidget {
  final String? title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? confirmAction;
  final VoidCallback? cancelAction;
  final Widget? content;
  final List<List<int>>? boldTexts;
  final double? rightLeftPadding;
  final bool isRight;

  ClDialog({
    required this.title,
    required this.message,
    required this.confirmText,
    required this.isRight,
    this.cancelText,
    this.confirmAction,
    this.cancelAction,
    this.content,
    this.boldTexts,
    this.rightLeftPadding,
  });

  @override
  _ClDialogState createState() => _ClDialogState();
}

class _ClDialogState extends State<ClDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(begin: Offset(0, 0.024), end: Offset(0, 0))
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    _opacityAnimation = Tween<double>(begin: 0, end: 0.6).animate(
      CurvedAnimation(parent: _animationController, curve: Cubic(0, 0, 0, 1)),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void reverseAnimation() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQueryData = MediaQueryData.fromView(
      View.of(context),
    ).copyWith(textScaler: TextScaler.linear(1.0));
    return MediaQuery(
      data: mediaQueryData,
      child: AnimatedBuilder(
        animation: _opacityAnimation,
        builder: (_, __) => Container(
          color: Colors.black.withValues(alpha: _opacityAnimation.value),
          child: SlideTransition(
            position: _offsetAnimation,
            child: Directionality(
              textDirection: widget.isRight
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: _calculateDialogWidth(context),
                    padding: EdgeInsets.only(
                      top: Paddings.padding9,
                      left: Paddings.padding7,
                      right: Paddings.padding7,
                      bottom: Paddings.padding7,
                    ),
                    decoration: BoxDecoration(
                      color: DSColors.neutral_0,
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.title != null) Title4(widget.title!),
                        SizedBox(height: Paddings.padding5),
                        if (widget.boldTexts != null)
                          ClBoldText(
                            text: widget.message,
                            boldRanges: widget.boldTexts!,
                          ),
                        if (widget.boldTexts == null)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Body1_Default(
                                  widget.message,
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        Flexible(
                          child: Visibility(
                            visible: widget.content != null,
                            child: widget.content ?? SizedBox.shrink(),
                          ),
                        ),
                        SizedBox(height: 36),
                        if (widget.confirmText != null)
                          ClMainButton(
                            type: MainButtonType.Danger,
                            text: widget.confirmText ?? '',
                            onTap: () {
                              widget.confirmAction?.call();
                              reverseAnimation();
                            },
                          ),
                        if (widget.cancelText != null) ...[
                          SizedBox(height: Paddings.padding5),
                          ClMainButton(
                            type: MainButtonType.Secondary,
                            text: widget.cancelText!,
                            onTap: () {
                              widget.cancelAction?.call();
                              reverseAnimation();
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _calculateDialogWidth(BuildContext context) {
    const double maxWidth = 420;
    final padding = widget.rightLeftPadding ?? 32;
    final screenWidth = MediaQuery.of(context).size.width - padding;
    return screenWidth.clamp(0, maxWidth);
  }
}
