import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/elevations/elevations.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Elevation extends StatelessWidget {
  const Elevation({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system elevations'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use 1 of the elevations,\nyou just need to mention the name of the class and add it to BoxDecoration.boxShadow.\n\nFor example: Container(decoration: BoxDecoration(boxShadow: [HardLevel1()],),)',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=799-5535&t=6YnUP0lf7AJ4vtV0-1',
        ),
        SizedBox(height: 60),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Container(
                width: 120,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    color: DSColors.neutral_0,
                    boxShadow: [HardLevel1()],
                  ),
                  child: Center(child: Body1_Accent('hard-level 1')),
                ),
              ),
              SizedBox(width: 120),
              Container(
                width: 120,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    color: DSColors.neutral_0,
                    boxShadow: [SoftLevel1()],
                  ),
                  child: Center(child: Body1_Accent('soft-level 1')),
                ),
              ),
              SizedBox(width: 120),
              Container(
                width: 120,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    color: DSColors.neutral_0,
                    boxShadow: [SoftLevel2()],
                  ),
                  child: Center(child: Body1_Accent('soft-level 2')),
                ),
              ),
              SizedBox(width: 120),
              Container(
                width: 120,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 3, color: DSColors.neutral_50),
                    color: DSColors.neutral_0,
                    boxShadow: [LightGlow()],
                  ),
                  child: Center(child: Body1_Accent('light-glow')),
                ),
              ),
              SizedBox(width: 120),
              Container(
                width: 120,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    color: DSColors.neutral_0,
                    boxShadow: [DarkGlow1(), DarkGlow2()],
                  ),
                  child: Center(child: Body1_Accent('dark-glow')),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
