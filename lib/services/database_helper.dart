import 'package:hive_flutter/hive_flutter.dart';

// ─── User model (from Register screen) ───────────────────────────────────────
class User {
  final String mobile;
  final String countryCode;
  final String password;
  final String merchantName;
  final String gender;
  final String dob;

  User({
    required this.mobile,
    required this.countryCode,
    required this.password,
    required this.merchantName,
    required this.gender,
    required this.dob,
  });

  Map<String, dynamic> toMap() => {
        'mobile': mobile,
        'country_code': countryCode,
        'password': password,
        'merchant_name': merchantName,
        'gender': gender,
        'dob': dob,
      };

  factory User.fromMap(Map<dynamic, dynamic> map) => User(
        mobile: map['mobile'] as String,
        countryCode: map['country_code'] as String,
        password: map['password'] as String,
        merchantName: map['merchant_name'] as String,
        gender: map['gender'] as String,
        dob: map['dob'] as String,
      );
}

// ─── MerchantProfile model (from Merchant Profile screen) ────────────────────
class MerchantProfile {
  final String mobile; // FK → User.mobile
  final String merchantType;
  final String merchantName;
  final String contactNumber;
  final String address;
  final String city;
  final String pincode;
  final String status;

  MerchantProfile({
    required this.mobile,
    required this.merchantType,
    required this.merchantName,
    required this.contactNumber,
    required this.address,
    required this.city,
    required this.pincode,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
        'mobile': mobile,
        'merchant_type': merchantType,
        'merchant_name': merchantName,
        'contact_number': contactNumber,
        'address': address,
        'city': city,
        'pincode': pincode,
        'status': status,
      };

  factory MerchantProfile.fromMap(Map<dynamic, dynamic> map) => MerchantProfile(
        mobile: map['mobile'] as String,
        merchantType: map['merchant_type'] as String? ?? '',
        merchantName: map['merchant_name'] as String? ?? '',
        contactNumber: map['contact_number'] as String? ?? '',
        address: map['address'] as String? ?? '',
        city: map['city'] as String? ?? '',
        pincode: map['pincode'] as String? ?? '',
        status: map['status'] as String? ?? 'Active',
      );
}

// ─── DatabaseHelper ───────────────────────────────────────────────────────────
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static const String _userBoxName = 'users';
  static const String _profileBoxName = 'merchant_profiles';
  static const String _sessionBoxName = 'session';

  DatabaseHelper._init();

  /// Call once at app startup from main()
  Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isBoxOpen(_userBoxName)) {
      await Hive.openBox(_userBoxName);
    }
    if (!Hive.isBoxOpen(_profileBoxName)) {
      await Hive.openBox(_profileBoxName);
    }
    if (!Hive.isBoxOpen(_sessionBoxName)) {
      await Hive.openBox(_sessionBoxName);
    }
  }

  Box _box(String name) {
    if (!Hive.isBoxOpen(name)) {
      throw HiveError('Box "$name" is not open. Call DatabaseHelper.instance.init() first.');
    }
    return Hive.box(name);
  }

  // ── User ──────────────────────────────────────────────────────────────────

  Future<void> insertUser(User user) async {
    await _box(_userBoxName).put(user.mobile, user.toMap());
  }

  Future<User?> getUserByMobile(String mobile) async {
    final map = _box(_userBoxName).get(mobile);
    if (map == null) return null;
    return User.fromMap(Map<dynamic, dynamic>.from(map as Map));
  }

  Future<bool> userExists(String mobile) async {
    return _box(_userBoxName).containsKey(mobile);
  }

  // ── MerchantProfile ───────────────────────────────────────────────────────

  Future<void> saveMerchantProfile(MerchantProfile profile) async {
    await _box(_profileBoxName).put(profile.mobile, profile.toMap());
  }

  Future<MerchantProfile?> getMerchantProfile(String mobile) async {
    final map = _box(_profileBoxName).get(mobile);
    if (map == null) return null;
    return MerchantProfile.fromMap(Map<dynamic, dynamic>.from(map as Map));
  }

  // ── Session (logged-in user) ──────────────────────────────────────────────

  Future<void> saveSession(String mobile) async {
    await _box(_sessionBoxName).put('current_mobile', mobile);
  }

  String? getSessionMobile() {
    return _box(_sessionBoxName).get('current_mobile') as String?;
  }

  Future<void> clearSession() async {
    await _box(_sessionBoxName).delete('current_mobile');
  }

  Future<void> close() async {
    await Hive.close();
  }
}
