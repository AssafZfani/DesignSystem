import 'package:flutter/material.dart';
import 'package:mobile_design/status/status.dart';
import 'package:mobile_design/utils/tips.dart';

class Statuses extends StatelessWidget {
  const Statuses({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system status'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the statuses,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1024-1540&t=9VjIusZFgcvIzu51-1',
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
                    0: FixedColumnWidth(100),
                    1: FixedColumnWidth(60),
                  },
                  children: [
                    ...List.generate(
                      StatusType.values.length,
                      (index) => TableRow(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(StatusType.values[index].name),
                          ),
                          Center(
                            child: ClStatus(type: StatusType.values[index]),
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
