import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasources/notice_remote_datasource.dart';
import '../../data/repositories/notice_repository_impl.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../../domain/usecases/get_notices.dart';
import '../../domain/usecases/mark_all_read.dart';
import '../../domain/usecases/mark_notice_read.dart';

part 'notice_provider.g.dart';

// Data source
@riverpod
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSource();
}

// Repository
@riverpod
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(ref.watch(noticeRemoteDataSourceProvider));
}

// Use cases
@riverpod
GetNotices getNoticesUseCase(Ref ref) {
  return GetNotices(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkNoticeAsRead markNoticeAsReadUseCase(Ref ref) {
  return MarkNoticeAsRead(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkAllNoticesAsRead markAllNoticesAsReadUseCase(Ref ref) {
  return MarkAllNoticesAsRead(ref.watch(noticeRepositoryProvider));
}

// Notice notifier
@riverpod
class NoticeNotifier extends _$NoticeNotifier {
  @override
  Future<List<Notice>> build() async {
    return ref.watch(getNoticesUseCaseProvider)();
  }

  // GET notices
  Future<void> getNotices() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(getNoticesUseCaseProvider)(),
    );
  }

  // Mark single notice as read
  Future<void> markSingleNoticeAsRead(String id) async {
    final currentNotices = state.value ?? [];

    // Optimistic UI update
    state = AsyncData(
      currentNotices.map((notice) {
        if (notice.id == id) {
          return notice.copyWith(isRead: true);
        }
        return notice;
      }).toList(),
    );

    try {
      await ref.read(markNoticeAsReadUseCaseProvider)(id);
    } catch (error) {
      // Revert local state if API call fails
      state = AsyncData(currentNotices);
      rethrow;
    }
  }

  // Alias for single notice
  Future<void> markAsRead(String id) => markSingleNoticeAsRead(id);

  // Mark all notices as read
  Future<void> markAllNoticesAsRead() async {
    final currentNotices = state.value ?? [];

    // Optimistic UI update
    state = AsyncData(
      currentNotices.map((notice) => notice.copyWith(isRead: true)).toList(),
    );

    try {
      await ref.read(markAllNoticesAsReadUseCaseProvider)();
    } catch (error) {
      // Revert local state if API call fails
      state = AsyncData(currentNotices);
      rethrow;
    }
  }

  // Alias for all notices
  Future<void> markAllAsRead() => markAllNoticesAsRead();
}

// Backward-compatible alias provider
final noticeProvider = noticeNotifierProvider;
