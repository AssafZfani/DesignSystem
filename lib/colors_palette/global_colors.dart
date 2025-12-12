import 'package:flutter/material.dart';
import 'package:mobile_design/colors/color_groups.dart';
import 'package:mobile_design/colors/colors_palette.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class GlobalColors extends StatelessWidget {
  const GlobalColors({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Center(child: Text('Design system colors')),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use 1 of the colors,\nyou just need to mention the name of the class & the color name.\n\nFor example: DSColors.neutral_0.',
          link:
              'https://www.figma.com/design/BJiZzC0FFXWKAMhKy6EPxU/%F0%9F%8E%A8-Colors?node-id=205-193&t=T6eTWgmY2sHlBGfX-1',
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[0]),
        ),
        ColorsPalette(redColors, redColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[1]),
        ),
        ColorsPalette(greenColors, greenColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[2]),
        ),
        ColorsPalette(blueColors, blueColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[3]),
        ),
        ColorsPalette(orangeColors, orangeColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[4]),
        ),
        ColorsPalette(neutralColors, neutralColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[5]),
        ),
        ColorsPalette(brandColors, brandColorsTexts),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: Title3(globalColorsGroups[6]),
        ),
        ColorsPalette(extendedColors, extendedColorsTexts, expanded: true),
      ],
    ),
  );
}
