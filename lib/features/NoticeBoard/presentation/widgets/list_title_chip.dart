import 'package:flutter/material.dart';
import 'package:projects/core/widgets/chip/selectable_chip.dart';

class ListTitleChip extends StatefulWidget {
  const ListTitleChip({super.key});

  @override
  State<ListTitleChip> createState() => _ListTitleChipState();
}

class _ListTitleChipState extends State<ListTitleChip> {
  final List<String> titles = ["All", "Unread", "Exams", "Classes"];

  int selectedIndex = 0;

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
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
