import 'package:projects/core/constants/app_strings.dart';

String formatPublishedTime(String publishedAt) {
  try {
    final timeParts = publishedAt.split(':');

    if (timeParts.length != 3) return '';

    final now = DateTime.now();

    final publishedDate = DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
      int.parse(timeParts[2]),
    );

    final difference = now.difference(publishedDate);

    if (difference.isNegative) return AppStrings.JUST_NOW;

    if (difference.inSeconds < 60) return AppStrings.JUST_NOW;

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} ${AppStrings.MINUTES_AGO}';
    }

    if (difference.inHours < 24) {
      return '${difference.inHours} ${AppStrings.HOURS_AGO}';
    }

    return AppStrings.TODAY;
  } catch (e) {
    return '';
  }
}
