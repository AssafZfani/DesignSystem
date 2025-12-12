import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/collapse_button.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class CollapseButtons extends StatelessWidget {
  const CollapseButtons({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Center(child: Text('Design system collapse button')),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the collapse button,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=2993-18344&t=YqQjepghUHMpEeDJ-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        CollapseButtonTable(),
      ],
    ),
  );
}

class CollapseButtonTable extends StatelessWidget {
  const CollapseButtonTable({super.key});

  @override
  Widget build(BuildContext context) => Table(
    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
    columnWidths: {
      0: FixedColumnWidth(100),
      1: FixedColumnWidth(100),
      2: FixedColumnWidth(100),
    },
    children: [
      TableRow(
        children: [
          SizedBox.shrink(),
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(border: Border.all()),
            child: Title4('Size - M', textAlign: TextAlign.center),
          ),
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(border: Border.all()),
            child: Title4('Size - S', textAlign: TextAlign.center),
          ),
        ],
      ),
      TableRow(
        children: [
          Container(margin: EdgeInsets.all(12), child: Text('Collapsed')),
          ClCollapseButton(showMore: true),
          ClCollapseButton(size: CollapseButtonSize.S, showMore: true),
        ],
      ),
      TableRow(
        children: [
          Container(margin: EdgeInsets.all(12), child: Text('Expended')),
          ClCollapseButton(),
          ClCollapseButton(size: CollapseButtonSize.S),
        ],
      ),
    ],
  );
}
