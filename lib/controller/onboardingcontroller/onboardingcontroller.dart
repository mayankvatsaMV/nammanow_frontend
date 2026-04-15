import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nammawave/models/profilescreen/profilemodel.dart';
import 'package:nammawave/services/profileservcies/profileservice.dart';
// ─────────────────────────────────────────────────────────────────────────────
// CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────

class OnboardingController extends GetxController {
  // ── Identity ──────────────────────────────────────────────────────────────
  final editName = ''.obs;
  final editUsername = ''.obs;
  final pendingPhoto = Rx<File?>(null);
  final isUploadingPhoto = false.obs;
  final isCheckingUsername = false.obs;
  final isUsernameAvailable = true.obs;

  // ── Interests ─────────────────────────────────────────────────────────────
  final editInterests = <String>[].obs;

  // ── Social Role ───────────────────────────────────────────────────────────
  final editRole = 'both'.obs;
  final editInstagram = ''.obs;
  final editLinkedin = ''.obs;

  // ── Verification ──────────────────────────────────────────────────────────
  final isAadhaarVerified = false.obs;
  final isVerifying = false.obs;

  // ── Permissions ───────────────────────────────────────────────────────────
  final locationGranted = false.obs;
  final notificationsGranted = false.obs;

  // ── Save state ────────────────────────────────────────────────────────────
  final isSaving = false.obs;
  final saveError = Rx<String?>(null);

  // ── Internal ──────────────────────────────────────────────────────────────
  Worker? _usernameWorker;
  final _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _startUsernameDebounce();
  }

  @override
  void onClose() {
    _usernameWorker?.dispose();
    super.onClose();
  }

  // ── Username ──────────────────────────────────────────────────────────────

  void _startUsernameDebounce() {
    _usernameWorker = debounce(
      editUsername,
      (_) => _checkUsernameAvailability(),
      time: const Duration(milliseconds: 600),
    );
  }

  Future<void> _checkUsernameAvailability() async {
    final username = editUsername.value.trim();
    if (username.isEmpty) return;

    isCheckingUsername.value = true;
    // Simulate API call — replace with real endpoint
    await Future.delayed(const Duration(milliseconds: 700));
    // Mock: usernames ending in odd digit are "taken"
    final lastChar = username.isNotEmpty ? username[username.length - 1] : '';
    isUsernameAvailable.value = !['1', '3', '5', '7', '9'].contains(lastChar);
    isCheckingUsername.value = false;
  }

  String _autoUsername(String name) {
    final base = name.trim().toLowerCase().replaceAll(' ', '_');
    final num = (100 + name.length * 3) % 999;
    return '${base}_$num';
  }

  /// Call from IdentityScreen whenever name changes
  void onNameChanged(String v) {
    editName.value = v;
    // Auto-suggest username only if user hasn't customised it
    final currentUser = editUsername.value;
    final suggested = _autoUsername(v);
    if (currentUser.isEmpty ||
        currentUser.startsWith(suggested.split('_').first)) {
      if (v.trim().isNotEmpty) {
        editUsername.value = suggested;
      }
    }
  }

  // ── Photo ─────────────────────────────────────────────────────────────────

  Future<void> pickPhotoFromGallery() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked == null) return;
    pendingPhoto.value = File(picked.path);
    _uploadPhoto(pendingPhoto.value!);
  }

  Future<void> pickPhotoFromCamera() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (picked == null) return;
    pendingPhoto.value = File(picked.path);
    _uploadPhoto(pendingPhoto.value!);
  }

  Future<void> _uploadPhoto(File file) async {
    isUploadingPhoto.value = true;
    // TODO: Replace with real upload logic (e.g., multipart to /user/profile-pic)
    await Future.delayed(const Duration(seconds: 2));
    isUploadingPhoto.value = false;
  }

  void showPhotoOptions() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A2E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF2E2E4E),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Profile Photo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),
            _photoOptionTile(
              icon: Icons.photo_library_rounded,
              label: 'Choose from Gallery',
              onTap: () {
                Get.back();
                pickPhotoFromGallery();
              },
            ),
            const SizedBox(height: 10),
            _photoOptionTile(
              icon: Icons.camera_alt_rounded,
              label: 'Take a Photo',
              onTap: () {
                Get.back();
                pickPhotoFromCamera();
              },
            ),
            if (pendingPhoto.value != null) ...[
              const SizedBox(height: 10),
              _photoOptionTile(
                icon: Icons.delete_outline_rounded,
                label: 'Remove Photo',
                color: const Color(0xFFFF6B6B),
                onTap: () {
                  Get.back();
                  pendingPhoto.value = null;
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _photoOptionTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = const Color(0xFFFFA040),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF12122A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF2E2E4E)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Interests ─────────────────────────────────────────────────────────────

  void toggleInterest(String interest) {
    if (editInterests.contains(interest)) {
      editInterests.remove(interest);
    } else {
      editInterests.add(interest);
    }
  }

  // ── Role ──────────────────────────────────────────────────────────────────

  void setRole(String role) => editRole.value = role;

  // ── Verification ──────────────────────────────────────────────────────────

  Future<void> startAadhaarVerification() async {
    isVerifying.value = true;
    // TODO: Hook into real Aadhaar verification SDK / backend
    await Future.delayed(const Duration(seconds: 2));
    isAadhaarVerified.value = true;
    isVerifying.value = false;
  }

  // ── Permissions ───────────────────────────────────────────────────────────

  void grantLocation() => locationGranted.value = true;
  void grantNotifications() => notificationsGranted.value = true;

  // ── Save ──────────────────────────────────────────────────────────────────

  Future<void> saveProfile() async {
    isSaving.value = true;
    saveError.value = null;

    try {
      // TODO: Replace with real API call to /user/profile
      await Future.delayed(const Duration(seconds: 1));
      final profileService = ProfileService();

      final myprofile = ProfileModel(
        id: "", // already from token
        email: "", // optional if not changing
        fullName: editName.value,
        username: editUsername.value,
        profilePic: "",
        instaId: editInstagram.value,
        linkedin: editLinkedin.value,
        interests: List.from(editInterests),
        isHost: editRole.value == "host" ? true : false,
        latitude: 11.22,
        longitude: 11.22,
      );

      // 🔥 CALL API
      await profileService.updateProfile(myprofile);

      print("✅ Profile sent to backend");

      // debugPrint('[OnboardingController] Profile saved: ${profile.toMap()}');
    } catch (e) {
      saveError.value = e.toString();
    } finally {
      isSaving.value = false;
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  bool get canProceedFromIdentity =>
      editName.value.trim().isNotEmpty &&
      editUsername.value.trim().isNotEmpty &&
      isUsernameAvailable.value;

  bool get canProceedFromInterests => editInterests.length >= 3;
}
