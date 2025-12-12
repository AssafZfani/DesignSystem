import 'package:flutter/material.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Typography extends StatelessWidget {
  const Typography({super.key});

  final String text = 'דג סקרן שט לו בים זך ולפתע מצא חבורה נחמדה';

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system typographies'),
        SizedBox(height: 24),
        Tips(
          text:
              'We only use one font family for each platform\nAndroid - NotoSansHebrew\niOS - SF Hebrew\n\nIn order to use 1 of the typos,\nyou just need to mention the name of the class.\n\nFor example: Title1(\'Test\')',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=36-56&t=r5N7i0rskUhv1NxW-1',
        ),
        SizedBox(height: 24),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
              child: Table(
                columnWidths: {
                  0: FixedColumnWidth(160),
                  1: FixedColumnWidth(160),
                  2: FixedColumnWidth(160),
                  3: FixedColumnWidth(160),
                  4: FixedColumnWidth(480),
                },
                children: [
                  TableRow(
                    children: [
                      Title5('Token'),
                      Title5('Font Size'),
                      Title5('Font Weight'),
                      Title5('Line Height'),
                      Title5('Example'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-1'),
                      Text('32'),
                      Text('Bold (700)'),
                      Text('38'),
                      Title1('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-2'),
                      Text('26'),
                      Text('Bold (700)'),
                      Text('30'),
                      Title2('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-3'),
                      Text('22'),
                      Text('Bold (700)'),
                      Text('26'),
                      Title3('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-4'),
                      Text('18'),
                      Text('Semibold (590)'),
                      Text('24'),
                      Title4('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-5'),
                      Text('16'),
                      Text('Semibold (590)'),
                      Text('24'),
                      Title5('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Title-6'),
                      Text('14'),
                      Text('Semibold (590)'),
                      Text('20'),
                      Title6('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body1-Default'),
                      Text('16'),
                      Text('Regular (400)'),
                      Text('24'),
                      Body1_Default('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body1-Accent'),
                      Text('16'),
                      Text('Medium (510)'),
                      Text('24'),
                      Body1_Accent('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body2-Default'),
                      Text('14'),
                      Text('Regular (400)'),
                      Text('20'),
                      Body2_Default('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body2-Accent'),
                      Text('14'),
                      Text('Medium (510)'),
                      Text('20'),
                      Body2_Accent('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body3-Default'),
                      Text('12'),
                      Text('Regular (400)'),
                      Text('16'),
                      Body3_Default('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body3-Accent'),
                      Text('12'),
                      Text('Medium (510)'),
                      Text('16'),
                      Body3_Accent('$text'),
                    ],
                  ),
                  TableRow(
                    children: [
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                      SizedBox(height: 8),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text('Body3-Emphasize'),
                      Text('12'),
                      Text('Semibold (590)'),
                      Text('16'),
                      Body3_Emphasize('$text'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
