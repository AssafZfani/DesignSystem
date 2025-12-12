import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class ClStatus extends StatelessWidget {
  final StatusSize size;
  final StatusType type;

  const ClStatus({
    super.key,
    this.size = StatusSize.S,
    this.type = StatusType.Default,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size == StatusSize.S ? 10 : 12,
    height: size == StatusSize.S ? 10 : 12,
    decoration: BoxDecoration(color: getColor(), shape: BoxShape.circle),
  );

  Color getColor() => switch (type) {
    StatusType.Success => DSColors.success02,
    StatusType.Alert => DSColors.alert02,
    StatusType.Default => DSColors.default02,
  };
}

enum StatusSize { S, M }

enum StatusType { Success, Alert, Default }
