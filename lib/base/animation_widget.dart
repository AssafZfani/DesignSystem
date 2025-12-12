import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';

abstract class AnimationWidget extends StatefulWidget {
  final bool isEnabled;

  AnimationWidget({Key? key, this.isEnabled = true}) : super(key: key);
}

abstract class AnimationWidgetState<T extends AnimationWidget> extends State<T>
    with TickerProviderStateMixin {
  late final AnimationController controllerDown;
  late final AnimationController controllerCancel;
  late final Animation<double> animationDown;
  late final Animation<double> animationCancel;

  bool isPressed = false;
  double startScale = 0.94;
  late VoidCallback onTap;
  late Widget child;
  FocusNode? focusNode;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _initializeAnimations();
    controllerCancel.forward();
  }

  void _initializeControllers() {
    controllerDown = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    controllerCancel = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  void _initializeAnimations() {
    animationDown = Tween<double>(begin: 1.0, end: startScale).animate(
      CurvedAnimation(parent: controllerDown, curve: Curves.easeOutQuint),
    );

    animationCancel = Tween<double>(begin: startScale, end: 1.0).animate(
      CurvedAnimation(parent: controllerCancel, curve: Curves.easeOutQuint),
    );
  }

  @override
  void dispose() {
    controllerDown.dispose();
    controllerCancel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      splashColor: Colors.transparent,
      highlightColor: startScale == 0.99 && widget.isEnabled
          ? DSColors.bg_pressed04
          : Colors.transparent,
      hoverColor: Colors.transparent,
      onTapDown: _onTapDown,
      onTapCancel: _onTapCancel,
      onTap: onTap,
      child: child,
    ),
  );

  void _onTapDown(_) {
    if (!widget.isEnabled || (focusNode != null && focusNode!.hasFocus)) return;
    setState(() {
      isPressed = true;
    });
    controllerCancel.reset();
    controllerDown.forward();
  }

  void _onTapCancel() {
    if (!widget.isEnabled || (focusNode != null && focusNode!.hasFocus)) return;
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
  }
}

extension WidgetAnimationExtension on Widget {
  Widget scaleAnimation({
    bool isPressed = false,
    required Animation<double> animationDown,
    required Animation<double> animationCancel,
  }) => ScaleTransition(
    scale: isPressed ? animationDown : animationCancel,
    child: this,
  );

  Widget colorAnimation({
    required Color color,
    required Color borderColor,
    double? width,
    double? height,
    required EdgeInsetsGeometry padding,
    double borderWidth = 2,
  }) => AnimatedContainer(
    width: width,
    height: height,
    duration: const Duration(milliseconds: 200),
    curve: Curves.easeOutQuint,
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(Paddings.padding7),
      border: borderWidth == 0
          ? null
          : Border.all(color: borderColor, width: borderWidth),
    ),
    child: this,
  );
}
