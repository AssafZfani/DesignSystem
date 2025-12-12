import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/filter/filter_button.dart';
import 'package:mobile_design/filter/filter_icon_button.dart';
import 'package:mobile_design/filter/filter_item.dart';
import 'package:mobile_design/margins/padding.dart';

class ClFilterBar extends StatelessWidget {
  final List<FilterItem> items;
  final Function onFilterIconPressed;
  final Function(int index) onPressed;
  final Function(int index) onDeletePressed;
  final bool isRight;

  const ClFilterBar({
    super.key,
    required this.items,
    required this.onPressed,
    required this.onFilterIconPressed,
    required this.isRight,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Directionality(
        textDirection: isRight ? TextDirection.rtl : TextDirection.ltr,
        child: Row(
          children: [
            SizedBox(width: Paddings.padding7),
            if (items.length > 3) ...[
              ClFilterIconButton(
                onPressed: () => onFilterIconPressed(),
                activeItemsCount: items
                    .where((element) => element.isActive)
                    .length,
                isRight: isRight,
              ),
              SizedBox(width: Paddings.padding3),
            ],
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: items.length + 1,
                separatorBuilder: (_, __) => SizedBox(width: Paddings.padding3),
                itemBuilder: (context, index) => index == items.length
                    ? SizedBox(width: Paddings.padding5)
                    : ClFilterButton(
                        onPressed: () => onPressed(index),
                        onDeletePressed: () => onDeletePressed(index),
                        item: items[index],
                        isRight: isRight,
                      ),
              ),
            ),
          ],
        ),
      ),
      _buildGradient(),
    ],
  );

  Widget _buildGradient() {
    final List<Color> colors = [DSColors.bg00, DSColors.bg00.withAlpha(0)];
    return Align(
      alignment: isRight ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        width: 24,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: isRight ? colors : colors.reversed.toList(),
          ),
        ),
      ),
    );
  }
}
