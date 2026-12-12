import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projects/core/constants/app_strings.dart';
import 'package:projects/core/dialogs/app_snackbar.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/core/widgets/text/app_text_button.dart';
import 'package:projects/features/NoticeBoard/presentation/providers/notice_provider.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notice_error_state.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notice_loading_state.dart';
import 'package:projects/features/NoticeBoard/presentation/states/notices_empty_state.dart';
import 'package:projects/features/NoticeBoard/presentation/widgets/list_title_chip.dart';
import 'package:projects/features/NoticeBoard/presentation/widgets/notice_card.dart';

class NoticeScreen extends ConsumerStatefulWidget {
  const NoticeScreen({super.key});

  @override
  ConsumerState<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends ConsumerState<NoticeScreen> {
  int selectedIndex = 0;

  void _markAllAsRead() async {
    try {
      await ref.read(noticeNotifierProvider.notifier).markAllNoticesAsRead();
    } catch (error) {
      if (mounted) {
        AppSnackBar.showSnackBar(
          context: context,
          message: error.toString().replaceAll('Exception: ', ''),
          onTap: _markAllAsRead,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final noticeState = ref.watch(noticeNotifierProvider);

    final showMarkAllRead = !noticeState.isLoading &&
        !noticeState.isRefreshing &&
        !noticeState.isReloading &&
        !noticeState.hasError &&
        (noticeState.value?.isNotEmpty ?? false);

    return Scaffold(
      appBar: AppBar(
        title: AppText.headline(AppStrings.NOTICE),
        actions: [
          if (showMarkAllRead)
            AppTextButton.appTextButton(
              onTap: _markAllAsRead,
              title: AppStrings.MARK_ALL_READ,
            ),
        ],
      ),
      body: noticeState.when(
        loading: () => const NoticesSkeleton(),

        error: (error, stackTrace) => NoticeErrorState(
          onRetry: () {
            ref.read(noticeNotifierProvider.notifier).getNotices();
          },
        ),

        data: (notices) {
          if (notices.isEmpty) {
            return const NoticesEmptyState();
          }

          // Filter notices based on selected chip
          final filteredNotices = notices.where((notice) {
            switch (selectedIndex) {
              case 0: // All
                return true;

              case 1: // Unread
                return !notice.isRead;

              case 2: // Exams
                return notice.category == AppStrings.EXAMS.toLowerCase();

              case 3: // Classes
                return notice.category == AppStrings.CLASSES.toLowerCase();

              default:
                return true;
            }
          }).toList();

          return Column(
            children: [
              ListTitleChip(
                selectedIndex: selectedIndex,
                onSelected: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
              const SizedBox(height: 10),
              Expanded(
                child: filteredNotices.isEmpty
                    ? const NoticesEmptyState()
                    : RefreshIndicator(
                        onRefresh: () async {
                          await ref
                              .read(noticeNotifierProvider.notifier)
                              .getNotices();
                        },
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: filteredNotices.length,
                          itemBuilder: (context, index) {
                            return NoticeCard(notice: filteredNotices[index]);
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
