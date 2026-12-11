import '../entities/notice.dart';
import '../repositories/notice_repository.dart';

class GetNotices {
  final NoticeRepository repository;

  GetNotices(this.repository);

  Future<List<Notice>> call() {
    return repository.getNotices();
  }
}
