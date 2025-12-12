import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class PaddingDS extends StatelessWidget {
  final String token;
  final double padding;

  const PaddingDS({super.key, required this.token, required this.padding});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(token),
      SizedBox(height: 8),
      Container(
        height: 75,
        width: 75,
        decoration: BoxDecoration(
          color: DSColors.neutral_100,
          border: Border.all(width: padding),
        ),
      ),
      SizedBox(height: 8),
      Text('${padding}px'),
    ],
  );
}
