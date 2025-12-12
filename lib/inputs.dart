import 'package:flutter/material.dart';
import 'package:mobile_design/inputs/input.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Inputs extends StatelessWidget {
  const Inputs({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system input'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the inputs,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1629-23169&t=XQQqtJqfvR2DmJQE-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        buildInputTable('Input', 'טקסט'),
        SizedBox(height: 24),
        buildInputTable('Chat Input', 'תוכן ההודעה', type: InputType.Chat),
      ],
    ),
  );
}

Widget buildInputTable(
  String title,
  String text, {
  InputType type = InputType.Primary,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Title3(title),
    ),
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            child: Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: {
                0: FixedColumnWidth(100),
                1: FixedColumnWidth(300),
                2: FixedColumnWidth(60),
                3: FixedColumnWidth(300),
              },
              children: [
                TableRow(
                  children: [
                    SizedBox.shrink(),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          type == InputType.Chat ? 'Placeholder' : 'Empty',
                        ),
                      ),
                    ),
                    SizedBox.shrink(),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Filled'),
                      ),
                    ),
                  ],
                ),
                ...List.generate(
                  InputState.values.length -
                      (type != InputType.Primary ? 1 : 0),
                  (index) => TableRow(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              InputState.values[index].name == 'Active' &&
                                      type == InputType.Chat
                                  ? 'Focus'
                                  : InputState.values[index].name,
                            ),
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                      Column(
                        children: [
                          ClInput(
                            type: type,
                            state: InputState.values[index],
                            hint: text,
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                      SizedBox.shrink(),
                      Column(
                        children: [
                          ClInput(
                            type: type,
                            state: InputState.values[index],
                            text: text,
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);
