import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_design/dialog/dialog.dart';

Future<bool> showClDialog({
  required BuildContext context,
  required bool isRight,
  required String? title,
  String? message,
  String? confirmText,
  String? cancelText,
  Completer<bool>? completer,
  Widget? content,
  List<List<int>>? boldTexts,
  double? rightLeftPadding,
}) async {
  late OverlayEntry overlayEntry;
  removeDialog() {
    Future.delayed(Duration(milliseconds: 300), () {
      overlayEntry.remove();
    });
  }

  overlayEntry = OverlayEntry(
    builder: (_) => ClDialog(
      rightLeftPadding: rightLeftPadding,
      title: title,
      message: message ?? '',
      confirmText: confirmText,
      cancelText: cancelText,
      content: content,
      boldTexts: boldTexts,
      cancelAction: () async {
        await removeDialog();
        completer?.complete(false);
      },
      confirmAction: () async {
        await removeDialog();
        completer?.complete(true);
      },
      isRight: isRight,
    ),
  );

  Overlay.of(context).insert(overlayEntry);
  return completer?.future ?? Future.value(false);
}
