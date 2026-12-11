import 'package:flutter/material.dart';

class AppSnackBar {
  AppSnackBar._();

  static void showSnackBar({
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Couldn't mark as read"),
        backgroundColor: Colors.blueGrey,
        duration: const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'RETRY',
          textColor: Colors.white,
          onPressed: onTap,
        ),
      ),
    );
  }
}
