
import 'package:material_ui/material_ui.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/widgets/text/app_text.dart';

class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const AppButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryCyan,
      ),
      child: AppText.headline(title, Colors.white),
    );
  }
}
