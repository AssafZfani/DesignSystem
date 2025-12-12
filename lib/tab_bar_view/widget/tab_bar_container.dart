import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/tab_bar_view/tab_bar.dart';
import 'package:mobile_design/tab_bar_view/widget/tab.dart';

class ClTabBarContainer extends StatefulWidget {
  final List<TabItemData> items;
  final Function(int index) onTap;
  final int currentTab;
  final bool isRight;

  const ClTabBarContainer({
    super.key,
    required this.items,
    required this.onTap,
    required this.currentTab,
    required this.isRight,
  });

  @override
  State<ClTabBarContainer> createState() => _ClTabBarContainerState();
}

class _ClTabBarContainerState extends State<ClTabBarContainer> {
  List<GlobalKey> _itemKeys = [];
  static const double _paddingToNext = 20.0;

  @override
  void initState() {
    super.initState();
    _itemKeys = List.generate(widget.items.length, (_) => GlobalKey());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.isRight ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        height: 52,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Paddings.padding7),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    widget.items.length,
                    (index) => Padding(
                      padding: EdgeInsets.only(
                        left: widget.isRight ? _paddingToNext : 0,
                        right: widget.isRight ? 0 : _paddingToNext,
                      ),
                      child: _buildItem(index),
                    ),
                  ),
                ),
              ),
            ),
            _buildLineIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _buildLineIndicator() {
    return SizedBox(
      height: 4,
      child: LayoutBuilder(
        builder: (context, constraints) {
          double position = _calculateDynamicUnderlinePosition();
          double? width = _calculateDynamicUnderlineWidth(widget.currentTab);
          return Stack(
            children: [
              Positioned(
                top: 3,
                child: Container(
                  width: constraints.maxWidth,
                  height: 1,
                  color: DSColors.border05,
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                right: widget.isRight ? position : null,
                left: widget.isRight ? null : position,
                curve: Curves.easeOutQuint,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: width,
                  height: 4,
                  color: DSColors.border01,
                  curve: Curves.easeOutQuint,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildItem(int index) {
    return ClTab(
      key: _itemKeys[index],
      onTap: () => widget.onTap(index),
      item: widget.items[index],
      isActive: widget.currentTab == index,
    );
  }

  double _calculateDynamicUnderlinePosition() {
    double offset = 0;
    for (int i = 0; i < widget.currentTab; i++) {
      final RenderBox box =
          _itemKeys[i].currentContext?.findRenderObject() as RenderBox;
      offset += (box.size.width + _paddingToNext);
    }
    return offset + Paddings.padding7;
  }

  double? _calculateDynamicUnderlineWidth(int index) {
    if (_itemKeys[index].currentContext == null) {
      return null;
    }
    final RenderBox box =
        _itemKeys[index].currentContext?.findRenderObject() as RenderBox;
    return box.size.width;
  }
}
