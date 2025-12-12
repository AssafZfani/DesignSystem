import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class HardLevel1 extends BoxShadow {
  HardLevel1()
    : super(
        color: Colors.black.withValues(alpha: 0.2),
        offset: Offset(0, 4),
        blurRadius: 12,
      );
}

class SoftLevel1 extends BoxShadow {
  SoftLevel1()
    : super(
        color: DSColors.neutral_900.withValues(alpha: 0.08),
        offset: Offset(0, 4),
        blurRadius: 60,
      );
}

class SoftLevel2 extends BoxShadow {
  SoftLevel2()
    : super(
        color: Colors.black.withValues(alpha: 0.2),
        offset: Offset(0, 8),
        blurRadius: 65,
      );
}

class LightGlow extends BoxShadow {
  LightGlow()
    : super(
        color: Colors.white.withValues(alpha: 0.8),
        offset: Offset(0, 20),
        blurRadius: 24,
        spreadRadius: 32,
      );
}

class DarkGlow1 extends BoxShadow {
  DarkGlow1()
    : super(
        color: Colors.white.withValues(alpha: 0.8),
        offset: Offset(0, 20),
        blurRadius: 24,
        spreadRadius: 32,
      );
}

class DarkGlow2 extends BoxShadow {
  DarkGlow2()
    : super(
        color: Colors.black.withValues(alpha: 0.3),
        offset: Offset(0, 8),
        blurRadius: 24,
      );
}
