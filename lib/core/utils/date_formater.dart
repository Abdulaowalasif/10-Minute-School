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

    if (difference.isNegative) return 'Just now';

    if (difference.inSeconds < 60) return 'Just now';

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    }

    if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    }

    return 'Today';
  } catch (e) {
    return '';
  }
}