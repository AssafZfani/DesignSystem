import 'package:flutter/material.dart';
import 'package:mobile_design/dialog/dialog_utils.dart';
import 'package:mobile_design/utils/tips.dart';

class Dialogs extends StatelessWidget {
  const Dialogs({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        SizedBox(height: 24),
        Text('Design system dialog'),
        SizedBox(height: 24),
        Tips(
          text:
              'In order to use the dialog,\nyou just need to mention the name of the class.',
          link:
              'https://www.figma.com/design/IbthWsuNHqa78OdUZp6B8u/%F0%9F%8E%A8-Mobile---Design-System?node-id=652-1366&p=f&t=d9nai9eLkVC4OzGn-0',
        ),
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              TextButton(
                child: Text('Show dialog'),
                onPressed: () {
                  showClDialog(
                    context: context,
                    title: 'Dialog',
                    message: 'Dialog message',
                    confirmText: 'Confirm',
                    cancelText: 'Cancel',
                    isRight: false,
                    rightLeftPadding: MediaQuery.of(context).size.width / 2,
                  );
                },
              ),
              TextButton(
                child: Text('Show dialog he'),
                onPressed: () {
                  showClDialog(
                    context: context,
                    title: 'כותרת של שורה',
                    message: 'תת כותרת של שורה',
                    confirmText: 'אישור',
                    cancelText: 'ביטול',
                    isRight: true,
                    rightLeftPadding: MediaQuery.of(context).size.width / 2,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
