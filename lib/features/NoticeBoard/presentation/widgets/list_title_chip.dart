import 'package:flutter/material.dart';
import 'package:projects/core/constants/app_strings.dart';
import 'package:projects/core/widgets/chip/selectable_chip.dart';

class ListTitleChip extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const ListTitleChip({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> titles = const [
    AppStrings.ALL,
    AppStrings.UNREAD,
    AppStrings.EXAMS,
    AppStrings.CLASSES,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: titles.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: SelectableChip.selectableChip(
              context: context,
              label: titles[index],
              isSelected: selectedIndex == index,
              onTap: () => onSelected(index),
            ),
          );
        },
      ),
    );
  }
}
