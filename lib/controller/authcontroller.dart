import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:nammawave/models/authuser.dart';
import 'package:nammawave/services/authscreen/authservice.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;
  final Rx<AuthUser?> currentUser = Rx<AuthUser?>(null);

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  /// 🔍 Check Login On App Start
  Future<void> checkLoginStatus() async {
    isLoggedIn.value = await _authService.isLoggedIn();

    if (isLoggedIn.value) {
      await loadUserFromToken();
    }
  }

  /// 🔥 Google Login
  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;

      await _authService.signInWithGoogle();

      isLoggedIn.value = await _authService.isLoggedIn();

      if (isLoggedIn.value) {
        await loadUserFromToken();
        print("Login Success ✅");
      }
    } catch (e) {
      print("Login error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// 🧠 Decode JWT & Load User
  Future<void> loadUserFromToken() async {
    final token = await _authService.getToken();

    if (token == null) return;

    if (JwtDecoder.isExpired(token)) {
      currentUser.value = null;
      isLoggedIn.value = false;
      return;
    }

    final decodedToken = JwtDecoder.decode(token);

    currentUser.value = AuthUser.fromMap(decodedToken);
  }

  /// 🚪 Logout
  Future<void> logout() async {
    await _authService.logout();
    currentUser.value = null;
    isLoggedIn.value = false;
  }

  /// 🎟 Get Token
  Future<String?> getToken() async {
    return await _authService.getToken();
  }
}