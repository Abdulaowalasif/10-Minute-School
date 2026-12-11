import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/constants/gap.dart';

class AppTextButton {
  AppTextButton._();

  static Container appTextButton({
    required String title,
    required VoidCallback onTap,
  }) => Container(
    margin: EdgeInsets.only(right: Gap.m),
    child: GestureDetector(
      onTap: onTap,
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.primaryCyan,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    ),
  );
}
