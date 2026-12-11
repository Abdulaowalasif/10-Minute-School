import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/widgets/text/app_text.dart';

class NoticesEmptyState extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(
      child: Column(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.primaryCyan.withAlpha(40),
            child: Image.asset(
              "assets/icons/alert.png"
            ),
          ),
          AppText.headline("No notices yet."),
          AppText.body("New notices from your school show up here."),
        ],
      ),
    ));
  }
}
