abstract final class AppStrings {
  //appbar texts
  static const String NOTICE = "Notices";
  static const String MARK_ALL_READ = "Mark all read";
  static const String ALL = "All";
  static const String UNREAD = "Unread";
  static const String EXAMS = "Exams";
  static const String CLASSES = "Classes";

  static const String NEW = "New";
  static const String RETRY = "Retry";
  static const String MESSAGE = "message";

  //empty state texts
  static const String EMPTY_TITLE = "No notices yet.";
  static const String EMPTY_BODY = "New notices from your school show up here.";

  //error state texts
  static const String ERROR_TITLE = "Couldn't load notices.";
  static const String ERROR_BODY = "Check your connection and try again.";

  static const String JUST_NOW = "Just now";
  static const String TODAY = "Today";
  static const String MINUTES_AGO = "minutes ago";
  static const String HOURS_AGO = "hours ago";

  //api
  static const String BASE_URL = 'http://192.168.1.208:3000//';

  static const Map<String, String> HEADERS = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  //exceptions
  static const String CONNECTION_TIMEOUT = 'Connection timeout';
  static const String CONNECTION_ERROR =
      'No internet connection or server unreachable';
  static const String REQUEST_TIMEOUT = 'Request send timeout';
  static const String REQUEST_CANCEL = 'Request cancelled';
  static const String RESPONSE_TIMEOUT = 'Response timeout';
  static const String SERVER_ERROR = 'Server error';
  static const String SOMETHING_WENT_WRONG = 'Something went wrong';

  static const String SNACKBAR_ERROR = "Couldn't mark as read";
}
