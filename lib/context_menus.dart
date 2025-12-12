import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/context_menu/context_menu.dart';
import 'package:mobile_design/context_menu/context_menu_item.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class ContextMenus extends StatelessWidget {
  const ContextMenus({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system context menu'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use context menu / context menu item,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=954-11441&p=f&t=lFnWxTkmnSSCCmET-0',
        ),
        SizedBox(height: 60),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Body1_Default('Regular'),
                SizedBox(
                  width: 30,
                  height: 30,
                  child: ClContextMenu(
                    child: Icon(Icons.add),
                    items: _generateRegularItems(),
                    isRight: true,
                  ),
                ),
              ],
            ),
            SizedBox(width: 24),
            Row(
              children: [
                Body1_Default('Checked'),
                SizedBox(
                  width: 30,
                  height: 30,
                  child: ClContextMenu(
                    child: Icon(Icons.add),
                    items: _generateCheckedItems(),
                    isRight: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );

  List<ClContextMenuItem> _generateCheckedItems() => [
    ClContextMenuItem.checked(
      title: 'Checked',
      suffixIcon: Svgs.filter,
      onPressed: () {},
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      suffixIcon: Svgs.filter,
      onPressed: () {},
      isChecked: true,
      isAlert: true,
      isBigDivider: true,
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      suffixIcon: Svgs.filter,
      onPressed: () {},
      isChecked: true,
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      isLocked: true,
      onPressed: () {},
      isChecked: true,
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      onPressed: () {},
      isChecked: true,
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      suffixIcon: Svgs.filter,
      onPressed: () {},
      isChecked: true,
    ),
    ClContextMenuItem.checked(
      title: 'Checked',
      onPressed: () {},
      isEnabled: false,
    ),
  ];

  List<ClContextMenuItem> _generateRegularItems() => [
    ClContextMenuItem(title: 'טקסט', isLocked: true, onPressed: () {}),
    ClContextMenuItem(
      title: 'טקסט',
      suffixIcon: null,
      isCheckable: false,
      isChecked: false,
      isLocked: false,
      isAlert: false,
      isBigDivider: true,
      onPressed: () {},
    ),
    ClContextMenuItem(
      title: 'טקסט',
      suffixIcon: Svgs.arrow_down,
      prefixIcon: Svgs.arrow_down,
      prefixIconColor: DSColors.alternative05,
      isCheckable: false,
      isChecked: false,
      isLocked: false,
      isAlert: true,
      isBigDivider: false,
      onPressed: () {},
      suffixIconColor: Colors.red,
    ),
    ClContextMenuItem(
      title: 'טקסט',
      suffixIcon: Svgs.filter,
      isCheckable: true,
      isChecked: false,
      isLocked: false,
      isAlert: false,
      isBigDivider: false,
      onPressed: () {},
    ),
    ClContextMenuItem(
      title: 'טקסט',
      suffixIcon: Svgs.filter,
      isCheckable: true,
      isChecked: true,
      isLocked: false,
      isAlert: false,
      isBigDivider: false,
      onPressed: () {},
    ),
    ClContextMenuItem(
      title: 'Alert',
      suffixIcon: Svgs.filter,
      isCheckable: true,
      isChecked: true,
      isAlert: true,
      onPressed: () {},
    ),
    ClContextMenuItem(
      title: 'Locked',
      suffixIcon: Svgs.filter,
      isLocked: true,
      onPressed: () {},
    ),
    ClContextMenuItem(
      title: 'Disabled',
      suffixIcon: Svgs.filter,
      onPressed: () {},
      isEnabled: false,
    ),
  ];
}
