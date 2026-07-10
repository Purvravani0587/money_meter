import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_text_field.dart';
import '../../widgets/premium_button.dart';

class AddTeamScreen extends StatefulWidget {
  const AddTeamScreen({super.key});

  @override
  State<AddTeamScreen> createState() => _AddTeamScreenState();
}

class _AddTeamScreenState extends State<AddTeamScreen> {
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _addressController = TextEditingController();
  String _role = 'Select role';
  String _status = 'Active';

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
                    GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.chevron_left, size: 28)),
                    const SizedBox(width: 8),
                    Text('Staff information', style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PremiumTextField(label: 'Staff name', controller: _nameController, hintText: 'Enter staff name'),
                      const SizedBox(height: 16),
                      PremiumTextField(label: 'Mobile', controller: _mobileController, hintText: 'Enter mobile number', keyboardType: TextInputType.phone),
                      const SizedBox(height: 16),
                      PremiumTextField(label: 'Address', controller: _addressController, hintText: 'Enter address'),
                      const SizedBox(height: 16),
                      Text('Role', style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(12)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: _role,
                            items: ['Select role', 'Sales', 'Accountant', 'Delivery'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: AppTextStyles.fieldValue))).toList(),
                            onChanged: (v) => setState(() => _role = v!),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('Status', style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(12)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: _status,
                            items: ['Active', 'Deactive'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: AppTextStyles.fieldValue))).toList(),
                            onChanged: (v) => setState(() => _status = v!),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      PremiumButton(text: '+ Add team member', onTap: () => Navigator.pop(context)),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
