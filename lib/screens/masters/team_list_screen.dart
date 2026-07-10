import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_button.dart';
import 'add_team_screen.dart';

class TeamListScreen extends StatelessWidget {
  const TeamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                      "My team",
                      style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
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
                              Expanded(flex: 3, child: Text("Staff", style: AppTextStyles.label)),
                              Expanded(flex: 2, child: Text("Mobile", style: AppTextStyles.label)),
                              Text("Status", style: AppTextStyles.label),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Expanded(
                          child: ListView(
                            children: [
                              _buildTeamRow("Amit Shah", "98765 43210", "Active"),
                              _buildTeamRow("Gautam Mistry", "98765 43210", "Active"),
                              _buildTeamRow("Karan Mehta", "98765 43214", "Deactive"),
                              _buildTeamRow("Rakesh Chauhan", "98765 43217", "Active"),
                              _buildTeamRow("Mahesh Rana", "98765 43220", "Active"),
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
                  text: "+ Add staff",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddTeamScreen())),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamRow(String name, String mobile, String status) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(flex: 3, child: Text(name, style: AppTextStyles.fieldValue.copyWith(fontSize: 14))),
              Expanded(flex: 2, child: Text(mobile, style: AppTextStyles.subtitle.copyWith(fontSize: 13))),
              Text(status, style: AppTextStyles.label.copyWith(color: status == 'Active' ? AppColors.teal : Colors.red, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}
