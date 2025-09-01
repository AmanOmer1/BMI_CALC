import 'package:bmi_calculator/constatnts/colors.dart';
import 'package:flutter/material.dart';

enum Gender { male, female }

class GenderCard extends StatelessWidget {
  final Gender gender;
  final bool selected;
  final VoidCallback onTap;

  const GenderCard({
    required this.gender,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    IconData iconData;
    String label;

    switch (gender) {
      case Gender.male:
        iconData = Icons.male;
        label = 'MALE';
        break;
      case Gender.female:
        iconData = Icons.female;
        label = 'FEMALE';
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? kActiveCardColor : kInactiveCardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, size: 80, color: Colors.white),
            const SizedBox(height: 15),
            Text(
              label,
              style:
                  selected
                      ? const TextStyle(color: Colors.white, fontSize: 18)
                      : kLabelTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
