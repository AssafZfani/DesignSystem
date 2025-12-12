import 'package:flutter/material.dart';
import 'package:mobile_design/colors/color_groups.dart';
import 'package:mobile_design/colors/colors_palette.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Semantic extends StatelessWidget {
  const Semantic({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system semantic colors'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use 1 of the colors,\nyou just need to mention the name of the class & the color name.\n\nFor example: DSColors.border00.',
          link:
              'https://www.figma.com/design/BJiZzC0FFXWKAMhKy6EPxU/%F0%9F%8E%A8-Colors?node-id=205-193&t=T6eTWgmY2sHlBGfX-1',
        ),
        SizedBox(height: 60),
        ...getColorsPalettes(),
      ],
    ),
  );

  List<Widget> getColorsPalettes() {
    List<Widget> widgets = [];
    for (int i = 0; i < colorsMatrix.length; i++) {
      widgets.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 36),
              child: Title3(semanticColorsGroups[i]),
            ),
            ColorsPalette(colorsMatrix[i], colorsMatrixTexts[i], spread: false),
          ],
        ),
      );
    }
    return widgets;
  }
}
