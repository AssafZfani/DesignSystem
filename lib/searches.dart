import 'package:flutter/material.dart';
import 'package:mobile_design/inputs/input.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Searches extends StatelessWidget {
  const Searches({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system search input'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the searches,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1768-10142&t=MBroaaWNFt6DA2vj-1',
          withPressedState: true,
        ),
        SizedBox(height: 60),
        buildSearchTable(InputType.Search),
        SizedBox(height: 24),
        buildSearchTable(InputType.Search_Filter),
        SizedBox(height: 24),
      ],
    ),
  );

  Widget buildSearchTable(InputType type) {
    List<String> states = ['Empty', 'Focus', 'Active', 'Filled', 'Disabled'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Title3(type.name.replaceAll('_', ' ')),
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
                  },
                  children: [
                    TableRow(
                      children: [SizedBox(height: 24), SizedBox(height: 24)],
                    ),
                    ...states.map(
                      (state) => TableRow(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(12),
                                child: Text(state),
                              ),
                              SizedBox(height: 24),
                            ],
                          ),
                          Column(
                            children: [
                              ClInput(
                                state: getInputState(state),
                                type: type,
                                hint: 'חיפוש ספק או מוצר',
                                text: state == 'Active' || state == 'Filled'
                                    ? 'חיפוש ספק או מוצר'
                                    : null,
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
  }

  InputState getInputState(String state) {
    switch (state) {
      case 'Focus':
      case 'Active':
        return InputState.Active;
      case 'Disabled':
        return InputState.Disabled;
    }
    return InputState.Default;
  }
}
