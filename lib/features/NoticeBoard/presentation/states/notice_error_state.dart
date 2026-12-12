import 'package:flutter/material.dart';
import 'package:projects/core/constants/app_strings.dart';
import 'package:projects/core/widgets/buttons/app_button.dart';
import 'package:projects/core/widgets/text/app_text.dart';

class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: scheme.errorContainer,
            child: Icon(
              Icons.warning_amber_rounded,
              size: 40,
              color: scheme.onErrorContainer,
            ),
          ),
          AppText.headline(AppStrings.ERROR_TITLE),
          AppText.body(AppStrings.ERROR_BODY),
          AppButton(title: AppStrings.RETRY, onTap: onRetry),
        ],
      ),
    );
  }
}
