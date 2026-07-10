import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/premium_button.dart';
import '../widgets/secure_chip.dart';

import 'merchant_profile_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  color: AppColors.cardBg,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade200),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.mark_email_read_outlined, size: 32, color: AppColors.gold),
                            ),
                            const SecureChip(),
                          ],
                        ),
                        const SizedBox(height: 32),
                        Text("Verify your number", style: AppTextStyles.heading.copyWith(fontSize: 28)),
                        const SizedBox(height: 8),
                        Text(
                          "We've sent a 6-digit code to ${widget.phoneNumber}",
                          style: AppTextStyles.subtitle.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 40),
                        PinCodeTextField(
                          appContext: context,
                          length: 6,
                          obscureText: false,
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(12),
                            fieldHeight: 52,
                            fieldWidth: 44,
                            activeFillColor: AppColors.inputBg,
                            inactiveFillColor: AppColors.inputBg,
                            selectedFillColor: AppColors.inputBg,
                            activeColor: AppColors.gold,
                            inactiveColor: Colors.transparent,
                            selectedColor: AppColors.gold,
                          ),
                          animationDuration: const Duration(milliseconds: 300),
                          backgroundColor: Colors.transparent,
                          enableActiveFill: true,
                          controller: _otpController,
                          keyboardType: TextInputType.number,
                          onCompleted: (v) {
                            print("Completed");
                          },
                          onChanged: (value) {},
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              // Resend logic
                            },
                            child: RichText(
                              text: TextSpan(
                                text: "Didn't receive the code? ",
                                style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w500),
                                children: [
                                  TextSpan(
                                    text: "Resend",
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: AppColors.gold,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: AppColors.footerBg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    PremiumButton(
                      text: "Verify & Continue",
                      onTap: () {
                        if (_otpController.text.length == 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Number verified! Please complete your profile."),
                              backgroundColor: AppColors.teal,
                            ),
                          );
                          // Navigate to Merchant Profile
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const MerchantProfileScreen()),
                            (route) => false,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter 6-digit code!"),
                              backgroundColor: AppColors.error,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
