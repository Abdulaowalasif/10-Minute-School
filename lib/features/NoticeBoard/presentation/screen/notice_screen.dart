import 'package:material_ui/material_ui.dart';
import 'package:projects/core/widgets/text/app_text.dart';
import 'package:projects/core/widgets/text/app_text_button.dart';
import 'package:projects/features/NoticeBoard/presentation/widgets/list_title_chip.dart';

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText.headline("Notices"),
        actions: [
          AppTextButton.appTextButton(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Couldn't mark as read"),
                  backgroundColor: Colors.blueGrey,
                  duration: Duration(seconds: 5),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(
                    label: 'RETRY',
                    textColor: Colors.white,
                    onPressed: () {},
                  ),
                ),
              );
            },
            title: 'Mark all read',
          ),
        ],
      ),
      body: Column(children: [
        ListTitleChip()]
      ),
    );
  }
}
