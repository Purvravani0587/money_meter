import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/premium_text_field.dart';
import '../../widgets/premium_button.dart';

class AddClientScreen extends StatefulWidget {
  const AddClientScreen({super.key});

  @override
  State<AddClientScreen> createState() => _AddClientScreenState();
}

class _AddClientScreenState extends State<AddClientScreen> {
  final _nameController = TextEditingController();
  final _nickNameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pinCodeController = TextEditingController();
  final List<Map<String, TextEditingController>> _pricingRows = [];

  String _status = "Unlock";

  @override
  void initState() {
    super.initState();
    _addPricingRow();
  }

  @override
  void dispose() {
    for (final row in _pricingRows) {
      for (final controller in row.values) {
        controller.dispose();
      }
    }
    _nameController.dispose();
    _nickNameController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    super.dispose();
  }

  void _addPricingRow() {
    setState(() {
      _pricingRows.add({
        'product': TextEditingController(),
        'standard': TextEditingController(),
        'contract': TextEditingController(),
      });
    });
  }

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
              // Header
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
                      "Client information",
                      style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PremiumTextField(
                        label: "Client name",
                        controller: _nameController,
                        hintText: "Enter client name",
                      ),
                      const SizedBox(height: 16),
                      PremiumTextField(
                        label: "Nick name",
                        controller: _nickNameController,
                        hintText: "Enter nick name",
                      ),
                      const SizedBox(height: 16),
                      PremiumTextField(
                        label: "Registered mobile",
                        controller: _mobileController,
                        hintText: "Enter registered mobile",
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      PremiumTextField(
                        label: "Address",
                        controller: _addressController,
                        hintText: "Enter address",
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: PremiumTextField(
                              label: "City",
                              controller: _cityController,
                              hintText: "City",
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: PremiumTextField(
                              label: "Pin code",
                              controller: _pinCodeController,
                              hintText: "Pin code",
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text("Pricing", style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      Column(
                        children: List.generate(
                          _pricingRows.length,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: index == _pricingRows.length - 1 ? 0 : 8),
                            child: _buildPricingRow(index),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text("Status", style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: _status,
                            items: ["Unlock", "Lock"].map((e) => DropdownMenuItem(value: e, child: Text(e, style: AppTextStyles.fieldValue))).toList(),
                            onChanged: (v) => setState(() => _status = v!),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      PremiumButton(
                        text: "Save client",
                        onTap: () => Navigator.pop(context),
                      ),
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

  Widget _buildPricingRow(int index) {
    final row = _pricingRows[index];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Expanded(child: _buildSmallField("Product", controller: row['product']!)),
          const SizedBox(width: 8),
          Expanded(child: _buildSmallField("Std.", controller: row['standard']!)),
          const SizedBox(width: 8),
          Expanded(child: _buildSmallField("Contr.", controller: row['contract']!)),
          const SizedBox(width: 8),
          Column(
            children: [
              GestureDetector(
                onTap: _addPricingRow,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Color(0xFF143029),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _pricingRows.removeAt(index);
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _pricingRows.length > 1 ? const Color(0xFFB00020) : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.delete,
                    color: _pricingRows.length > 1 ? Colors.white : AppColors.textSecondary,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSmallField(String hint, {TextEditingController? controller}) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 12),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}
