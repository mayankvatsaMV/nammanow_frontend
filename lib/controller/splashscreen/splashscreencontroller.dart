import 'package:get/get.dart';
import 'package:nammawave/controller/authcontroller.dart';
import 'package:nammawave/controller/locationcontroller.dart';
import 'package:nammawave/screens/authscreen/authscreen.dart';
import 'package:nammawave/screens/landingscreen/widgets/screens/landingscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboardingscreen.dart';
import 'package:nammawave/services/profilescreen/profile_local_storage_service.dart';
import 'package:nammawave/services/profileservcies/profileservice.dart';
import 'package:nammawave/services/splashscreen/locationservice.dart';

class SplashController extends GetxController {
  final LocationService _locationService = LocationService();

  final LocationController _locationController = Get.find<LocationController>();
  final AuthController _authController = Get.find<AuthController>();

  final isLoading = false.obs;

  Future<void> requestLocation() async {
    try {
      isLoading.value = true;

      /// 1️⃣ Load Location
      final locationData = await _locationService.getUserLocationData();

      if (locationData != null) {
        _locationController.setLocation(
          cityName: locationData["city"] ?? "",
          cityCodeValue: locationData["cityCode"] ?? "",
          localityName: locationData["locality"] ?? "",
          stateName: locationData["state"] ?? "",
        );
      }

      /// 2️⃣ Ensure Auth State Loaded
      await _authController.checkLoginStatus();

      /// 3️⃣ Check Local Profile
      // final storedProfile = await ProfileStorageService.getProfile();
      final storedProfile=await ProfileService().getProfile();


      isLoading.value = false;

      /// 4️⃣ Navigation Logic
      final isLoggedIn = _authController.currentUser.value != null;

      if (!isLoggedIn) {
        // Not logged in → show login screen
        Get.offAll(() => const LoginScreen());
      } else if (storedProfile.fullName =="") {
        // Logged in but no profile → onboarding
        Get.offAll(() => OnboardingScreen(onComplete: () => Get.offAll(() => LandingScreen()),));
      } else {
        // Logged in + profile exists → landing
        Get.offAll(() => LandingScreen());
      }
    } catch (e) {
      isLoading.value = false;
      Get.offAll(() => const LoginScreen());
    }
  }
}