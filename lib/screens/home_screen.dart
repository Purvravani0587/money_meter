import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import '../services/database_helper.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'merchant_profile_screen.dart';
import 'masters/masters_screen.dart';
import 'masters/clients_list_screen.dart';
import 'masters/add_client_screen.dart';
import 'masters/products_list_screen.dart';
import 'masters/add_product_screen.dart';
import 'masters/team_list_screen.dart';
import 'masters/add_team_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _merchantName = 'Merchant';
  User? _profileUser;
  MerchantProfile? _merchantProfile;
  bool _isProfileLoading = false;
 

  @override
  void initState() {
    super.initState();
    _loadMerchantName();
    _loadProfileData();
  }

  Future<void> _loadMerchantName() async {
    final currentMobile = DatabaseHelper.instance.getSessionMobile();
    String name = 'Merchant';

    if (currentMobile != null && currentMobile.isNotEmpty) {
      final user = await DatabaseHelper.instance.getUserByMobile(currentMobile);
      if (user != null && user.merchantName.isNotEmpty) {
        name = user.merchantName;
      }
    }

    if (!mounted) return;
    setState(() {
      _merchantName = name;
    });
  }

  Future<void> _loadProfileData() async {
    final currentMobile = DatabaseHelper.instance.getSessionMobile();
    if (currentMobile == null || currentMobile.isEmpty) {
      return;
    }

    setState(() {
      _isProfileLoading = true;
    });

    final user = await DatabaseHelper.instance.getUserByMobile(currentMobile);
    final profile = await DatabaseHelper.instance.getMerchantProfile(currentMobile);

    if (!mounted) return;
    setState(() {
      _profileUser = user;
      _merchantProfile = profile;
      _isProfileLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _selectedIndex == 1
            ? MastersContent(
                onBack: () {
                  setState(() {
                    _selectedIndex = 0;
                  });
                },
                onSelect: (v) {
                  if (v == 'clients') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ClientsListScreen()));
                  } else if (v == 'add_client') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddClientScreen()));
                  } else if (v == 'products') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsListScreen()));
                  } else if (v == 'add_product') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductScreen()));
                  } else if (v == 'team') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const TeamListScreen()));
                  } else if (v == 'add_team') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTeamScreen()));
                  }
                },
              )
            : _selectedIndex == 4
                ? _buildProfilePage()
                : SingleChildScrollView(
                    child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Image.asset('images/logo.png', height: 32, width: 32, errorBuilder: (c, e, s) => const Icon(Icons.account_balance_wallet, color: AppColors.gold)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Hello,", style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
                          Text(_merchantName, style: AppTextStyles.heading.copyWith(fontSize: 18)),
                          Text("Merchant ID: MRC123456", style: AppTextStyles.subtitle.copyWith(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
            ),
                    Stack(
                      children: [
                        const Icon(Icons.notifications_none_outlined, size: 28, color: AppColors.textPrimary),
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            height: 8,
                            width: 8,
                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),

              // 2. Summary Card (Gold Gradient)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFC9963E), Color(0xFFE5B96F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Receivable", style: AppTextStyles.subtitle.copyWith(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w500)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 12, color: Colors.white),
                                const SizedBox(width: 4),
                                Text("This Month", style: AppTextStyles.label.copyWith(color: Colors.white, fontSize: 10)),
                                const Icon(Icons.keyboard_arrow_down, size: 12, color: Colors.white),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("₹ 0", style: AppTextStyles.heading.copyWith(color: Colors.white, fontSize: 28)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text("Last updated: 10 May 2025, 09:30 AM", style: AppTextStyles.subtitle.copyWith(color: Colors.white.withValues(alpha: 0.8), fontSize: 10)),
                          const SizedBox(width: 4),
                          Icon(Icons.refresh, size: 12, color: Colors.white.withValues(alpha: 0.8)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 3. Stats Row
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildMiniStatCard(Icons.account_balance_wallet_outlined, "MTD Collection", "₹ 0"),
                  _buildMiniStatCard(Icons.description_outlined, "MTD Bill Amount", "₹ 0"),

                ],
              ),
              const SizedBox(height: 10,),
              Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                _buildMiniStatCard(Icons.lock_outline, "Unbilled Amount", "₹ 0"),
                _buildMiniStatCard(Icons.payments_outlined, "Today's Delivery", "₹ 0"),
              ],),

              const SizedBox(height: 24),

              // 4. Generate Invoice & Today's summary (replaces Recent Activity)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.secureChipBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.teal.withValues(alpha: 0.12)),
                        ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.receipt_long, size: 28, color: AppColors.teal),
                                const SizedBox(height: 8),
                                Text(
                                  "Generate Invoice",
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.fieldValue.copyWith(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.teal),
                                ),
                              ],
                            ),
                          ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 6,
                      child: Column(
                        children: [
                          _buildSummaryRow(Icons.local_shipping_outlined, "Today's Delivery Done", "₹ 212", 3),
                          const SizedBox(height: 10),
                          _buildSummaryRow(Icons.monetization_on_outlined, "Today's Collection", "₹ 32,600", 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 5. Grow your business banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFFF0F7F4), borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.verified_user_outlined, color: Color(0xFFD4AF37)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Grow your business", style: AppTextStyles.fieldValue.copyWith(fontSize: 14, fontWeight: FontWeight.w700)),
                            Text("Track collections, manage clients and grow your business faster.", style: AppTextStyles.subtitle.copyWith(fontSize: 10, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.teal, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), elevation: 0),
                        child: const Text("Explore More", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withValues(alpha: 0.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: Colors.grey[300]!,
              hoverColor: Colors.grey[100]!,
              gap: 8,
              activeColor: AppColors.gold,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: AppColors.gold.withValues(alpha: 0.1),
              color: Colors.grey[400]!,
              tabs: const [
                GButton(
                  icon: Icons.home_outlined,
                  text: 'Home',
                ),
                GButton(
                  icon: Icons.grid_view,
                  text: 'Master',
                ),
                GButton(
                  icon: Icons.add_circle_outline,
                  text: 'Add',
                ),
                GButton(
                  icon: Icons.analytics_outlined,
                  text: 'MIS',
                ),
                GButton(
                  icon: Icons.person_outline,
                  text: 'Profile',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                // Directly switch to Master tab when tapped
                if (index == 1) {
                  setState(() {
                    _selectedIndex = index;
                  });
                  return;
                }

                // Profile tab loads profile data
                if (index == 4) {
                  setState(() {
                    _selectedIndex = index;
                  });
                  _loadProfileData();
                  return;
                }

                // Default: set selected index for other tabs
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(String label, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.subtitle.copyWith(color: AppColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 6),
          Text(value.isNotEmpty ? value : 'Not set', style: AppTextStyles.fieldValue.copyWith(fontSize: 14, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildProfilePage() {
    if (_isProfileLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final user = _profileUser;
    final profile = _merchantProfile;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile', style: AppTextStyles.heading.copyWith(fontSize: 28)),
            const SizedBox(height: 16),
            Text('Saved merchant and registration data', style: AppTextStyles.subtitle.copyWith(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            _buildProfileCard('Merchant Name', profile?.merchantName ?? user?.merchantName ?? ''),
            _buildProfileCard('Mobile Number', user?.mobile ?? ''),
            _buildProfileCard('Gender', user?.gender ?? ''),
            _buildProfileCard('Date of Birth', user?.dob ?? ''),
            _buildProfileCard('Merchant Type', profile?.merchantType ?? ''),
            _buildProfileCard('Contact Number', profile?.contactNumber ?? ''),
            _buildProfileCard('Address', profile?.address ?? ''),
            _buildProfileCard('City', profile?.city ?? ''),
            _buildProfileCard('Pincode', profile?.pincode ?? ''),
            _buildProfileCard('Status', profile?.status ?? 'Active'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MerchantProfileScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: const Text('Edit Profile', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStatCard(IconData icon, String label, String value) {
    return Expanded(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: AppColors.secureChipBg, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, size: 16, color: AppColors.teal),
            ),
            const SizedBox(height: 8),
            Text(textAlign: TextAlign.center,label,style: AppTextStyles.subtitle.copyWith(fontSize: 9, color: AppColors.textSecondary)),
            const SizedBox(height: 2),
            Text(value, style: AppTextStyles.fieldValue.copyWith(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  

  Widget _buildSummaryRow(IconData icon, String title, String amount, int badgeCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppColors.secureChipBg, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 18, color: AppColors.teal),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(title, style: AppTextStyles.fieldValue.copyWith(fontSize: 11, fontWeight: FontWeight.w700)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: AppTextStyles.fieldValue.copyWith(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.teal)),
            ],
          ),
          const SizedBox(width: 4),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
            child: Text(badgeCount.toString(), style: AppTextStyles.subtitle.copyWith(color: Colors.white, fontSize: 10)),
          ),
        ],
      ),
    );
  }
}
