import 'package:material_ui/material_ui.dart';
import 'package:projects/core/widgets/buttons/app_button.dart';
import 'package:projects/core/widgets/text/app_text.dart';

class NoticeErrorState extends StatelessWidget {
  const new({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: scheme.errorContainer,
              child: Icon(Icons.warning_amber, size: 40, color: Colors.grey),
            ),
            AppText.headline("Couldn't load notices."),
            AppText.body("Check your connection and try again."),
            AppButton(title: 'Retry', onTap: onRetry),
          ],
        ),
      ),
    );
  }
}
