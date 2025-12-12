import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class CornerRadiusDS extends StatelessWidget {
  final String token;
  final double cornerRadius;

  const CornerRadiusDS({
    super.key,
    required this.token,
    required this.cornerRadius,
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(token),
      SizedBox(height: 8),
      Container(
        height: 75,
        width: 100,
        decoration: BoxDecoration(
          color: DSColors.neutral_100,
          borderRadius: BorderRadius.circular(cornerRadius),
        ),
      ),
      SizedBox(height: 8),
      Text('${cornerRadius}px'),
    ],
  );
}
