import 'package:flutter/material.dart';
import 'package:mobile_design/badges.dart';
import 'package:mobile_design/check_boxes.dart';
import 'package:mobile_design/coach_marks.dart';
import 'package:mobile_design/collapse_buttons.dart';
import 'package:mobile_design/colors_palette/global_colors.dart';
import 'package:mobile_design/colors_palette/semantic_colors.dart';
import 'package:mobile_design/context_menus.dart';
import 'package:mobile_design/dialogs.dart';
import 'package:mobile_design/filters.dart';
import 'package:mobile_design/foundation/corner_radius.dart';
import 'package:mobile_design/foundation/elevation.dart';
import 'package:mobile_design/foundation/spacing_padding.dart';
import 'package:mobile_design/foundation/typography.dart' as typo;
import 'package:mobile_design/icon_buttons.dart';
import 'package:mobile_design/inputs.dart';
import 'package:mobile_design/main_buttons.dart';
import 'package:mobile_design/radio_buttons.dart';
import 'package:mobile_design/searches.dart';
import 'package:mobile_design/statuses.dart';
import 'package:mobile_design/tabs_bar.dart';
import 'package:mobile_design/tags.dart';
import 'package:mobile_design/text_buttons.dart';
import 'package:mobile_design/toggles.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

@UseCase(name: 'CoachMarks', type: CoachMarks)
Widget coachMarks(BuildContext context) => CoachMarks();

@UseCase(name: 'Dialogs', type: Dialogs)
Widget dialogs(BuildContext context) => Dialogs();

@UseCase(name: 'Context menus', type: ContextMenus)
Widget contextMenus(BuildContext context) => ContextMenus();

@UseCase(name: 'Filter', type: Filters)
Widget filters(BuildContext context) => Filters();

@UseCase(name: 'Tab bar', type: TabsBar)
Widget tabsBar(BuildContext context) => TabsBar();

@UseCase(name: 'Radio buttons', type: RadioButtons)
Widget radioButtons(BuildContext context) => RadioButtons();

@UseCase(name: 'Check boxes', type: Checkboxes)
Widget checkboxes(BuildContext context) => Checkboxes();

@UseCase(name: 'Main buttons', type: MainButtons, path: 'Buttons')
Widget mainButtons(BuildContext context) => MainButtons();

@UseCase(name: 'Icon buttons', type: IconButtons, path: 'Buttons')
Widget iconButtons(BuildContext context) => IconButtons();

@UseCase(name: 'Text buttons', type: TextButtons, path: 'Buttons')
Widget textButtons(BuildContext context) => TextButtons();

@UseCase(name: 'Collapse buttons', type: CollapseButtons, path: 'Buttons')
Widget collapseButtons(BuildContext context) => CollapseButtons();

@UseCase(
  name: 'Global Colors',
  type: GlobalColors,
  path: 'A. Foundation/Colors',
)
Widget globalColors(BuildContext context) => GlobalColors();

@UseCase(name: 'Semantic', type: Semantic, path: 'A. Foundation/Colors')
Widget semantic(BuildContext context) => Semantic();

@UseCase(name: 'Typography', type: Typography, path: 'A. Foundation')
Widget typography(BuildContext context) => typo.Typography();

@UseCase(name: 'Elevation', type: Elevation, path: 'A. Foundation')
Widget elevation(BuildContext context) => Elevation();

@UseCase(name: 'Spacing & Padding', type: SpacingPadding, path: 'A. Foundation')
Widget spacingPadding(BuildContext context) => SpacingPadding();

@UseCase(name: 'Corner Radius', type: CornerRadius, path: 'A. Foundation')
Widget cornerRadius(BuildContext context) => CornerRadius();

@UseCase(name: 'Badges', type: Badges)
Widget badges(BuildContext context) => Badges();

@UseCase(name: 'Statuses', type: Statuses)
Widget statuses(BuildContext context) => Statuses();

@UseCase(name: 'Tags', type: Tags)
Widget tags(BuildContext context) => Tags();

@UseCase(name: 'Toggles', type: Toggles)
Widget toggles(BuildContext context) => Toggles();

@UseCase(name: 'Inputs', type: Inputs)
Widget inputs(BuildContext context) => Inputs();

@UseCase(name: 'Searches', type: Searches)
Widget searches(BuildContext context) => Searches();
