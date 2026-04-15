import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthService {
  static const String baseUrl = "http://100.55.20.124:8080";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// ================= STORAGE KEYS =================
  static const String accessKey = "access_token";
  static const String refreshKey = "refresh_token";

  /// 📝 SIGNUP
  Future<Map<String, dynamic>> signup(String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/auth/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return _handleResponse(res);
  }

  /// 🔐 LOGIN
  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    final data = _handleResponse(res);

    /// ✅ SAVE BOTH TOKENS
    await saveTokens(
      data["access_token"],
      data["refresh_token"],
    );

    return data;
  }

  /// 💾 SAVE BOTH TOKENS
  Future<void> saveTokens(String access, String refresh) async {
    await _storage.write(key: accessKey, value: access);
    await _storage.write(key: refreshKey, value: refresh);
  }

  /// 🎟 GET ACCESS TOKEN
  Future<String?> getAccessToken() async {
    return await _storage.read(key: accessKey);
  }

  /// 🔄 GET REFRESH TOKEN
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: refreshKey);
  }

  /// 🔐 CHECK LOGIN
  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();

    if (token == null) return false;

    return !JwtDecoder.isExpired(token);
  }

  /// 🚪 LOGOUT
  Future<void> logout() async {
    await _storage.delete(key: accessKey);
    await _storage.delete(key: refreshKey);
  }

  /// ================= 🔄 REFRESH TOKEN =================

  Future<String?> refreshAccessToken() async {
    final refreshToken = await getRefreshToken();

    if (refreshToken == null) return null;

    /// If refresh also expired → logout
    if (JwtDecoder.isExpired(refreshToken)) {
      await logout();
      return null;
    }

    try {
      final res = await http.post(
        Uri.parse("$baseUrl/auth/refresh"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "refresh_token": refreshToken,
        }),
      );

      final data = _handleResponse(res);

      final newAccess = data["access_token"];

      /// Save new access token
      await _storage.write(key: accessKey, value: newAccess);

      return newAccess;
    } catch (e) {
      await logout();
      return null;
    }
  }

  /// ================= 🧠 GET VALID TOKEN =================

  Future<String?> getValidAccessToken() async {
    final token = await getAccessToken();

    if (token == null) return null;

    /// If still valid → return
    if (!JwtDecoder.isExpired(token)) {
      return token;
    }

    /// If expired → refresh
    return await refreshAccessToken();
  }

  /// ================= COMMON =================

  Map<String, dynamic> _handleResponse(http.Response res) {
    final data = jsonDecode(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return data;
    } else {
      throw Exception(data["error"] ?? "Something went wrong");
    }
  }
}