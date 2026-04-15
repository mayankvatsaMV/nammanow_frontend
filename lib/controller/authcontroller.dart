import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:nammawave/models/authuser.dart';
import 'package:nammawave/services/authscreen/authservice.dart';
import 'package:nammawave/services/authscreen/otpservice.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;

  /// OTP Flow State
  final RxBool otpSent = false.obs;
  final RxBool otpVerified = false.obs;

  final Rx<AuthUser?> currentUser = Rx<AuthUser?>(null);

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  /// 🔍 Check Login On App Start
  Future<void> checkLoginStatus() async {
    final token = await _authService.getValidAccessToken();

    if (token != null) {
      isLoggedIn.value = true;
      await loadUserFromToken();
    } else {
      isLoggedIn.value = false;
    }
  }

  // ================= OTP FLOW =================

  Future<void> sendOTP(String email) async {
    try {
      isLoading.value = true;

      await OTPService.sendOTP(email);

      otpSent.value = true;

      Get.snackbar("Success", "OTP sent to email");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOTP(String email, String code) async {
    try {
      isLoading.value = true;

      await OTPService.verifyOTP(email, code);

      otpVerified.value = true;

      Get.snackbar("Success", "OTP verified");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signup(String email, String password) async {
    if (!otpVerified.value) {
      Get.snackbar("Error", "Please verify OTP first");
      return;
    }

    try {
      isLoading.value = true;

      await _authService.signup(email, password);

      Get.snackbar("Success", "Account created. Please login.");

      otpSent.value = false;
      otpVerified.value = false;

      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= LOGIN =================

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final res = await _authService.login(email, password);

      final accessToken = res["access_token"];
      final refreshToken = res["refresh_token"];

      await _authService.saveTokens(accessToken, refreshToken);

      /// 🧾 LOGGING
      if (kDebugMode) {
        print("🔐 ACCESS TOKEN → $accessToken");
        print("🔐 REFRESH TOKEN → $refreshToken");

        if (accessToken != null) {
          final accessExpiry = JwtDecoder.getExpirationDate(accessToken);

          print(
            "⏳ Access Expiry (ms) → ${accessExpiry.millisecondsSinceEpoch}",
          );
          print("🕒 Access Expiry → $accessExpiry");
          print("✅ Access Expired? → ${JwtDecoder.isExpired(accessToken)}");
        }

        if (refreshToken != null) {
          final refreshExpiry = JwtDecoder.getExpirationDate(refreshToken);

          print(
            "⏳ Refresh Expiry (ms) → ${refreshExpiry.millisecondsSinceEpoch}",
          );
          print("🕒 Refresh Expiry → $refreshExpiry");
          print("✅ Refresh Expired? → ${JwtDecoder.isExpired(refreshToken)}");
        }
      }

      isLoggedIn.value = true;

      await loadUserFromToken();

      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar("Error", "Invalid credentials");
    } finally {
      isLoading.value = false;
    }
  }

  // ================= TOKEN HANDLING =================

  Future<void> loadUserFromToken() async {
    final token = await _authService.getValidAccessToken();

    if (token == null) return;

    if (kDebugMode) {
      print("🔍 Loaded Token → $token");
    }

    final expiry = JwtDecoder.getExpirationDate(token);

    if (kDebugMode) {
      print("⏳ Stored Token Expiry (ms) → ${expiry.millisecondsSinceEpoch}");
      print("🕒 Stored Token Expiry → $expiry");
    }

    if (JwtDecoder.isExpired(token)) {
      if (kDebugMode) {
        print("❌ Token expired");
      }

      currentUser.value = null;
      isLoggedIn.value = false;
      return;
    }

    if (kDebugMode) {
      print("✅ Token still valid");
    }

    final decodedToken = JwtDecoder.decode(token);

    if (kDebugMode) {
      print("👤 Decoded User → $decodedToken");
    }

    currentUser.value = AuthUser.fromMap(decodedToken);
  }

  Future<void> logout() async {
    await _authService.logout();
    currentUser.value = null;
    isLoggedIn.value = false;
  }

  Future<String?> getToken() async {
    return await _authService.getValidAccessToken();
  }
}
