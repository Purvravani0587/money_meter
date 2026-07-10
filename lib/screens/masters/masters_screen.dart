import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_button.dart';
import 'clients_list_screen.dart';
import 'products_list_screen.dart';
import 'prospects_near_me_screen.dart';
import 'team_list_screen.dart';

class MastersScreen extends StatelessWidget {
  const MastersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: MastersContent(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: PremiumButton(
          text: "+ Add master",
          onTap: () {
            // TODO: Navigate to a master add screen when available.
          },
        ),
      ),
    );
  }

  
}
 

class MastersContent extends StatelessWidget {
  final ValueChanged<String>? onSelect;
  final VoidCallback? onBack;

  const MastersContent({super.key, this.onSelect, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (onBack != null) {
                      onBack!();
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: const Icon(Icons.chevron_left, size: 28),
                ),
                const SizedBox(width: 8),
                Text(
                  "Masters",
                  style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Manage your clients, products, services and team records from a single place.",
              style: AppTextStyles.subtitle.copyWith(fontSize: 14, color: AppColors.textSecondary),
            ),
          ),

          const SizedBox(height: 32),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildMasterItemStatic(
                    context,
                    icon: Icons.people_outline,
                    title: "My clients",
                    count: 8,
                    onTap: () {
                      if (onSelect != null) {
                        onSelect!('clients');
                      } else {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ClientsListScreen()));
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMasterItemStatic(
                    context,
                    icon: Icons.inventory_2_outlined,
                    title: "My products / services",
                    count: 5,
                    onTap: () {
                      if (onSelect != null) {
                        onSelect!('products');
                      } else {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsListScreen()));
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMasterItemStatic(
                    context,
                    icon: Icons.contact_phone_outlined,
                    title: "My team",
                    count: 7,
                    onTap: () {
                      if (onSelect != null) {
                        onSelect!('team');
                      } else {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const TeamListScreen()));
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMasterItemStatic(
                    context,
                    icon: Icons.location_on_outlined,
                    title: "Search prospects near me",
                    onTap: () {
                      if (onSelect != null) {
                        onSelect!('prospects');
                      } else {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ProspectsNearMeScreen()));
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMasterItemStatic(
    BuildContext context, {
    required IconData icon,
    required String title,
    int? count,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.headerBg, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.fieldValue.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            if (count != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.tealLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  count.toString(),
                  style: AppTextStyles.label.copyWith(color: AppColors.teal, fontWeight: FontWeight.w700),
                ),
              ),
            const SizedBox(width: 12),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // Removed bottom-sheet UI: taps either call `onSelect` for embedded usage
  // or navigate to full-screen list/add pages when used standalone.
}
