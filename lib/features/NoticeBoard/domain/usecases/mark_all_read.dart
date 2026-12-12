import '../repositories/notice_repository.dart';

class MarkAllNoticesAsRead {
  final NoticeRepository repository;

  MarkAllNoticesAsRead(this.repository);

  Future<int> call() async {
    return await repository.markAllNoticesAsRead();
  }
}