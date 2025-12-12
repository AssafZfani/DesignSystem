import 'package:flutter/material.dart';
import 'package:mobile_design/buttons/main_button.dart';
import 'package:mobile_design/coach_mark/coach_mark.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/utils/tips.dart';

class CoachMarks extends StatelessWidget {
  final GlobalKey _coachMarkKey = GlobalKey();

  CoachMarks({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system coach mark'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the coach mark,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/p2TlXsotODrBH9ECSkp4jw/PUR---Orders--Mobile-?node-id=10581-11910&t=Z1K6B2sOX8aZnCbB-1',
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: [_buildTextButton(context, true)]),
        ),
      ],
    ),
  );

  Widget _buildTextButton(BuildContext context, bool withKey) => ClMainButton(
    wrapContent: true,
    key: withKey ? _coachMarkKey : null,
    text: 'Show coach mark',
    onTap: () {
      showCoachMark(
        context: context,
        key: _coachMarkKey,
        anchor: _buildTextButton(context, false),
        title: 'Coach Mark Title',
        message: 'Coach Mark Message',
        bgColor: DSColors.blue_500,
        isRight: false,
      );
    },
  );
}
