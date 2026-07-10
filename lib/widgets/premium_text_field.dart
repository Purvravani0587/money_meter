import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PremiumTextField extends StatelessWidget {
  final String label;
  final String? helperText;
  final String? hintText;
  final bool obscureText;
  final Widget? trailingIcon;
  final VoidCallback? onTrailingIconTap;
  final TextEditingController? controller;
  final bool hasBorder;
  final String? topTrailingText;
  final TextInputType? keyboardType;
  final Widget? prefix;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  const PremiumTextField({
    super.key,
    required this.label,
    this.helperText,
    this.hintText,
    this.obscureText = false,
    this.trailingIcon,
    this.onTrailingIconTap,
    this.controller,
    this.hasBorder = false,
    this.topTrailingText,
    this.keyboardType,
    this.prefix,
    this.errorText,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    bool hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.label.copyWith(color: hasError ? AppColors.error : AppColors.textSecondary)),
            if (topTrailingText != null)
              Text(topTrailingText!, style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w400, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.inputBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasError ? AppColors.error : (hasBorder ? AppColors.inputBorder : Colors.transparent),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              if (prefix != null) ...[
                prefix!,
                const SizedBox(width: 8),
              ],
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscureText,
                  keyboardType: keyboardType,
                  onChanged: onChanged,
                  onTap: onTap,
                  style: AppTextStyles.fieldValue,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hintText,
                    hintStyle: AppTextStyles.fieldValue.copyWith(
                      color: AppColors.textSecondary.withValues(alpha: 0.5),
                      fontWeight: FontWeight.w400,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (trailingIcon != null)
                GestureDetector(
                  onTap: onTrailingIconTap,
                  child: trailingIcon!,
                ),
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: AppTextStyles.subtitle.copyWith(fontSize: 11, color: AppColors.error, fontWeight: FontWeight.w500),
          ),
        ] else if (helperText != null) ...[
          const SizedBox(height: 6),
          Text(helperText!, style: AppTextStyles.subtitle.copyWith(fontSize: 11, color: AppColors.textSecondary)),
        ],
      ],
    );
  }
}
