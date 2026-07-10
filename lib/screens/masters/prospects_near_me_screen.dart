import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_button.dart';

class ProspectsNearMeScreen extends StatelessWidget {
  const ProspectsNearMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Container(
          margin: const EdgeInsets.only(top: 20),
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.chevron_left, size: 28),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Prospects near me',
                      style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Nearby clients and businesses shown from your current location.',
                  style: AppTextStyles.subtitle.copyWith(fontSize: 14, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Expanded(flex: 3, child: Text('Client', style: AppTextStyles.label)),
                              Expanded(flex: 2, child: Text('Distance', style: AppTextStyles.label)),
                              Text('Status', style: AppTextStyles.label),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Expanded(
                          child: ListView(
                            children: [
                              _buildProspectRow('Akash Traders', '0.2 km', 'Nearby'),
                              _buildProspectRow('Nishu Groceries', '0.5 km', 'Nearby'),
                              _buildProspectRow('Sonal Hardware', '0.8 km', 'Nearby'),
                              _buildProspectRow('Rajesh Pharmaceutical', '1.0 km', 'Nearby'),
                              _buildProspectRow('Shree Electronics', '1.2 km', 'Nearby'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: PremiumButton(
                  text: 'View all nearby clients',
                  onTap: () {
                    // Future enhancement: show map or filter view.
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProspectRow(String name, String distance, String status) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(flex: 3, child: Text(name, style: AppTextStyles.fieldValue.copyWith(fontSize: 14))),
              Expanded(flex: 2, child: Text(distance, style: AppTextStyles.subtitle.copyWith(fontSize: 13))),
              Text(status, style: AppTextStyles.label.copyWith(color: AppColors.teal, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}
