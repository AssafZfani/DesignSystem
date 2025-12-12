import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_design/radio_button/radio_button.dart';
import 'package:mobile_design/radio_button/radio_button_item.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class RadioButtons extends StatelessWidget {
  const RadioButtons({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system radio button'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use Radio button / Radio button item,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=2555-785&m=dev',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [Title3('Radio button')]),
        ),
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: {
                  0: FixedColumnWidth(80),
                  1: FixedColumnWidth(80),
                  2: FixedColumnWidth(80),
                },
                children: [
                  TableRow(
                    children: [
                      SizedBox.shrink(),
                      Center(child: Text('Checked')),
                      Center(child: Text('Unchecked')),
                    ],
                  ),
                  ...List.generate(
                    RadioButtonState.values.length,
                    (index) => TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(RadioButtonState.values[index].name),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClRadioButton(
                              state: RadioButtonState.values[index],
                              isChecked: true,
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClRadioButton(
                              state: RadioButtonState.values[index],
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 36),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [Title3('Radio button-item')]),
        ),
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: {
                  0: FixedColumnWidth(80),
                  1: FixedColumnWidth(240),
                  2: FixedColumnWidth(100),
                  3: FixedColumnWidth(240),
                },
                children: [
                  TableRow(
                    children: [
                      SizedBox.shrink(),
                      Center(child: Text('Checked')),
                      SizedBox.shrink(),
                      Center(child: Text('Unchecked')),
                    ],
                  ),
                  ...List.generate(
                    RadioButtonState.values.length,
                    (index) => TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(RadioButtonState.values[index].name),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClRadioButtonItem(
                              state: RadioButtonState.values[index],
                              isChecked: true,
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                        SizedBox.shrink(),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClRadioButtonItem(
                              state: RadioButtonState.values[index],
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
