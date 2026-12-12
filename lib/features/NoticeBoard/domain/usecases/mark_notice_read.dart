import '../repositories/notice_repository.dart';

class MarkNoticeAsRead {
  final NoticeRepository repository;

  MarkNoticeAsRead(this.repository);

  Future<void> call(String id) async {
    return await repository.markNoticeAsRead(id);
  }
}