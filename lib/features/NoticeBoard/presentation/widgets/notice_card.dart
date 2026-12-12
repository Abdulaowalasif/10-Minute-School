import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/constants/app_strings.dart';
import 'package:projects/core/constants/assets.dart';
import 'package:projects/core/dialogs/app_snackbar.dart';
import 'package:projects/core/utils/date_formater.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/features/NoticeBoard/domain/entities/notice.dart';
import 'package:projects/features/NoticeBoard/presentation/providers/notice_provider.dart';

class NoticeCard extends ConsumerStatefulWidget {
  final Notice notice;

  const NoticeCard({super.key, required this.notice});

  @override
  ConsumerState<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends ConsumerState<NoticeCard> {
  bool isExpanded = false;

  void _markAsRead() async {
    try {
      await ref
          .read(noticeNotifierProvider.notifier)
          .markSingleNoticeAsRead(widget.notice.id);
    } catch (error) {
      if (mounted) {
        AppSnackBar.showSnackBar(
          context: context,
          message: error.toString().replaceAll('Exception: ', ''),
          onTap: _markAsRead,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
        if (!widget.notice.isRead) {
          _markAsRead();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
        decoration: BoxDecoration(
          color: widget.notice.isRead
              ? Colors.transparent
              : AppColors.primaryCyan.withAlpha(25),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            width: 1,
            color: widget.notice.isRead
                ? Colors.grey
                : AppColors.primaryCyan.withAlpha(100),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryCyan.withAlpha(50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    widget.notice.category == AppStrings.EXAMS.toLowerCase()
                        ? Assets.ALERT
                        : Assets.RECORDING,
                    height: 26,
                    width: 26,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.cardTitle(widget.notice.titleEn),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          AppText.body(
                            formatPublishedTime(widget.notice.publishedAt),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            height: 5,
                            width: 5,
                            decoration: const BoxDecoration(
                              color: Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          AppText.body(widget.notice.category),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!widget.notice.isRead)
                  AppText.customText(
                    AppStrings.NEW,
                    16,
                    AppColors.primaryCyan,
                    FontWeight.w700,
                  ),
              ],
            ),

            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded
                  ? Padding(
                      padding: const EdgeInsets.only(
                        top: 12,
                        left: 4,
                        right: 4,
                      ),
                      child: AppText.hintText(widget.notice.bodyEn),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
