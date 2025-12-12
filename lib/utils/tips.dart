import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';
import 'package:url_launcher/url_launcher_string.dart';

class Tips extends StatelessWidget {
  final String text;
  final String link;
  final bool withPressedState;
  final bool withSpinnerState;
  final bool withNotice;

  Tips({
    super.key,
    required this.text,
    required this.link,
    this.withPressedState = false,
    this.withSpinnerState = false,
    this.withNotice = false,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 24),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Title5('Component implantation'),
              SizedBox(height: 12),
              Text(text),
              SizedBox(height: 12),
              InkWell(
                onTap: () async {
                  await launchUrlString(link);
                },
                child: Text(
                  'Figma Link',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: DSColors.blue_500,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
        extras(),
      ],
    ),
  );

  Widget extras() {
    if (withSpinnerState)
      return Row(
        children: [
          SizedBox(width: 28),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Title5('State:'),
                SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pressed',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'To view the pressed state of the component,click on\nany variant (except the disabled)',
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Spinner',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Click on spinner variant to view the spinner behavior',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    if (withPressedState)
      return Row(
        children: [
          SizedBox(width: 28),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Title5('Pressed state'),
                SizedBox(height: 12),
                Text(
                  'To view the pressed state of the component,\nclick on any variant (except the disabled)',
                ),
              ],
            ),
          ),
        ],
      );
    if (withNotice)
      return Row(
        children: [
          SizedBox(width: 28),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(Svgs.information, width: 20, height: 20),
                    SizedBox(width: 6),
                    Title4('Notice'),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  'There is an issue with text alignment in the widget book\nwhere the text does not appear centered. However, this\nissue does not occur in the production environment,\nwhere the text is correctly aligned to the center.',
                ),
              ],
            ),
          ),
        ],
      );
    return SizedBox.shrink();
  }
}
