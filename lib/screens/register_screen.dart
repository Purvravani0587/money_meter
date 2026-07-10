import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:country_picker/country_picker.dart';
import '../services/database_helper.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/premium_text_field.dart';
import '../widgets/premium_button.dart';
import '../widgets/secure_chip.dart';
import '../widgets/password_strength_bar.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _mobileController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  int _passwordStrength = 0;

  String? _selectedGender;
  DateTime? _selectedDate;
  Country _selectedCountry = Country.parse("IN"); // Default to India

  // Error States
  String? _mobileError;
  String? _nameError;
  String? _genderError;
  String? _dobError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_updatePasswordStrength);
  }

  void _updatePasswordStrength() {
    setState(() {
      String text = _passwordController.text;
      if (text.isEmpty) {
        _passwordStrength = 0;
      } else if (text.length < 4) {
        _passwordStrength = 1;
      } else if (text.length < 6) {
        _passwordStrength = 2;
      } else if (text.length < 8) {
        _passwordStrength = 3;
      } else {
        _passwordStrength = 4;
      }
    });
  }

  bool _validateFields() {
    bool isValid = true;
    setState(() {
      if (_mobileController.text.isEmpty) {
        _mobileError = "Mobile number is required";
        isValid = false;
      } else {
        _mobileError = null;
      }
      if (_nameController.text.isEmpty) {
        _nameError = "Full name is required";
        isValid = false;
      } else {
        _nameError = null;
      }
      if (_selectedGender == null) {
        _genderError = "Please select gender";
        isValid = false;
      } else {
        _genderError = null;
      }
      if (_selectedDate == null) {
        _dobError = "Please select date of birth";
        isValid = false;
      } else {
        _dobError = null;
      }
      if (_passwordController.text.isEmpty) {
        _passwordError = "Password is required";
        isValid = false;
      } else if (_passwordController.text.length < 8) {
        _passwordError = "Password must be at least 8 characters";
        isValid = false;
      } else {
        _passwordError = null;
      }
      if (_confirmPasswordController.text.isEmpty) {
        _confirmPasswordError = "Please re-enter password";
        isValid = false;
      } else if (_passwordController.text != _confirmPasswordController.text) {
        _confirmPasswordError = "Passwords do not match";
        isValid = false;
      } else {
        _confirmPasswordError = null;
      }
    });
    return isValid;
  }

  Future<void> _selectDate(BuildContext context) async {
    setState(() => _dobError = null); // Clear error on tap
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.gold,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _showCountryPicker() {
    setState(() => _mobileError = null); // Clear error on tap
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

  Future<bool> _saveRegistration() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      // Check if mobile already registered
      final exists = await DatabaseHelper.instance.userExists(
        _mobileController.text.trim(),
      );
      if (exists) {
        if (mounted) {
          messenger.showSnackBar(
            const SnackBar(
              content: Text("This mobile number is already registered. Please log in."),
              backgroundColor: AppColors.error,
            ),
          );
        }
        return false;
      }

      final user = User(
        mobile: _mobileController.text.trim(),
        countryCode: '+${_selectedCountry.phoneCode}',
        password: _passwordController.text,
        merchantName: _nameController.text.trim(),
        gender: _selectedGender ?? '',
        dob: _selectedDate == null ? '' : DateFormat('dd/MM/yyyy').format(_selectedDate!),
      );

      await DatabaseHelper.instance.insertUser(user);
      return true;
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text("Registration failed: ${e.toString()}"),
            backgroundColor: AppColors.error,
          ),
        );
      }
      return false;
    }
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                        Text("Create your account", style: AppTextStyles.heading.copyWith(fontSize: 28)),
                        const SizedBox(height: 8),
                        Text("Track your money in one place.", style: AppTextStyles.subtitle.copyWith(fontSize: 16)),
                        const SizedBox(height: 40),
                        PremiumTextField(
                          label: "Mobile Number",
                          controller: _mobileController,
                          hasBorder: true,
                          keyboardType: TextInputType.phone,
                          hintText: "98765 43210",
                          errorText: _mobileError,
                          onChanged: (v) => setState(() => _mobileError = null),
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
                          trailingIcon: const Icon(Icons.check_circle, color: AppColors.teal, size: 22),
                          helperText: "We'll send a 6-digit code to verify this number",
                        ),
                        const SizedBox(height: 24),
                        PremiumTextField(
                          label: "Full Name",
                          controller: _nameController,
                          hintText: "Rahul Sharma",
                          errorText: _nameError,
                          onChanged: (v) => setState(() => _nameError = null),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Gender",
                                    style: AppTextStyles.label.copyWith(
                                      color: _genderError != null ? AppColors.error : AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 52,
                                    padding: const EdgeInsets.symmetric(horizontal: 14),
                                    decoration: BoxDecoration(
                                      color: AppColors.inputBg,
                                      borderRadius: BorderRadius.circular(12),
                                      border: _genderError != null ? Border.all(color: AppColors.error, width: 1.5) : null,
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: _selectedGender,
                                        hint: Text("Select", style: AppTextStyles.fieldValue.copyWith(color: AppColors.textSecondary.withValues(alpha: 0.5))),
                                        icon: const Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
                                        items: ["Male", "Female", "Other"].map((String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value, style: AppTextStyles.fieldValue),
                                          );
                                        }).toList(),
                                        onChanged: (newValue) {
                                          setState(() {
                                            _selectedGender = newValue;
                                            _genderError = null;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                  if (_genderError != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Text(_genderError!, style: AppTextStyles.subtitle.copyWith(fontSize: 11, color: AppColors.error, fontWeight: FontWeight.w500)),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Date of Birth",
                                    style: AppTextStyles.label.copyWith(
                                      color: _dobError != null ? AppColors.error : AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  GestureDetector(
                                    onTap: () => _selectDate(context),
                                    child: Container(
                                      height: 52,
                                      padding: const EdgeInsets.symmetric(horizontal: 14),
                                      decoration: BoxDecoration(
                                        color: AppColors.inputBg,
                                        borderRadius: BorderRadius.circular(12),
                                        border: _dobError != null ? Border.all(color: AppColors.error, width: 1.5) : null,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            _selectedDate == null 
                                                ? "DD/MM/YYYY" 
                                                : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                                            style: AppTextStyles.fieldValue.copyWith(
                                              color: _selectedDate == null ? AppColors.textSecondary.withValues(alpha: 0.5) : AppColors.textPrimary,
                                            ),
                                          ),
                                          const Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.textSecondary),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (_dobError != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Text(_dobError!, style: AppTextStyles.subtitle.copyWith(fontSize: 11, color: AppColors.error, fontWeight: FontWeight.w500)),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        PremiumTextField(
                          label: "Password",
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          hintText: "••••••••",
                          topTrailingText: "min. 8 characters",
                          errorText: _passwordError,
                          onChanged: (v) => setState(() => _passwordError = null),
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
                        Row(
                          children: [
                            Expanded(child: PasswordStrengthBar(strength: _passwordStrength)),
                            const SizedBox(width: 12),
                            Text(
                              _passwordStrength >= 3 ? "Strong" : (_passwordStrength >= 1 ? "Weak" : ""),
                              style: AppTextStyles.label.copyWith(color: _passwordStrength >= 3 ? AppColors.teal : Colors.orange),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        PremiumTextField(
                          label: "Re-enter Password",
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          hintText: "••••••••",
                          errorText: _confirmPasswordError,
                          onChanged: (v) => setState(() => _confirmPasswordError = null),
                          trailingIcon: Icon(
                            _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: AppColors.textSecondary.withValues(alpha: 0.5),
                            size: 22,
                          ),
                          onTrailingIconTap: () {
                            setState(() {
                              _obscureConfirmPassword = !_obscureConfirmPassword;
                            });
                          },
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
                      text: "Create Account",
                      onTap: () async {
                        if (!_validateFields()) {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all required fields correctly."),
                              backgroundColor: AppColors.error,
                            ),
                          );
                          return;
                        }

                        final messenger = ScaffoldMessenger.of(context);
                        final navigator = Navigator.of(context);

                        final success = await _saveRegistration();
                        if (!success) return;
                        if (!mounted) return;

                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text("Account created successfully. Please log in."),
                            backgroundColor: AppColors.teal,
                          ),
                        );

                        navigator.pushReplacement(
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w500),
                    children: [
                      TextSpan(
                        text: "Log In",
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.gold,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
