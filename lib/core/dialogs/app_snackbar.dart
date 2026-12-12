import 'package:flutter/material.dart';
import 'package:projects/core/constants/app_strings.dart';

abstract final class AppSnackBar {
  static void showSnackBar({
    required BuildContext context,
    required VoidCallback onTap,
    String? message,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message ?? AppStrings.SNACKBAR_ERROR),
        backgroundColor: Colors.grey.shade900,
        duration: const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: AppStrings.RETRY.toUpperCase(),
          textColor: Colors.amber,
          onPressed: onTap,
        ),
      ),
    );
  }
}
