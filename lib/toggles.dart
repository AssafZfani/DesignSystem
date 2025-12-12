import 'package:flutter/material.dart';
import 'package:mobile_design/toggle/toggle.dart';
import 'package:mobile_design/utils/tips.dart';

class Toggles extends StatelessWidget {
  const Toggles({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system toggle'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the toggles,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1908-12920&t=eRhvW55lfO5NgQam-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Container(
                child: Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  columnWidths: {
                    0: FixedColumnWidth(120),
                    1: FixedColumnWidth(60),
                    2: FixedColumnWidth(60),
                    3: FixedColumnWidth(60),
                  },
                  children: [
                    TableRow(
                      children: [
                        SizedBox.shrink(),
                        Center(
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('On'),
                          ),
                        ),
                        SizedBox.shrink(),
                        Center(
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Off'),
                          ),
                        ),
                      ],
                    ),
                    ...List.generate(
                      ToggleState.values.length,
                      (index) => TableRow(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(12),
                                child: Text(ToggleState.values[index].name),
                              ),
                              SizedBox(height: 24),
                            ],
                          ),
                          Column(
                            children: [
                              Center(
                                child: ClToggle(
                                  state: ToggleState.values[index],
                                ),
                              ),
                              SizedBox(height: 24),
                            ],
                          ),
                          SizedBox.shrink(),
                          Column(
                            children: [
                              Center(
                                child: ClToggle(
                                  isOn: false,
                                  state: ToggleState.values[index],
                                ),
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
    ),
  );
}
