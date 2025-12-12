import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';

// Migrated from H1 and H3
class Title1 extends Text {
  Title1(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow = TextOverflow.ellipsis,
    isUnderLine = false,
    maxLines = 2,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 32,
           height: 1.1875,
           letterSpacing: -0.4,
           fontVariations: [FontVariation.weight(700)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from H2 and H4
class Title2 extends Text {
  Title2(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow = TextOverflow.ellipsis,
    isUnderLine = false,
    maxLines = 2,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 26,
           height: 1.15,
           letterSpacing: -1,
           fontVariations: [FontVariation.weight(700)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from H3 and H5
class Title3 extends Text {
  Title3(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow = TextOverflow.ellipsis,
    isUnderLine = false,
    maxLines = 2,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 22,
           height: 1.18,
           fontVariations: [FontVariation.weight(700)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from H4 and H6
class Title4 extends Text {
  Title4(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 18,
           height: 1.33,
           letterSpacing: -0.4,
           fontVariations: [FontVariation.weight(590)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from H5 and Sub1
class Title5 extends Text {
  Title5(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 16,
           height: 1.5,
           letterSpacing: -0.4,
           fontVariations: [FontVariation.weight(590)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from H6 and Sub2
class Title6 extends Text {
  Title6(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 14,
           height: 1.4,
           letterSpacing: -0.3,
           fontVariations: [FontVariation.weight(590)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Body and Body1_400
class Body1_Default extends Text {
  Body1_Default(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 16,
           height: 1.5,
           letterSpacing: -0.3,
           fontVariations: [FontVariation.weight(400)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Body Medium and Body1_500
class Body1_Accent extends Text {
  Body1_Accent(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 16,
           height: 1.5,
           letterSpacing: -0.3,
           fontVariations: [FontVariation.weight(510)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Secondary and Body2_400
class Body2_Default extends Text {
  Body2_Default(
    text, {
    color = DSColors.text_secondary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 14,
           height: 1.4,
           letterSpacing: -0.2,
           fontVariations: [FontVariation.weight(400)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Secondary Medium and Body2_500
class Body2_Accent extends Text {
  Body2_Accent(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 14,
           height: 1.4,
           letterSpacing: -0.3,
           fontVariations: [FontVariation.weight(510)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Tertiary and Caption400
class Body3_Default extends Text {
  Body3_Default(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 12,
           height: 1.33,
           fontVariations: [FontVariation.weight(400)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Tertiary Medium and Caption500
class Body3_Accent extends Text {
  Body3_Accent(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 12,
           height: 1.33,
           letterSpacing: 0,
           fontVariations: [FontVariation.weight(510)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}

// Migrated from Caption600
class Body3_Emphasize extends Text {
  Body3_Emphasize(
    text, {
    color = DSColors.text_primary,
    softWrap = false,
    textOverflow,
    isUnderLine = false,
    maxLines,
    textAlign,
  }) : super(
         text,
         style: TextStyle(
           fontSize: 12,
           height: 1.33,
           letterSpacing: 0,
           fontVariations: [FontVariation.weight(590)],
           color: color,
           decoration: isUnderLine ? TextDecoration.underline : null,
         ),
         softWrap: softWrap,
         overflow: textOverflow,
         maxLines: maxLines,
         textAlign: textAlign,
       );
}
