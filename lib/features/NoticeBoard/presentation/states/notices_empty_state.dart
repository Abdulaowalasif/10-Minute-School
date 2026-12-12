import 'package:flutter/material.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/constants/app_strings.dart';
import 'package:projects/core/constants/assets.dart';
import 'package:projects/core/widgets/text/app_text.dart';

class NoticesEmptyState extends StatelessWidget {
  const NoticesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.primaryCyan.withAlpha(40),
            child: Image.asset(Assets.ALERT),
          ),
          AppText.headline(AppStrings.EMPTY_TITLE),
          AppText.body(AppStrings.EMPTY_BODY),
        ],
      ),
    );
  }
}
