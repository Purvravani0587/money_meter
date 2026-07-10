import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_button.dart';
import 'add_product_screen.dart';

class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key});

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
                      "My products / services",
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
                              Expanded(flex: 3, child: Text("Product", style: AppTextStyles.label)),
                              Expanded(flex: 2, child: Text("Price", style: AppTextStyles.label)),
                              Text("Status", style: AppTextStyles.label),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Expanded(
                          child: ListView(
                            children: [
                              _buildProductRow("Sugar", "₹ 40/kg", "Active"),
                              _buildProductRow("Salt", "₹ 20/kg", "Active"),
                              _buildProductRow("Oil", "₹ 150/l", "Active"),
                              _buildProductRow("Paper", "₹ 30/pack", "Active"),
                              _buildProductRow("Service A", "₹ 500", "Active"),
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
                  text: "+ Add product",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddProductScreen())),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductRow(String name, String price, String status) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(flex: 3, child: Text(name, style: AppTextStyles.fieldValue.copyWith(fontSize: 14))),
              Expanded(flex: 2, child: Text(price, style: AppTextStyles.subtitle.copyWith(fontSize: 13))),
              Text(status, style: AppTextStyles.label.copyWith(color: AppColors.teal, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}
