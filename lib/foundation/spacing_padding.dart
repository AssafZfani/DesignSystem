import 'package:flutter/material.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/margins/padding_ds.dart';
import 'package:mobile_design/margins/spacing.dart';
import 'package:mobile_design/margins/spacing_ds.dart';
import 'package:mobile_design/utils/tips.dart';

class SpacingPadding extends StatelessWidget {
  const SpacingPadding({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system spacing & padding'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use 1 of the spacing & padding,\nyou just need to mention the name of the class and the token.\n\nFor example: Paddings.padding1',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=806-1217&t=6YnUP0lf7AJ4vtV0-1',
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SpacingDS(token: 'spacing-01', spacing: Spacings.spacing1),
              SpacingDS(token: 'spacing-02', spacing: Spacings.spacing2),
              SpacingDS(token: 'spacing-03', spacing: Spacings.spacing3),
              SpacingDS(token: 'spacing-04', spacing: Spacings.spacing4),
              SpacingDS(token: 'spacing-05', spacing: Spacings.spacing5),
              SpacingDS(token: 'spacing-06', spacing: Spacings.spacing6),
              SpacingDS(token: 'spacing-07', spacing: Spacings.spacing7),
            ],
          ),
        ),
        SizedBox(height: 24),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PaddingDS(token: 'padding-01', padding: Paddings.padding1),
              PaddingDS(token: 'padding-02', padding: Paddings.padding2),
              PaddingDS(token: 'padding-03', padding: Paddings.padding3),
              PaddingDS(token: 'padding-04', padding: Paddings.padding4),
              PaddingDS(token: 'padding-05', padding: Paddings.padding5),
              PaddingDS(token: 'padding-06', padding: Paddings.padding6),
              PaddingDS(token: 'padding-07', padding: Paddings.padding7),
              PaddingDS(token: 'padding-08', padding: Paddings.padding8),
              PaddingDS(token: 'padding-09', padding: Paddings.padding9),
            ],
          ),
        ),
      ],
    ),
  );
}
