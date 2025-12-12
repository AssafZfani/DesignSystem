import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/main_button.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class MainButtons extends StatelessWidget {
  const MainButtons({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system main button'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the main button,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=2993-18344&t=YqQjepghUHMpEeDJ-1',
          withPressedState: true,
          withSpinnerState: true,
        ),
        SizedBox(height: 60),
        mainButtonsTables(MainButtonType.Primary),
        SizedBox(height: 36),
        mainButtonsTables(MainButtonType.Secondary),
        SizedBox(height: 36),
        mainButtonsTables(MainButtonType.Tertiary),
        SizedBox(height: 36),
        mainButtonsTables(MainButtonType.Danger),
        SizedBox(height: 36),
        mainButtonsTables(MainButtonType.Warning),
      ],
    ),
  );
}

Widget mainButtonsTables(MainButtonType type) => SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      Column(
        children: [
          if (type == MainButtonType.Primary)
            Container(
              padding: EdgeInsets.only(left: 248, right: 164),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(border: Border.all()),
                  child: Title4('Size - M'),
                ),
              ),
            ),
          SizedBox(height: 24),
          MainButtonTable(type: type),
        ],
      ),
      SizedBox(width: 60),
      Column(
        children: [
          if (type == MainButtonType.Primary)
            Container(
              padding: EdgeInsets.only(left: 94, right: 116),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(border: Border.all()),
                  child: Title4('Size - S'),
                ),
              ),
            ),
          SizedBox(height: 24),
          MainButtonTable(size: MainButtonSize.S, type: type),
        ],
      ),
    ],
  ),
);

class MainButtonTable extends StatelessWidget {
  final MainButtonSize size;
  final MainButtonType type;

  const MainButtonTable({
    super.key,
    this.size = MainButtonSize.M,
    this.type = MainButtonType.Primary,
  });

  @override
  Widget build(BuildContext context) => Table(
    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
    columnWidths: {
      0: FixedColumnWidth(size == MainButtonSize.M ? 132 : 0),
      1: FixedColumnWidth(size == MainButtonSize.M ? 116 : 86),
      2: FixedColumnWidth(size == MainButtonSize.M ? 140 : 102),
      3: FixedColumnWidth(size == MainButtonSize.M ? 140 : 102),
      4: FixedColumnWidth(size == MainButtonSize.M ? 164 : 118),
    },
    children: [
      TableRow(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 8, left: 8, bottom: 32),
            child: Title3(size == MainButtonSize.M ? type.name : ''),
          ),
          SizedBox.shrink(),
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
          Center(child: Text('Both on')),
        ],
      ),
      ...List.generate(
        MainButtonState.values.length,
        (index) => TableRow(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Center(
                    child: Text(
                      size == MainButtonSize.M
                          ? MainButtonState.values[index].name
                          : '',
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 48,
              margin: EdgeInsets.all(12),
              child: Center(
                child: ClMainButton(
                  size: size,
                  type: type,
                  state: MainButtonState.values[index],
                  iconDirection: MainButtonIconDirection.BothOff,
                ),
              ),
            ),
            MainButtonState.values[index] == MainButtonState.Spinner
                ? SizedBox.shrink()
                : Container(
                    height: 48,
                    margin: EdgeInsets.all(12),
                    child: Center(
                      child: ClMainButton(
                        size: size,
                        type: type,
                        state: MainButtonState.values[index],
                        iconDirection: MainButtonIconDirection.Before,
                      ),
                    ),
                  ),
            MainButtonState.values[index] == MainButtonState.Spinner
                ? SizedBox.shrink()
                : Container(
                    height: 48,
                    margin: EdgeInsets.all(12),
                    child: Center(
                      child: ClMainButton(
                        size: size,
                        type: type,
                        state: MainButtonState.values[index],
                        iconDirection: MainButtonIconDirection.After,
                      ),
                    ),
                  ),
            MainButtonState.values[index] == MainButtonState.Spinner
                ? SizedBox.shrink()
                : Container(
                    height: 48,
                    margin: EdgeInsets.symmetric(horizontal: 12),
                    child: Center(
                      child: ClMainButton(
                        size: size,
                        type: type,
                        state: MainButtonState.values[index],
                        iconDirection: MainButtonIconDirection.BothOn,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    ],
  );
}
