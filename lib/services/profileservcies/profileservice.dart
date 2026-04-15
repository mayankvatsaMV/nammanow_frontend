import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:nammawave/models/profilescreen/profilemodel.dart';

class ProfileService {
  static const String baseUrl = "http://100.55.20.124:8080";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// 🔑 Get Token
  Future<String?> _getToken() async {
    return await _storage.read(key: "access_token");
  }

  // ================= GET PROFILE =================

  Future<ProfileModel> getProfile() async {
    final token = await _getToken();

    if (token == null) {
      throw Exception("Unauthorized");
    }

    final res = await http.get(
      Uri.parse("$baseUrl/user/profile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return ProfileModel.fromMap(data);
    } else {
      throw Exception("Failed to fetch profile");
    }
  }

  // ================= UPDATE PROFILE =================

  Future<bool> updateProfile(ProfileModel profile) async {
    final token = await _getToken();

    if (token == null) {
      throw Exception("Unauthorized");
    }

    final res = await http.put(
      Uri.parse("$baseUrl/user/profile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(profile.toMap()),
    );

    if (res.statusCode == 200) {
      return true;
    } else {
      final data = jsonDecode(res.body);
      throw Exception(data["error"] ?? "Update failed");
    }
  }
}