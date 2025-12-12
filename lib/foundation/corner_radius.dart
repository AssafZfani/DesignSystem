import 'package:flutter/material.dart';
import 'package:mobile_design/corner_radius/corner_radius.dart'
    as corner_radius;
import 'package:mobile_design/corner_radius/corner_radius_ds.dart';
import 'package:mobile_design/utils/tips.dart';

class CornerRadius extends StatelessWidget {
  const CornerRadius({super.key});

  @override
  Widget build(BuildContext context) => Center(
    heightFactor: 1,
    child: SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 24),
          Text('Design system corner radius'),
          SizedBox(height: 24),
          Tips(
            text:
                'In order to use 1 of the rounded corners,\nyou just need to mention the name of the class and the token.\n\nFor example: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(CornerRadius.cornerRadius1),),),',
            link:
                'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%93%90-Mobile---Design-System?node-id=806-1218&t=IqM8eWvP8yv5BGv4-1',
          ),
          SizedBox(height: 60),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CornerRadiusDS(
                  token: 'corner-radius-00',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius0,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-01',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius1,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-02',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius2,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-03',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius3,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-04',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius4,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-05',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius5,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-06',
                  cornerRadius: corner_radius.CornerRadius.cornerRadius6,
                ),
                CornerRadiusDS(
                  token: 'corner-radius-full',
                  cornerRadius: corner_radius.CornerRadius.cornerRadiusFull,
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
        ],
      ),
    ),
  );
}
