import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/corner_radius/corner_radius.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/typography/typography.dart';

class ClTag extends StatelessWidget {
  final TagAppearance appearance;
  final TagType type;
  final String text;

  const ClTag({
    super.key,
    this.appearance = TagAppearance.Light,
    this.type = TagType.Neutral,
    this.text = 'TAG',
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: Paddings.padding2,
      vertical: Paddings.padding1,
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(CornerRadius.cornerRadius2),
      color: getBackgroundColor(),
    ),
    child: Body3_Accent(text, color: getTextColor()),
  );

  Color getBackgroundColor() => switch (type) {
    TagType.Neutral =>
      appearance == TagAppearance.Light
          ? DSColors.default03
          : DSColors.default01,
    TagType.Informative =>
      appearance == TagAppearance.Light
          ? DSColors.information03
          : DSColors.information02,
    TagType.Success =>
      appearance == TagAppearance.Light
          ? DSColors.success03
          : DSColors.success02,
    TagType.Alert =>
      appearance == TagAppearance.Light ? DSColors.alert03 : DSColors.alert02,
    TagType.Warning =>
      appearance == TagAppearance.Light
          ? DSColors.warning03
          : DSColors.warning02,
  };

  Color getTextColor() => appearance == TagAppearance.Dark
      ? DSColors.fg00
      : switch (type) {
          TagType.Neutral => DSColors.fg01,
          TagType.Informative => DSColors.information01,
          TagType.Success => DSColors.success01,
          TagType.Alert => DSColors.alert01,
          TagType.Warning => DSColors.warning02,
        };
}

enum TagAppearance { Light, Dark }

enum TagType { Neutral, Informative, Success, Alert, Warning }
