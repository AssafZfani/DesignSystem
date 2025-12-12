import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

class ClBoldText extends StatelessWidget {
  final String text;
  final List<List<int>> boldRanges;
  final TextStyle? style;
  final TextStyle? boldStyle;

  const ClBoldText({
    Key? key,
    required this.text,
    required this.boldRanges,
    this.style = const TextStyle(
      fontSize: 16,
      height: 1.5,
      letterSpacing: -0.3,
      fontVariations: [FontVariation.weight(400)],
      color: DSColors.text_primary,
    ),
    this.boldStyle = const TextStyle(
      fontSize: 16,
      height: 1.5,
      letterSpacing: -0.3,
      fontVariations: [FontVariation.weight(510)],
      color: DSColors.text_primary,
    ),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _generateTextWithBoldRanges();
  }

  Widget _generateTextWithBoldRanges() {
    boldRanges.sort((a, b) => a[0].compareTo(b[0]));

    List<TextSpan> spans = [];
    int currentIndex = 0;

    for (var range in boldRanges) {
      int boldStart = range[0];
      int boldEnd = range[1];

      if (boldStart < 0 || boldEnd > text.length || boldStart >= boldEnd) {
        throw ArgumentError("Invalid range for bolding text: $range");
      }

      if (currentIndex < boldStart) {
        spans.add(TextSpan(text: text.substring(currentIndex, boldStart)));
      }

      spans.add(
        TextSpan(text: text.substring(boldStart, boldEnd), style: boldStyle),
      );

      currentIndex = boldEnd;
    }

    if (currentIndex < text.length) {
      spans.add(TextSpan(text: text.substring(currentIndex)));
    }

    return Text.rich(
      TextSpan(children: spans),
      style: style,
      textAlign: TextAlign.center,
    );
  }
}
