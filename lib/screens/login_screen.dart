import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../services/database_helper.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/premium_text_field.dart';
import '../widgets/premium_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/secure_chip.dart';
import 'merchant_profile_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;
  Country _selectedCountry = Country.parse("IN"); // Default to India

  void _showCountryPicker() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          _selectedCountry = country;
        });
      },
      countryListTheme: CountryListThemeData(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        inputDecoration: InputDecoration(
          hintText: 'Search country',
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }

  Future<void> _attemptLogin() async {
    final mobile = _mobileController.text.trim();
    final password = _passwordController.text;

    if (mobile.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number and password are required."),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    try {
      final user = await DatabaseHelper.instance.getUserByMobile(mobile);
      if (user == null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No account found with this mobile number."),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      if (user.password != password) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Incorrect password. Please try again."),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // Save session in Hive
      await DatabaseHelper.instance.saveSession(mobile);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MerchantProfileScreen(),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login error: ${e.toString()}"),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
                              child: Image.asset(
                                'images/logo.png',
                                height: 32,
                                width: 32,
                                errorBuilder: (c, e, s) => const Icon(Icons.account_balance_wallet, size: 32, color: AppColors.gold),
                              ),
                            ),
                            const SecureChip(),
                          ],
                        ),
                        const SizedBox(height: 32),
                        Text("Welcome back", style: AppTextStyles.heading.copyWith(fontSize: 28)),
                        const SizedBox(height: 8),
                        Text("Log in to see where your money stands.", style: AppTextStyles.subtitle.copyWith(fontSize: 16)),
                        const SizedBox(height: 40),
                        PremiumTextField(
                          label: "Mobile Number",
                          controller: _mobileController,
                          hintText: "98765 43210",
                          keyboardType: TextInputType.phone,
                          prefix: GestureDetector(
                            onTap: _showCountryPicker,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _selectedCountry.flagEmoji,
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "+${_selectedCountry.phoneCode}",
                                  style: AppTextStyles.fieldValue,
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.textSecondary),
                                const SizedBox(width: 4),
                                Container(
                                  height: 20,
                                  width: 1,
                                  color: Colors.grey.shade300,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            PremiumTextField(
                              label: "Password",
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              hintText: "••••••••",
                              hasBorder: true,
                              trailingIcon: Icon(
                                _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                color: AppColors.textSecondary.withValues(alpha: 0.5),
                                size: 22,
                              ),
                              onTrailingIconTap: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                "Forgot password?",
                                style: AppTextStyles.label.copyWith(
                                  color: AppColors.teal,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: Checkbox(
                                    value: _rememberMe,
                                    activeColor: AppColors.teal,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        _rememberMe = value ?? false;
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Remember me",
                                  style: AppTextStyles.label.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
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
                      text: "Log In",
                      onTap: _attemptLogin,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 44),
                child: Column(
                  children: [
                    SecondaryButton(
                      text: "Unlock with Face ID",
                      icon: const Icon(Icons.person_outline, color: AppColors.teal, size: 20),
                      backgroundColor: AppColors.tealLight,
                      borderColor: AppColors.tealLight,
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    SecondaryButton(
                      text: "Continue with Google",
                      icon: const Icon(Icons.g_mobiledata, color: AppColors.textPrimary, size: 28),
                      backgroundColor: Colors.white,
                      borderColor: Colors.grey.shade300,
                      textColor: AppColors.textPrimary,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegisterScreen()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "New here? ",
                      style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w500),
                      children: [
                        TextSpan(
                          text: "Create an account",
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
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
