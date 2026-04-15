import 'dart:convert';
import 'package:http/http.dart' as http;

class OTPService {
  static const String baseUrl = "http://100.55.20.124:8080";

  /// 📤 SEND OTP
  static Future<Map<String, dynamic>> sendOTP(String identifier) async {
    final url = Uri.parse("$baseUrl/auth/send-otp");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "identifier": identifier,
      }),
    );

    return _handleResponse(response);
  }

  /// ✅ VERIFY OTP
  static Future<Map<String, dynamic>> verifyOTP(
      String identifier, String code) async {
    final url = Uri.parse("$baseUrl/auth/verify-otp");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "identifier": identifier,
        "code": code,
      }),
    );

    return _handleResponse(response);
  }

static Map<String, dynamic> _handleResponse(http.Response response) {
  final contentType = response.headers['content-type'] ?? '';
  
  // ✅ Only decode if it's actually JSON
  if (contentType.contains('application/json')) {
    final data = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    } else {
      throw Exception(data["error"] ?? "Something went wrong");
    }
  } else {
    // Plain text response
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return {"message": response.body}; // wrap it
    } else {
      throw Exception(response.body);
    }
  }
}
}