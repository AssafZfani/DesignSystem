import 'package:flutter/material.dart';
import 'package:mobile_design/filter/filter_bar.dart';
import 'package:mobile_design/filter/filter_button.dart';
import 'package:mobile_design/filter/filter_icon_button.dart';
import 'package:mobile_design/filter/filter_item.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:mobile_design/utils/tips.dart';

class Filters extends StatefulWidget {
  const Filters({super.key});

  static const bool _isRight = true;

  @override
  State<Filters> createState() => _FiltersState();
}

class _FiltersState extends State<Filters> {
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Center(child: Text('Design system filters buttons')),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the filter buttons,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=4715-189127',
        ),
        SizedBox(height: 60),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Title1('Filter bar'),
        ),
        SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildFilterBar(),
        ),
        SizedBox(height: 60),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Title1('Filter button'),
        ),
        SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildFilterButton(),
        ),
        SizedBox(height: 60),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Title1('Filter Icon button'),
        ),
        SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildFilterIconButton(),
        ),
        SizedBox(height: 60),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Title1('Boolean Filter'),
        ),
        SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildBooleanFilter(),
        ),
        SizedBox(height: 60),
      ],
    ),
  );

  Widget _buildFilterButton() => Row(
    children: [
      ClFilterButton(
        item: FilterItem(title: 'פילטר', isActive: true),
        onPressed: () {},
        isRight: Filters._isRight,
      ).wrapWithTitle('Active'),
      SizedBox(width: 16),
      ClFilterButton(
        item: FilterItem(title: 'פילטר', isActive: false),
        onPressed: () {},
        isRight: Filters._isRight,
      ).wrapWithTitle('Non-active'),
    ],
  );

  Widget _buildFilterIconButton() => Row(
    children: [
      ClFilterIconButton(
        onPressed: () => setState(() {}),
        activeItemsCount: 1,
      ).wrapWithTitle('Active'),
      SizedBox(width: 16),
      ClFilterIconButton(
        onPressed: () => setState(() {}),
        activeItemsCount: 0,
      ).wrapWithTitle('Non-active'),
    ],
  );

  Widget _buildBooleanFilter() => Row(
    children: [
      ClFilterButton(
        item: FilterItem(title: 'פילטר', isActive: true, showCheckIcon: true),
        onPressed: () {},
        isRight: Filters._isRight,
      ).wrapWithTitle('Active'),
      SizedBox(width: 16),
      ClFilterButton(
        item: FilterItem(title: 'פילטר', isActive: false, showCheckIcon: true),
        onPressed: () {},
        isRight: Filters._isRight,
      ).wrapWithTitle('Non-active'),
    ],
  );

  Map<int, bool> activeIndexes = {};

  Widget _buildFilterBar() {
    final List<String> titles = [
      'כל הקטגוריות',
      'קטגוריה 1',
      'קטגוריה 2',
      'קטגוריה 3',
      'קטגוריה 4',
      'קטגוריה 5',
      'קטגוריה 6',
      'קטגוריה 7',
      'קטגוריה 8',
      'קטגוריה 9',
      'קטגוריה 10',
      'קטגוריה 11',
      'קטגוריה 12',
    ];
    return SizedBox(
      height: 32,
      child: ClFilterBar(
        items: titles
            .asMap()
            .entries
            .map(
              (entry) => FilterItem(
                title: entry.value,
                isActive: activeIndexes[entry.key] ?? false,
              ),
            )
            .toList(),
        onPressed: (int index) => setState(() {
          activeIndexes[index] = !(activeIndexes[index] ?? false);
        }),
        onFilterIconPressed: () {},
        isRight: Filters._isRight,
        onDeletePressed: (int index) {},
      ),
    );
  }
}

extension WidgetExtensionSection on Widget {
  Widget wrapWithTitle(String title) =>
      Column(children: [Title6(title), SizedBox(height: 8), this]);
}
