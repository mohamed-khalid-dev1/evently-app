import 'package:flutter/material.dart';

class AppDialogs {
  static void showMessage(
    String title,
    BuildContext context, {
    DialogType type = DialogType.success,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(title),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 5),
        backgroundColor: type == DialogType.success ? Colors.green : Colors.red,
      ),
    );
  }
}

enum DialogType { success, error }
