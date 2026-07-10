import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PasswordStrengthBar extends StatelessWidget {
  final int strength; // 0 to 4

  const PasswordStrengthBar({super.key, required this.strength});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(4, (index) {
        bool isActive = index < strength;
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: index == 3 ? 0 : 6),
            decoration: BoxDecoration(
              color: isActive ? AppColors.teal : AppColors.footerBg,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }),
    );
  }
}
