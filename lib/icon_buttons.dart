import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/icon_button.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class IconButtons extends StatelessWidget {
  const IconButtons({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Center(child: Text('Design system icon button')),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the icon button,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=2993-18344&t=YqQjepghUHMpEeDJ-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        iconButtonsTables(IconButtonType.Primary),
        SizedBox(height: 36),
        iconButtonsTables(IconButtonType.Ghost),
      ],
    ),
  );
}

Widget iconButtonsTables(IconButtonType type) => SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      Column(
        children: [
          if (type == IconButtonType.Primary)
            Padding(
              padding: EdgeInsets.only(left: 108),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(border: Border.all()),
                  child: Title4('Size - M'),
                ),
              ),
            ),
          SizedBox(height: 24),
          IconButtonTable(type: type),
        ],
      ),
      Column(
        children: [
          if (type == IconButtonType.Primary)
            Center(
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(border: Border.all()),
                child: Title4('Size - S'),
              ),
            ),
          SizedBox(height: 24),
          IconButtonTable(size: IconButtonSize.S, type: type),
        ],
      ),
    ],
  ),
);

class IconButtonTable extends StatelessWidget {
  final IconButtonSize size;
  final IconButtonType type;

  const IconButtonTable({
    super.key,
    this.size = IconButtonSize.M,
    this.type = IconButtonType.Primary,
  });

  @override
  Widget build(BuildContext context) => Table(
    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
    columnWidths: {
      0: FixedColumnWidth(size == IconButtonSize.M ? 108 : 0),
      1: FixedColumnWidth(size == IconButtonSize.M ? 116 : 94),
    },
    children: [
      TableRow(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 8, left: 8, bottom: 16),
            child: Title3(size == IconButtonSize.M ? type.name : ''),
          ),
          SizedBox.shrink(),
        ],
      ),
      TableRow(children: [SizedBox.shrink(), SizedBox.shrink()]),
      ...List.generate(
        IconButtonState.values.length,
        (index) => TableRow(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Center(
                    child: Text(
                      size == IconButtonSize.M
                          ? IconButtonState.values[index].name
                          : '',
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 40,
              margin: EdgeInsets.all(12),
              child: Center(
                child: ClIconButton(
                  size: size,
                  type: type,
                  state: IconButtonState.values[index],
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
