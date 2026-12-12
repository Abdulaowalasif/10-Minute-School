import '../entities/notice.dart';

abstract class NoticeRepository {
  Future<List<Notice>> getNotices();

  Future<void> markNoticeAsRead(String id);

  Future<int> markAllNoticesAsRead();
}
