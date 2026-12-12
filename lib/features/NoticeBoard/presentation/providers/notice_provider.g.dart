// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

final noticeRemoteDataSourceProvider = Provider<NoticeRemoteDataSource>(
  (ref) => noticeRemoteDataSource(ref),
);

typedef NoticeRemoteDataSourceRef = Ref;

final noticeRepositoryProvider = Provider<NoticeRepository>(
  (ref) => noticeRepository(ref),
);

typedef NoticeRepositoryRef = Ref;

final getNoticesUseCaseProvider = Provider<GetNotices>(
  (ref) => getNoticesUseCase(ref),
);

typedef GetNoticesUseCaseRef = Ref;

final markNoticeAsReadUseCaseProvider = Provider<MarkNoticeAsRead>(
  (ref) => markNoticeAsReadUseCase(ref),
);

typedef MarkNoticeAsReadUseCaseRef = Ref;

final markAllNoticesAsReadUseCaseProvider = Provider<MarkAllNoticesAsRead>(
  (ref) => markAllNoticesAsReadUseCase(ref),
);

typedef MarkAllNoticesAsReadUseCaseRef = Ref;

final noticeNotifierProvider =
    AsyncNotifierProvider<NoticeNotifier, List<Notice>>(
  NoticeNotifier.new,
);

abstract class _$NoticeNotifier extends AsyncNotifier<List<Notice>> {}
// ignore_for_file: type=lint
