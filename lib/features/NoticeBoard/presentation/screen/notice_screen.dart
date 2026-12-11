import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/dialogs/app_snackbar.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/core/widgets/text/app_text_button.dart';
import 'package:projects/features/NoticeBoard/presentation/providers/notice_provider.dart';
import 'package:projects/features/NoticeBoard/presentation/widgets/list_title_chip.dart';

class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noticeState = ref.watch(noticeProvider);

    return Scaffold(
      appBar: AppBar(
        title: AppText.headline("Notices"),
        actions: [
          AppTextButton.appTextButton(
            onTap: () {
              AppSnackBar.showSnackBar(context: context, onTap: () {});
            },
            title: 'Mark all read',
          ),
        ],
      ),
      body: noticeState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (notices) => notices.isEmpty
            ? const Center(child: Text('No notices'))
            : ListView.builder(
                itemCount: notices.length,
                itemBuilder: (context, index) {
                  final notice = notices[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primaryCyan,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/icons/alert.png"),
                      ),
                    ),
                    trailing: AppTextButton.appTextButton(
                      onTap: () {},
                      title: 'New',
                    ),
                    title: AppText.body(notice.titleEn),
                    subtitle: AppText.hintText(notice.bodyEn),
                  );
                },
              ),
        error: (error, stackTrace) => Center(child: Text(error.toString())),
      ),
    );
  }
}
