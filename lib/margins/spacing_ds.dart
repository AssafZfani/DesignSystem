import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class SpacingDS extends StatelessWidget {
  final String token;
  final double spacing;

  const SpacingDS({super.key, required this.token, required this.spacing});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(token),
      SizedBox(height: 8),
      Row(
        children: [
          Container(height: 25, width: 25, color: DSColors.neutral_100),
          SizedBox(width: spacing),
          Container(height: 25, width: 25, color: DSColors.neutral_100),
        ],
      ),
      SizedBox(height: 8),
      Text('${spacing}px'),
    ],
  );
}
