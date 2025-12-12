import 'package:flutter/material.dart';

mixin DSColors {
  static const red_25 = Color(0xFFFEF5F7);
  static const red_50 = Color(0xFFFEEFF2);
  static const red_100 = Color(0xFFFDDCE2);
  static const red_200 = Color(0xFFFCC6D0);
  static const red_300 = Color(0xFFFCA6B6);
  static const red_400 = Color(0xFFF76983);
  static const red_500 = Color(0xFFE52044);
  static const red_600 = Color(0xFFBB0021);
  static const red_700 = Color(0xFF970016);
  static const red_800 = Color(0xFF5B1019);
  static const red_900 = Color(0xFF3A1318);

  static const blue_25 = Color(0xFFF4F8FE);
  static const blue_50 = Color(0xFFECF2FD);
  static const blue_100 = Color(0xFFD9E5FD);
  static const blue_200 = Color(0xFFC0D4FC);
  static const blue_300 = Color(0xFF9FBEFB);
  static const blue_400 = Color(0xFF6596F7);
  static const blue_500 = Color(0xFF306FEB);
  static const blue_600 = Color(0xFF0D50D4);
  static const blue_700 = Color(0xFF003DB4);
  static const blue_800 = Color(0xFF0B2765);
  static const blue_900 = Color(0xFF121D36);

  static const green_25 = Color(0xFFF3F9F6);
  static const green_50 = Color(0xFFE9F5EF);
  static const green_100 = Color(0xFFD3EBE0);
  static const green_200 = Color(0xFFB2DDC9);
  static const green_300 = Color(0xFF89CBAC);
  static const green_400 = Color(0xFF44AA7A);
  static const green_500 = Color(0xFF11874F);
  static const green_600 = Color(0xFF006A37);
  static const green_700 = Color(0xFF00552A);
  static const green_800 = Color(0xFF09311C);
  static const green_900 = Color(0xFF0E1A14);

  static const orange_25 = Color(0xFFFDF6EE);
  static const orange_50 = Color(0xFFF9F2E8);
  static const orange_100 = Color(0xFFF4E2CD);
  static const orange_200 = Color(0xFFEDCFAC);
  static const orange_300 = Color(0xFFEDB169);
  static const orange_400 = Color(0xFFE47E03);
  static const orange_500 = Color(0xFFB85C00);
  static const orange_600 = Color(0xFF934600);
  static const orange_700 = Color(0xFF763700);
  static const orange_800 = Color(0xFF3D220B);
  static const orange_900 = Color(0xFF291B0E);

  static const neutral_0 = Color(0xFFFFFFFF);
  static const neutral_25 = Color(0xFFFBFBFB);
  static const neutral_50 = Color(0xFFF3F3F4);
  static const neutral_100 = Color(0xFFE3E4E6);
  static const neutral_200 = Color(0xFFD2D4D7);
  static const neutral_300 = Color(0xFFBBBEC2);
  static const neutral_400 = Color(0xFF94989F);
  static const neutral_500 = Color(0xFF71767D);
  static const neutral_600 = Color(0xFF585C63);
  static const neutral_700 = Color(0xFF46494F);
  static const neutral_800 = Color(0xFF292B2E);
  static const neutral_900 = Color(0xFF1D1E20);
  static const neutral_1000 = Color(0xFF131416);

  static const brand_0 = Color(0xFFFFFFFF);
  static const brand_25 = Color(0xFFFBFBFB);
  static const brand_50 = Color(0xFFF3F3F4);
  static const brand_100 = Color(0xFFE3E4E6);
  static const brand_200 = Color(0xFFD2D4D7);
  static const brand_300 = Color(0xFFBBBEC2);
  static const brand_400 = Color(0xFF94989F);
  static const brand_500 = Color(0xFF71767D);
  static const brand_600 = Color(0xFF585C63);
  static const brand_700 = Color(0xFF46494F);
  static const brand_800 = Color(0xFF292B2E);
  static const brand_900 = Color(0xFF1D1E20);
  static const brand_1000 = Color(0xFF131416);

  static const foxtons_500 = Color(0xFF007864);
  static const turquoise_500 = Color(0xFF2598B8);
  static const purple_500 = Color(0xFF8C5ECC);
  static const violet_500 = Color(0xFF5E32A6);
  static const pink_500 = Color(0xFFE53289);

  static const old_light_gray = Color(0xffE5E8EA);
  static const old_black = Color(0xff1C2238);
  static const old_white = Color(0xffF8FAFB);

  static const skeleton_base = Color(0xffF3F4F5);
  static const skeleton_highlight = Color(0xffFCFDFD);

  static const text_primary = neutral_900;
  static const text_secondary = neutral_500;
  static const disabled = neutral_400;

  // Border
  static const Color border00 = DSColors.neutral_0;
  static const Color border01 = DSColors.neutral_1000;
  static const Color border02 = DSColors.neutral_600;
  static const Color border03 = DSColors.neutral_400;
  static const Color border04 = DSColors.neutral_100;
  static const Color border05 = DSColors.neutral_50;
  static const Color border06 = DSColors.green_400;

  // Borders-states
  static const Color border_pressed01 = DSColors.brand_600;
  static const Color border_pressed02 = DSColors.blue_600;
  static const Color border_disabled01 = DSColors.brand_300;

  // Background
  static const Color bg00 = DSColors.neutral_0;
  static const Color bg01 = DSColors.neutral_1000;
  static const Color bg02 = DSColors.neutral_600;
  static const Color bg03 = DSColors.neutral_400;
  static const Color bg04 = DSColors.neutral_100;
  static const Color bg05 = DSColors.neutral_50;
  static const Color bg06 = DSColors.neutral_25;
  static const Color bgEmphasize = DSColors.blue_500;

  // Background-states
  static const Color bg_pressed01 = DSColors.brand_900;
  static const Color bg_pressed02 = DSColors.brand_600;
  static const Color bg_pressed03 = DSColors.brand_100;
  static const Color bg_pressed04 = DSColors.brand_50;
  static const Color bg_pressed05 = DSColors.brand_25;
  static const Color bg_pressed06 = DSColors.blue_600;

  static const Color bg_disabled01 = DSColors.brand_100;
  static const Color bg_disabled02 = DSColors.brand_300;

  // Foreground
  static const Color fg00 = DSColors.neutral_0;
  static const Color fg01 = DSColors.neutral_1000;
  static const Color fg02 = DSColors.neutral_600;
  static const Color fg03 = DSColors.neutral_500;
  static const Color fg04 = DSColors.neutral_300;
  static const Color fg05 = DSColors.blue_500;

  // Foreground-states
  static const Color fg_pressed01 = DSColors.brand_600;
  static const Color fg_pressed02 = DSColors.blue_600;
  static const Color fg_disabled01 = DSColors.brand_400;
  static const Color fg_disabled02 = DSColors.brand_50;

  // Status
  static const Color information01 = DSColors.blue_600;
  static const Color information02 = DSColors.blue_500;
  static const Color information03 = DSColors.blue_50;

  static const Color success01 = DSColors.green_600;
  static const Color success02 = DSColors.green_500;
  static const Color success03 = DSColors.green_50;

  static const Color warning01 = DSColors.orange_500;
  static const Color warning02 = DSColors.orange_400;
  static const Color warning03 = DSColors.orange_50;

  static const Color alert01 = DSColors.red_600;
  static const Color alert02 = DSColors.red_500;
  static const Color alert03 = DSColors.red_50;

  static const Color default01 = DSColors.brand_600;
  static const Color default02 = DSColors.brand_300;
  static const Color default03 = DSColors.brand_50;

  static const Color alternative01 = DSColors.pink_500;
  static const Color alternative02 = DSColors.red_500;
  static const Color alternative03 = DSColors.orange_400;
  static const Color alternative04 = DSColors.green_500;
  static const Color alternative05 = DSColors.foxtons_500;
  static const Color alternative06 = DSColors.turquoise_500;
  static const Color alternative07 = DSColors.blue_600;
  static const Color alternative08 = DSColors.purple_500;
  static const Color alternative09 = DSColors.violet_500;

  static const insightBg = Color(0xFFF4F1FE);

  static const chartColors = [
    Color(0xFF4A5ABF),
    Color(0xFFAA7FFA),
    Color(0xFF64C3D3),
    Color(0xFFFBDE7F),
    Color(0xFFFA8570),
    Color(0xFFD9D9D9),
  ];
}
