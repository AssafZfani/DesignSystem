import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class ClBadge extends StatelessWidget {
  final BadgeType type;
  final int? number;

  const ClBadge({super.key, this.type = BadgeType.Dot, this.number});

  @override
  Widget build(BuildContext context) => Container(
    decoration: ShapeDecoration(
      shape: StadiumBorder(side: BorderSide(color: Colors.white, width: 2)),
    ),
    child: type == BadgeType.Dot
        ? Badge(backgroundColor: DSColors.alert02, smallSize: 8, largeSize: 8)
        : Badge.count(
            count: number ?? 0,
            backgroundColor: DSColors.alert02,
            alignment: AlignmentDirectional.topEnd,
            textColor: DSColors.neutral_0,
            textStyle: TextStyle(
              fontSize: 12,
              height: 1,
              letterSpacing: 0,
              fontWeight: FontWeight.w600,
              fontVariations: [FontVariation.weight(510)],
            ),
          ),
  );
}

enum BadgeType { Dot, Numeric }
