import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:nammawave/models/profilescreen/profilemodel.dart';

class ProfileStorageService {
  static const _storage = FlutterSecureStorage();
  static const _profileKey = 'user_profile';
  
  /// Save profile securely
  static Future<void> saveProfile(ProfileModel profile) async {
    final jsonString = jsonEncode(profile.toMap());
    await _storage.write(key: _profileKey, value: jsonString);
  }

  /// Fetch profile from secure storage
  static Future<ProfileModel?> getProfile() async {

    final jsonString = await _storage.read(key: _profileKey);

    if (jsonString == null) return null;

    final Map<String, dynamic> data = jsonDecode(jsonString);
    return ProfileModel.fromMap(data);
  }

  /// Delete profile from storage
  static Future<void> deleteProfile() async {
    await _storage.delete(key: _profileKey);
  }
}