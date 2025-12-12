import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

OverlayEntry? _overlayEntry;

class CoachMark extends StatefulWidget {
  final GlobalKey targetKey;
  final Widget anchor;
  final String title;
  final String message;
  final Color bgColor;
  final bool isRight;

  const CoachMark({
    super.key,
    required this.targetKey,
    required this.anchor,
    required this.title,
    required this.message,
    required this.bgColor,
    required this.isRight,
  });

  @override
  State<CoachMark> createState() => _CoachMarkState();
}

class _CoachMarkState extends State<CoachMark>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  Offset _offset = Offset.zero;
  Size _size = Size.zero;
  double? _tooltipWidth;
  final GlobalKey _tooltipKey = GlobalKey();

  static const Duration _openDuration = Duration(milliseconds: 500);
  static const Duration _closeDuration = Duration(milliseconds: 300);
  static const Cubic _easeOutBack = Cubic(0.15, 1.31, 0.14, 0.98);
  static const Cubic _easeInCubic = Cubic(0.55, 0.055, 0.675, 0.19);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: _openDuration,
      reverseDuration: _closeDuration,
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animController,
      curve: _easeOutBack,
      reverseCurve: _easeInCubic,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderBox =
          widget.targetKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        setState(() {
          _offset = renderBox.localToGlobal(Offset.zero);
          _size = renderBox.size;
        });

        final tooltipBox =
            _tooltipKey.currentContext?.findRenderObject() as RenderBox?;
        if (tooltipBox != null) {
          _tooltipWidth = tooltipBox.size.width;
        }
        _animController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animController.value = 0;
    _animController.dispose();
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      GestureDetector(
        onTap: _removeOverlay,
        child: Container(color: Colors.black.withValues(alpha: 0.3)),
      ),
      Positioned(
        top: _offset.dy,
        left: _offset.dx,
        child: AnimatedBuilder(
          animation: _animController,
          builder: (context, child) => Opacity(
            opacity: _fadeAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: widget.anchor,
            ),
          ),
        ),
      ),
      Positioned(
        top: _offset.dy + _size.height + 8,
        left: _offset.dx + _size.width / 2 - (_tooltipWidth ?? 0) / 2,
        child: Material(
          color: Colors.transparent,
          child: AnimatedBuilder(
            animation: _animController,
            builder: (context, child) => Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Svgs.caret,
                      width: 12,
                      height: 7,
                      colorFilter: ColorFilter.mode(
                        widget.bgColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    Container(
                      key: _tooltipKey,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: widget.bgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Directionality(
                        textDirection: widget.isRight
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Title5(widget.title, color: DSColors.neutral_0),
                            Body1_Default(
                              widget.message,
                              color: DSColors.neutral_0,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );

  void _removeOverlay() {
    _animController.reverse().then((_) {
      if (_overlayEntry != null) {
        _overlayEntry?.remove();
        _overlayEntry = null;
      }
    });
  }
}

void showCoachMark({
  required BuildContext context,
  required GlobalKey key,
  required Widget anchor,
  required String title,
  required String message,
  required Color bgColor,
  required bool isRight,
}) {
  _overlayEntry = OverlayEntry(
    builder: (_) => CoachMark(
      targetKey: key,
      anchor: anchor,
      title: title,
      message: message,
      bgColor: bgColor,
      isRight: isRight,
    ),
  );
  Overlay.of(context).insert(_overlayEntry!);
}

void hideCoachMark() {
  _overlayEntry?.remove();
  _overlayEntry = null;
}
