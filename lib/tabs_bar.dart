import 'package:flutter/material.dart';
import 'package:mobile_design/radio_button/radio_button.dart';
import 'package:mobile_design/tab_bar_view/tab_bar.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class TabsBar extends StatefulWidget {
  const TabsBar({super.key});

  @override
  State<TabsBar> createState() => _TabsBarState();
}

class _TabsBarState extends State<TabsBar> {
  bool _isRight = false;

  int _badgeCount = 1;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(height: 24),
      Text('Design system tabs bar'),
      SizedBox(height: 24),
      Tips(
        text:
            'In order to use the tab bar view,\nyou just need to mention the name of the class.',
        link:
            'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=1629-23169&t=XQQqtJqfvR2DmJQE-1',
      ),
      SizedBox(height: 60),
      _buildLanguageSelector(),
      SizedBox(height: 24),
      Expanded(
        child: SizedBox(
          width: 250,
          child: ClTabBar(
            items: [
              TabItemData(
                title: _isRight ? 'טאב ראשון' : 'First tab',
                badgeCount: 0,
              ),
              TabItemData(
                title: _isRight ? 'טאב שני' : 'Second tab',
                badgeCount: _badgeCount,
              ),
            ],
            onTap: (_) => setState(() => _badgeCount = _badgeCount + 1),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Image.asset('lib/assets/images/temp_1.png'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Image.asset('lib/assets/images/temp_2.png'),
              ),
            ],
            isRight: _isRight,
          ),
        ),
      ),
      SizedBox(height: 24),
    ],
  );

  Widget _buildLanguageSelector() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ClRadioButton(
        isChecked: !_isRight,
        onPressed: (value) => setState(() => _isRight = !_isRight),
      ),
      SizedBox(width: 8),
      Body1_Default('אנגלית'),
      SizedBox(width: 100),
      ClRadioButton(
        isChecked: _isRight,
        onPressed: (value) => setState(() => _isRight = !_isRight),
      ),
      SizedBox(width: 8),
      Body1_Default('עברית'),
    ],
  );
}
