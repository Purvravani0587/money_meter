import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../services/database_helper.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/premium_text_field.dart';
import '../widgets/premium_button.dart';
import 'home_screen.dart';

class MerchantProfileScreen extends StatefulWidget {
  final String? mobile;

  const MerchantProfileScreen({super.key, this.mobile});

  @override
  State<MerchantProfileScreen> createState() => _MerchantProfileScreenState();
}

class _MerchantProfileScreenState extends State<MerchantProfileScreen> {
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();
  
  User? _user;
  String? _merchantType;
  String _status = "Active";
  bool _isLoadingLocation = false;

  @override
  void initState() {
    super.initState();
    _loadSavedMerchantProfile();
  }

  Future<void> _loadSavedMerchantProfile() async {
    final mobile = widget.mobile ?? DatabaseHelper.instance.getSessionMobile();
    if (mobile == null || mobile.isEmpty) return;

    final user = await DatabaseHelper.instance.getUserByMobile(mobile);
    final profile = await DatabaseHelper.instance.getMerchantProfile(mobile);

    if (!mounted) return;

    setState(() {
      _user = user;
      _merchantType = profile?.merchantType;
      _status = profile?.status ?? 'Active';
      _nameController.text = user?.merchantName ?? profile?.merchantName ?? '';
      _contactController.text = profile?.contactNumber ?? '';
      _addressController.text = profile?.address ?? '';
      _cityController.text = profile?.city ?? '';
      _pincodeController.text = profile?.pincode ?? '';
    });
  }

  Future<void> _saveMerchantProfile() async {
    final mobile = widget.mobile ?? DatabaseHelper.instance.getSessionMobile();
    if (mobile == null || mobile.isEmpty) return;

    final profile = MerchantProfile(
      mobile: mobile,
      merchantType: _merchantType ?? '',
      merchantName: _nameController.text.trim(),
      contactNumber: _contactController.text.trim(),
      address: _addressController.text.trim(),
      city: _cityController.text.trim(),
      pincode: _pincodeController.text.trim(),
      status: _status,
    );

    await DatabaseHelper.instance.saveMerchantProfile(profile);
  }

  Future<void> _getCurrentLocation() async {
    if (mounted) setState(() => _isLoadingLocation = true);
    
    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Check if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled.';
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied';
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        throw 'Location permissions are permanently denied, we cannot request permissions.';
      } 

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      final geocoding = Geocoding();
      List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address = "${place.street}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
        if (!mounted) return;
        setState(() {
          _addressController.text = address;
          _cityController.text = place.locality ?? "";
          _pincodeController.text = place.postalCode ?? "";
        });
      }
    } catch (e) {
      String message = e.toString();
      if (message.contains('permission') || message.contains('manifest')) {
        message = 'Location permission denied. Please allow location access from app settings.';
      } else if (message.contains('disabled')) {
        message = 'Location services are disabled. Please turn on GPS.';
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isLoadingLocation = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark overlay background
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
                      "Merchant profile",
                      style: AppTextStyles.heading.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              if (_user != null) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Registered details", style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 12),
                        _buildInfoRow("Mobile number", _user!.mobile),
                        const SizedBox(height: 8),
                        _buildInfoRow("Gender", _user!.gender),
                        const SizedBox(height: 8),
                        _buildInfoRow("Date of birth", _user!.dob),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Merchant Type
                      _buildLabel("Merchant type"),
                      _buildDropdown(
                        value: _merchantType,
                        hint: "-- Select --",
                        items: ["Retailer", "Wholesaler", "Distributor"],
                        onChanged: (v) => setState(() => _merchantType = v),
                      ),
                      
                      const SizedBox(height: 16),
                      PremiumTextField(
                        label: "Merchant name",
                        controller: _nameController,
                        hintText: "Merchant name",
                      ),
                      
                      const SizedBox(height: 16),
                      PremiumTextField(
                        label: "Contact number",
                        controller: _contactController,
                        hintText: "Contact number",
                        keyboardType: TextInputType.phone,
                      ),
                      
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildLabel("Address"),
                          GestureDetector(
                            onTap: _isLoadingLocation ? null : _getCurrentLocation,
                            child: Row(
                              children: [
                                _isLoadingLocation 
                                  ? const SizedBox(height: 14, width: 14, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.teal))
                                  : const Icon(Icons.my_location, size: 14, color: AppColors.teal),
                                const SizedBox(width: 4),
                                Text(
                                  "Current Location",
                                  style: AppTextStyles.label.copyWith(color: AppColors.teal, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          controller: _addressController,
                          maxLines: 3,
                          style: AppTextStyles.fieldValue,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Address",
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                              label: "Pincode",
                              controller: _pincodeController,
                              hintText: "Pincode",
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      _buildLabel("Status"),
                      _buildDropdown(
                        value: _status,
                        items: ["Active", "Inactive"],
                        onChanged: (v) => setState(() => _status = v!),
                      ),
                      
                      const SizedBox(height: 16),
                      _buildLabel("Upload GST certificate / Udyam registration"),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.upload_outlined, size: 20, color: Colors.grey),
                            const SizedBox(width: 8),
                            Text(
                              "Browse... no file selected",
                              style: AppTextStyles.subtitle.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      PremiumButton(
                        text: "Save merchant profile",
                        onTap: () async {
                          final navigator = Navigator.of(context);
                          await _saveMerchantProfile();
                          if (!mounted) return;
                          navigator.pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                            (route) => false,
                          );
                        },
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: AppTextStyles.label.copyWith(color: AppColors.textPrimary)),
    );
  }

  Widget _buildDropdown({
    required String? value,
    String? hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: hint != null ? Text(hint, style: AppTextStyles.fieldValue.copyWith(color: Colors.grey)) : null,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: AppTextStyles.fieldValue))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(label, style: AppTextStyles.subtitle.copyWith(fontSize: 13, color: AppColors.textSecondary)),
        ),
        Expanded(
          flex: 5,
          child: Text(value, style: AppTextStyles.fieldValue.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
