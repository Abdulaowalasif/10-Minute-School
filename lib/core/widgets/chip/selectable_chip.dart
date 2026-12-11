

import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projects/core/colors/app_colors.dart';

class SelectableChip {
  SelectableChip._();

  static Container selectableChip({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = CupertinoTheme.of(context);
    final border = CupertinoColors.systemGrey.resolveFrom(context);

    return Container(
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryCyan : null,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? AppColors.primaryCyan : border),
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? theme.primaryContrastingColor : border,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}