import 'package:riverpod/riverpod.dart';

import '../../data/datasources/notice_remote_datasource.dart';
import '../../data/repositories/notice_repository_impl.dart';
import '../../domain/entities/notice.dart';
import '../../domain/usecases/create_notice.dart';
import '../../domain/usecases/get_notices.dart';

// Data source
final noticeRemoteDataSourceProvider = Provider(
  (ref) => NoticeRemoteDataSource(),
);

// Repository
final noticeRepositoryProvider = Provider((ref) {
  return NoticeRepositoryImpl(ref.read(noticeRemoteDataSourceProvider));
});

// Use cases
final getNoticesUseCaseProvider = Provider((ref) {
  return GetNotices(ref.read(noticeRepositoryProvider));
});

// final createNoticeUseCaseProvider = Provider((ref) {
//   return CreateNotice(ref.read(noticeRepositoryProvider));
// });

// Notice state provider
final noticeProvider = AsyncNotifierProvider<NoticeNotifier, List<Notice>>(
  NoticeNotifier.new,
);

class NoticeNotifier extends AsyncNotifier<List<Notice>> {
  @override
  Future<List<Notice>> build() async {
    return ref.read(getNoticesUseCaseProvider)();
  }

  // GET notices
  Future<void> getNotices() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() => ref.read(getNoticesUseCaseProvider)());
  }

  // POST notice
  // Future<void> createNotice({
  //   required String title,
  //   required String description,
  // }) async {
  //   final previousNotices = state.valueOrNull ?? [];
  //
  //   state = const AsyncLoading<List<Notice>>()
  //       .copyWithPrevious(state);
  //
  //   try {
  //     final notice = await ref.read(createNoticeUseCaseProvider)(
  //       title: title,
  //       description: description,
  //     );
  //
  //     state = AsyncData([...previousNotices, notice]);
  //   } catch (error, stackTrace) {
  //     state = AsyncError<List<Notice>>(
  //       error,
  //       stackTrace,
  //     ).copyWithPrevious(AsyncData(previousNotices));
  //   }
  // }
}
