import 'package:flutter/material.dart';
import 'package:mobile_design/badge/badge.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/utils/tips.dart';

class Badges extends StatefulWidget {
  const Badges({super.key});

  @override
  State<Badges> createState() => _BadgesState();
}

class _BadgesState extends State<Badges> {
  int count = 0;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system badge'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use one of the badges,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=3219-93832&t=pnTcbfwk5y3eYg7v-1',
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Container(
                height: 88,
                width: 160,
                color: DSColors.bg05,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    columnWidths: {
                      0: FixedColumnWidth(100),
                      1: FixedColumnWidth(60),
                    },
                    children: [
                      TableRow(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Dot'),
                          ),
                          Center(child: ClBadge()),
                        ],
                      ),
                      TableRow(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Numeric'),
                          ),
                          Center(
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  count++;
                                });
                              },
                              child: ClBadge(
                                type: BadgeType.Numeric,
                                number: count,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
