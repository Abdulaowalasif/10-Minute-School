import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_remote_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final NoticeRemoteDataSource remoteDataSource;

  NoticeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Notice>> getNotices() async {
    return await remoteDataSource.getNotices();
  }

  @override
  Future<void> markNoticeAsRead(String id) async {
    await remoteDataSource.markNoticeAsRead(id);
  }

  @override
  Future<int> markAllNoticesAsRead() async {
    return await remoteDataSource.markAllNoticesAsRead();
  }
}
