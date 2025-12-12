import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/text_button.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class TextButtons extends StatelessWidget {
  const TextButtons({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Center(child: Text('Design system text button')),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the text button,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=2993-18344&t=YqQjepghUHMpEeDJ-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        Column(
          children: [
            textButtonsTables(TextButtonType.Primary),
            SizedBox(height: 36),
            textButtonsTables(TextButtonType.Emphasize),
          ],
        ),
      ],
    ),
  );
}

Widget textButtonsTables(TextButtonType type) => SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      Column(
        children: [
          if (type == TextButtonType.Primary)
            Container(
              padding: EdgeInsets.only(left: 124),
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(border: Border.all()),
                child: Title4('Size - M'),
              ),
            ),
          SizedBox(height: 24),
          TextButtonTable(type: type),
        ],
      ),
      SizedBox(width: 60),
      Column(
        children: [
          if (type == TextButtonType.Primary)
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(border: Border.all()),
              child: Title4('Size - S'),
            ),
          SizedBox(height: 24),
          TextButtonTable(size: TextButtonSize.S, type: type),
        ],
      ),
    ],
  ),
);

class TextButtonTable extends StatelessWidget {
  final TextButtonSize size;
  final TextButtonType type;

  const TextButtonTable({
    super.key,
    this.size = TextButtonSize.M,
    this.type = TextButtonType.Primary,
  });

  @override
  Widget build(BuildContext context) => Table(
    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
    columnWidths: {
      0: FixedColumnWidth(size == TextButtonSize.M ? 124 : 0),
      1: FixedColumnWidth(88),
      2: FixedColumnWidth(88),
      3: FixedColumnWidth(88),
    },
    children: [
      TableRow(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 8, left: 8, bottom: 32),
            child: Title3(size == TextButtonSize.M ? type.name : ''),
          ),
          SizedBox.shrink(),
          SizedBox.shrink(),
          SizedBox.shrink(),
        ],
      ),
      TableRow(
        children: [
          SizedBox.shrink(),
          Center(child: Text('Both off')),
          Center(child: Text('Before')),
          Center(child: Text('After')),
        ],
      ),
      ...List.generate(
        TextButtonState.values.length,
        (index) => TableRow(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Center(
                    child: Text(
                      size == TextButtonSize.M
                          ? TextButtonState.values[index].name
                          : '',
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: size == TextButtonSize.M ? 22 : 24,
                vertical: 12,
              ),
              child: Container(
                height: 32,
                child: ClTextButton(
                  size: size,
                  type: type,
                  state: TextButtonState.values[index],
                  iconDirection: TextButtonIconDirection.BothOff,
                ),
              ),
            ),
            Container(
              height: 32,
              margin: EdgeInsets.all(12),
              child: Center(
                child: ClTextButton(
                  size: size,
                  type: type,
                  state: TextButtonState.values[index],
                  iconDirection: TextButtonIconDirection.Before,
                ),
              ),
            ),
            Container(
              height: 32,
              margin: EdgeInsets.all(12),
              child: Center(
                child: ClTextButton(
                  size: size,
                  type: type,
                  state: TextButtonState.values[index],
                  iconDirection: TextButtonIconDirection.After,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
