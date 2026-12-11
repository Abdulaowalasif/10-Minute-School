import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/dialogs/app_snackbar.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/core/widgets/text/app_text_button.dart';
import 'package:projects/features/NoticeBoard/presentation/providers/notice_provider.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notice_error_state.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notice_loading_state.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notices_empty_state.dart';
import 'package:projects/features/NoticeBoard/presentation/widgets/notice_card.dart';

class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noticeState = ref.watch(noticeProvider);

    return Scaffold(
      appBar: AppBar(
        title: AppText.headline("Notices"),
        actions: [
          if (noticeState.value?.isNotEmpty ?? false)
            AppTextButton.appTextButton(
              onTap: () {
                AppSnackBar.showSnackBar(context: context, onTap: () {});
              },
              title: 'Mark all read',
            ),
        ],
      ),
      body: noticeState.when(
        loading: () => const NoticesSkeleton(),
        data: (notices) => notices.isEmpty
            ? NoticesEmptyState()
            : RefreshIndicator(
                onRefresh: () => ref.read(noticeProvider.notifier).getNotices(),
                child: ListView.builder(
                  itemCount: notices.length,
                  itemBuilder: (context, index) {
                    final notice = notices[index];
                    return NoticeCard(notice: notice);
                  },
                ),
              ),
        error: (error, stackTrace) => NoticeErrorState(
          onRetry: () => ref.read(noticeProvider.notifier).getNotices(),
        ),
      ),
    );
  }
}
