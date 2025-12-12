import 'package:flutter/material.dart';

class ColorsPalette extends StatelessWidget {
  final List<Color> colors;
  final List<String> colorsTexts;
  final bool spread;
  final bool expanded;

  const ColorsPalette(
    this.colors,
    this.colorsTexts, {
    super.key,
    this.spread = true,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> widgets = [];
    for (int i = 0; i < colors.length; i++) {
      widgets.add(
        SizedBox(
          width: expanded || !spread ? 64 : 50,
          child: Column(
            children: [
              ColoredBox(
                color: colors[i],
                child: SizedBox(width: 25, height: 25),
              ),
              SizedBox(height: 8),
              Text(
                colorsTexts[i].replaceAll('_', '\n'),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
      if (i != colors.length - 1) {
        widgets.add(SizedBox(width: 4));
      }
    }
    return Padding(
      padding: EdgeInsets.all(expanded ? 16 : 24),
      child: Row(
        mainAxisAlignment: expanded
            ? MainAxisAlignment.start
            : spread
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.start,
        children: widgets,
      ),
    );
  }
}
