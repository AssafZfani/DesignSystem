import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_design/checkbox/checkbox.dart';
import 'package:mobile_design/checkbox/checkbox_item.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Checkboxes extends StatelessWidget {
  const Checkboxes({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system check box'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use Checkbox / Checkbox item,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=1002-271&m=dev',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [Title3('Checkbox')]),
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
                    CheckBoxState.values.length,
                    (index) => TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(CheckBoxState.values[index].name),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClCheckbox(
                              state: CheckBoxState.values[index],
                              isChecked: true,
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClCheckbox(
                              state: CheckBoxState.values[index],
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
          child: Row(children: [Title3('Checkbox-item')]),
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
                    CheckBoxState.values.length,
                    (index) => TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(CheckBoxState.values[index].name),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClCheckboxItem(
                              state: CheckBoxState.values[index],
                              isChecked: true,
                              isEnabled: index != 1,
                            ),
                          ),
                        ),
                        SizedBox.shrink(),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: ClCheckboxItem(
                              state: CheckBoxState.values[index],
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
