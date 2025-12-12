import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/tab_bar_view/widget/slider_view.dart';
import 'package:mobile_design/tab_bar_view/widget/tab_bar_container.dart';

class TabItemData {
  final String title;
  final int badgeCount;

  TabItemData({required this.title, this.badgeCount = 0});
}

class ClTabBar extends StatefulWidget {
  final List<TabItemData> items;
  final List<Widget> children;
  final Function(int index) onTap;
  final bool isRight;
  final int initialIndex;

  ClTabBar.withTitle({
    Key? key,
    required List<String> title,
    required this.onTap,
    required this.children,
    required this.isRight,
    this.initialIndex = 0,
  }) : assert(
         title.length == children.length,
         'Title and children lists must have the same length',
       ),
       items = title.map((e) => TabItemData(title: e)).toList(),
       super(key: key);

  const ClTabBar({
    Key? key,
    required this.items,
    required this.onTap,
    required this.children,
    required this.isRight,
    this.initialIndex = 0,
  }) : assert(
         items.length == children.length,
         'Items and children lists must have the same length',
       ),
       super(key: key);

  @override
  State<ClTabBar> createState() => _ClTabBarState();
}

class _ClTabBarState extends State<ClTabBar>
    with AutomaticKeepAliveClientMixin {
  late int _currentTab;

  @override
  bool get wantKeepAlive => false;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialIndex;
  }

  @override
  void didUpdateWidget(covariant ClTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialIndex != widget.initialIndex &&
        widget.initialIndex != _currentTab) {
      setState(() {
        _currentTab = widget.initialIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        ClTabBarContainer(
          currentTab: _currentTab,
          items: widget.items,
          onTap: (index) {
            setState(() {
              _currentTab = index;
              widget.onTap(index);
            });
          },
          isRight: widget.isRight,
        ),
        Expanded(
          child: SliderView(
            children: widget.children
                .map((e) => Container(child: e, color: DSColors.neutral_0))
                .toList(),
            currentPage: _currentTab,
          ),
        ),
      ],
    );
  }
}
