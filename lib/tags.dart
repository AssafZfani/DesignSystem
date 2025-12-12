import 'package:flutter/material.dart';
import 'package:mobile_design/tag/tag.dart';
import 'package:mobile_design/utils/tips.dart';

class Tags extends StatelessWidget {
  const Tags({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system tag'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the tags,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1036-1627&t=8nZ1ohcxEhkFpqme-1',
          withNotice: true,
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
                            child: Text('Light'),
                          ),
                        ),
                        SizedBox.shrink(),
                        Center(
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Dark'),
                          ),
                        ),
                      ],
                    ),
                    ...List.generate(
                      TagType.values.length,
                      (index) => TableRow(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(TagType.values[index].name),
                          ),
                          Center(child: ClTag(type: TagType.values[index])),
                          SizedBox.shrink(),
                          Center(
                            child: ClTag(
                              appearance: TagAppearance.Dark,
                              type: TagType.values[index],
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
        ),
      ],
    ),
  );
}
