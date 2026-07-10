import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SecureChip extends StatelessWidget {
  const SecureChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.secureChipBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.circle, size: 6, color: AppColors.teal),
          SizedBox(width: 4),
          Text(
            'SECURE',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.teal,
              fontWeight: FontWeight.w700,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}
