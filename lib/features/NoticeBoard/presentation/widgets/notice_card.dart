import 'package:flutter/material.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/utils/date_formater.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/core/widgets/text/app_text_button.dart';
import 'package:projects/features/NoticeBoard/domain/entities/notice.dart';

class NoticeCard extends StatefulWidget {
  final Notice notice;

  const NoticeCard({super.key, required this.notice});

  @override
  State<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1, color: Colors.grey),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Leading icon with rounded background
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryCyan.withAlpha(50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    widget.notice.category == "exams"
                        ? "assets/icons/alert.png"
                        : "assets/icons/recording.png",
                    height: 26,
                    width: 26,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.headline(widget.notice.titleEn),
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
                if (!isExpanded)
                  AppTextButton.appTextButton(onTap: () {}, title: 'New'),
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
