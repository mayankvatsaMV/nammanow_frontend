// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

// import 'package:nammawave/models/profilescreen/profilemodel.dart';
// import 'package:nammawave/services/profilescreen/profile_local_storage_service.dart';

// class ProfileController extends GetxController {
//   // ── State ─────────────────────────────────────────────────────────────────

//   final Rx<ProfileModel?> profile = Rx(null);
//   final RxBool isLoading = false.obs;
//   final RxBool isSaving = false.obs;
//   final RxBool isUploadingPhoto = false.obs;
//   final RxString errorMessage = ''.obs;

//   // Edit form state
//   final RxString editName = ''.obs;
//   final RxString editUsername = ''.obs;
//   final RxString editBio = ''.obs;
//   final RxString editRole = 'both'.obs;
//   final RxString editInstagram = ''.obs;
//   final RxString editLinkedin = ''.obs;
//   final RxList<String> editInterests = <String>[].obs;

//   // Local photo file picked but not yet uploaded
//   final Rx<File?> pendingPhoto = Rx(null);

//   // Username availability check
//   final RxBool isUsernameAvailable = true.obs;
//   final RxBool isCheckingUsername = false.obs;

//   // ── Permissions (set on the last onboarding screen) ───────────────────────
//   final RxBool locationGranted = false.obs;
//   final RxBool notificationsGranted = false.obs;

//   // ── Getters ───────────────────────────────────────────────────────────────

//   bool get hasProfile => profile.value != null;
//   bool get isHost => profile.value?.role != 'attendee';
//   bool get isAttendee => profile.value?.role != 'host';
//   bool get isVerified => profile.value?.isVerified ?? false;
//   bool get isAadhaarVerified => profile.value?.isAadhaarVerified ?? false;
//   String get displayName => profile.value?.name ?? '';
//   String get displayHandle => '@${profile.value?.username ?? ''}';

//   bool get hasUnsavedChanges {
//     final p = profile.value;
//     if (p == null) return false;
//     return editName.value != p.name ||
//         editUsername.value != p.username ||
//         editBio.value != (p.bio ?? '') ||
//         editRole.value != p.role ||
//         editInstagram.value != (p.instagram ?? '') ||
//         editLinkedin.value != (p.linkedin ?? '') ||
//         !_listEquals(editInterests, p.interests) ||
//         pendingPhoto.value != null;
//   }

//   // ── Lifecycle ─────────────────────────────────────────────────────────────

//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfile();
//   }

//   // ── Fetch ─────────────────────────────────────────────────────────────────

//   Future<void> fetchProfile() async {
//     try {
//       isLoading.value = true;
//       errorMessage.value = '';

//       // final localProfile = await ProfileStorageService.getProfile();
//       final localProfile = await ProfileStorageService.getProfile();
//       if (localProfile != null) {
//         profile.value = localProfile;
//         return;
//       }
//       await Future.delayed(const Duration(milliseconds: 800));

//       // TODO: swap stub with real fetch, e.g.:
//       // final doc = await FirebaseFirestore.instance
//       //     .collection('users').doc(currentUserId).get();
//       // profile.value = ProfileModel.fromMap(doc.data()!);

//       profile.value = const ProfileModel(
//         uid: 'stub_uid_001',
//         name: 'Arjun Sharma',
//         username: 'arjun_blr',
//         bio: 'Building things by day, discovering Bangalore by night 🏙️',
//         role: 'both',
//         interests: ['Tech', 'Music', 'Startups', 'Nightlife'],
//         instagram: '@arjun.blr',
//         isVerified: true,
//         eventsHosted: 4,
//         eventsAttended: 17,
//         rating: 4.8,
//       );
//     } catch (e) {
//       errorMessage.value = 'Failed to load profile. Tap to retry.';
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ── Edit helpers ──────────────────────────────────────────────────────────

//   void initEditForm() {
//     final p = profile.value;
//     if (p == null) return;
//     editName.value = p.name;
//     editUsername.value = p.username;
//     editBio.value = p.bio ?? '';
//     editRole.value = p.role;
//     editInstagram.value = p.instagram ?? '';
//     editLinkedin.value = p.linkedin ?? '';
//     editInterests.value = List.from(p.interests);
//     pendingPhoto.value = null;
//     isUsernameAvailable.value = true;
//   }

//   void toggleInterest(String interest) {
//     editInterests.contains(interest)
//         ? editInterests.remove(interest)
//         : editInterests.add(interest);
//   }

//   void setRole(String role) => editRole.value = role;

//   // ── Username debounce ─────────────────────────────────────────────────────

//   Worker? _usernameWorker;

//   void listenUsernameChanges() {
//     _usernameWorker?.dispose();
//     _usernameWorker = debounce(
//       editUsername,
//       (String val) => _checkUsernameAvailability(val),
//       time: const Duration(milliseconds: 500),
//     );
//   }

//   Future<void> _checkUsernameAvailability(String username) async {
//     if (username.isEmpty || username == profile.value?.username) {
//       isUsernameAvailable.value = true;
//       return;
//     }
//     try {
//       isCheckingUsername.value = true;
//       await Future.delayed(const Duration(milliseconds: 400));
//       // TODO: final taken = await UserRepository.isUsernameTaken(username);
//       isUsernameAvailable.value = true; // stub
//     } finally {
//       isCheckingUsername.value = false;
//     }
//   }

//   // ── Photo picker ──────────────────────────────────────────────────────────

//   Future<void> pickPhoto({ImageSource source = ImageSource.gallery}) async {
//     try {
//       final picker = ImagePicker();
//       final picked = await picker.pickImage(
//         source: source,
//         imageQuality: 80,
//         maxWidth: 800,
//       );
//       if (picked != null) pendingPhoto.value = File(picked.path);
//     } catch (e) {
//       _showSnack('Could not pick photo', isError: true);
//     }
//   }

//   void showPhotoOptions() {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
//         decoration: const BoxDecoration(
//           color: Color(0xFF13131C),
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _bottomSheetOption(
//               icon: Icons.photo_library_rounded,
//               label: 'Choose from Gallery',
//               onTap: () {
//                 Get.back();
//                 pickPhoto(source: ImageSource.gallery);
//               },
//             ),
//             const SizedBox(height: 12),
//             _bottomSheetOption(
//               icon: Icons.camera_alt_rounded,
//               label: 'Take a Photo',
//               onTap: () {
//                 Get.back();
//                 pickPhoto(source: ImageSource.camera);
//               },
//             ),
//             if (profile.value?.photoUrl != null) ...[
//               const SizedBox(height: 12),
//               _bottomSheetOption(
//                 icon: Icons.delete_outline_rounded,
//                 label: 'Remove Photo',
//                 color: const Color(0xFFEC4899),
//                 onTap: () {
//                   Get.back();
//                   pendingPhoto.value = null;
//                 },
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Save ──────────────────────────────────────────────────────────────────

//   Future<void> saveProfile() async {
//     if (!_validateForm()) return;

//     try {
//       isSaving.value = true;
//       errorMessage.value = '';

//       String? uploadedPhotoUrl = profile.value?.photoUrl;

//       if (pendingPhoto.value != null) {
//         isUploadingPhoto.value = true;
//         uploadedPhotoUrl = await _uploadPhoto(pendingPhoto.value!);
//         isUploadingPhoto.value = false;
//       }

//       final updated =
//           (profile.value ?? const ProfileModel(uid: '', name: '', username: ''))
//               .copyWith(
//                 name: editName.value.trim(),
//                 username: editUsername.value.trim(),
//                 bio: editBio.value.trim(),
//                 role: editRole.value,
//                 interests: List.from(editInterests),
//                 instagram: editInstagram.value.trim().isEmpty
//                     ? null
//                     : editInstagram.value.trim(),
//                 linkedin: editLinkedin.value.trim().isEmpty
//                     ? null
//                     : editLinkedin.value.trim(),
//                 photoUrl: uploadedPhotoUrl,
//               );

//       // TODO: await FirebaseFirestore.instance
//       //     .collection('users').doc(updated.uid).update(updated.toMap());

//       await Future.delayed(const Duration(milliseconds: 600));

//       profile.value = updated;
//       await ProfileStorageService.saveProfile(updated);
//       pendingPhoto.value = null;

//       _showSnack('Profile updated ✓');
//       // 🔍 Debug: Print all profile data
//       print("===== PROFILE DATA START =====");
//       print("UID: ${updated.uid}");
//       print("Name: ${updated.name}");
//       print("Username: ${updated.username}");
//       print("Bio: ${updated.bio}");
//       print("Role: ${updated.role}");
//       print("Interests: ${updated.interests}");
//       print("Instagram: ${updated.instagram}");
//       print("LinkedIn: ${updated.linkedin}");
//       print("Photo URL: ${updated.photoUrl}");
//       print("===== PROFILE DATA END =====");
//       Get.back();
//     } catch (e) {
//       errorMessage.value = 'Could not save profile. Please try again.';
//       _showSnack('Save failed', isError: true);
//     } finally {
//       isSaving.value = false;
//       isUploadingPhoto.value = false;
//     }
//   }
//   Future<void> clearLocalProfile() async {
//   await ProfileStorageService.deleteProfile();
//   profile.value = null;
//   _showSnack('Profile deleted locally');
// }

//   // ── Validation ────────────────────────────────────────────────────────────

//   bool _validateForm() {
//     if (editName.value.trim().isEmpty) {
//       _showSnack('Name cannot be empty', isError: true);
//       return false;
//     }
//     if (editUsername.value.trim().length < 3) {
//       _showSnack('Username must be at least 3 characters', isError: true);
//       return false;
//     }
//     if (!isUsernameAvailable.value) {
//       _showSnack('Username is already taken', isError: true);
//       return false;
//     }
//     if (editInterests.length < 3) {
//       _showSnack('Pick at least 3 interests', isError: true);
//       return false;
//     }
//     return true;
//   }

//   // ── Photo upload stub ─────────────────────────────────────────────────────

//   Future<String> _uploadPhoto(File file) async {
//     // TODO: replace with Firebase Storage / Cloudinary / S3
//     await Future.delayed(const Duration(seconds: 1));
//     return 'https://example.com/photos/${profile.value?.uid}.jpg';
//   }

//   // ── Aadhaar verification ──────────────────────────────────────────────────

//   Future<void> startAadhaarVerification() async {
//     // TODO: integrate your KYC/Aadhaar SDK here
//     _showSnack('Aadhaar verification coming soon 🛡️');
//   }

//   // ── Permissions ───────────────────────────────────────────────────────────

//   /// Called from LocationNotifScreen when the user taps "Enter NammaNow".
//   /// Stores the granted flags and is the hook for triggering real OS dialogs.
//   void onPermissionsGranted({
//     required bool location,
//     required bool notifications,
//   }) {
//     locationGranted.value = location;
//     notificationsGranted.value = notifications;

//     // TODO: trigger actual OS permission requests here, e.g.:
//     // if (location)      await Geolocator.requestPermission();
//     // if (notifications) await FirebaseMessaging.instance.requestPermission();
//   }

//   // ── Discard guard ─────────────────────────────────────────────────────────

//   Future<bool> onWillPop() async {
//     if (!hasUnsavedChanges) return true;
//     final confirmed = await Get.dialog<bool>(
//       AlertDialog(
//         backgroundColor: const Color(0xFF13131C),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text(
//           'Discard changes?',
//           style: TextStyle(
//             color: Color(0xFFF1F1F5),
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         content: const Text(
//           'You have unsaved changes that will be lost.',
//           style: TextStyle(color: Color(0xFF9999AA)),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(result: false),
//             child: const Text(
//               'Keep editing',
//               style: TextStyle(color: Color(0xFFF97316)),
//             ),
//           ),
//           TextButton(
//             onPressed: () => Get.back(result: true),
//             child: const Text(
//               'Discard',
//               style: TextStyle(color: Color(0xFF9999AA)),
//             ),
//           ),
//         ],
//       ),
//     );
//     return confirmed ?? false;
//   }

//   // ── Private helpers ───────────────────────────────────────────────────────

//   void _showSnack(String message, {bool isError = false}) {
//     Get.snackbar(
//       isError ? 'Error' : 'Done',
//       message,
//       backgroundColor: isError
//           ? const Color(0xFFEC4899).withOpacity(0.15)
//           : const Color(0xFF4ADE80).withOpacity(0.15),
//       colorText: isError ? const Color(0xFFEC4899) : const Color(0xFF4ADE80),
//       borderColor: isError
//           ? const Color(0xFFEC4899).withOpacity(0.3)
//           : const Color(0xFF4ADE80).withOpacity(0.3),
//       borderWidth: 1,
//       borderRadius: 12,
//       snackPosition: SnackPosition.BOTTOM,
//       margin: const EdgeInsets.all(16),
//       duration: const Duration(seconds: 2),
//       icon: Icon(
//         isError
//             ? Icons.error_outline_rounded
//             : Icons.check_circle_outline_rounded,
//         color: isError ? const Color(0xFFEC4899) : const Color(0xFF4ADE80),
//       ),
//     );
//   }

//   Widget _bottomSheetOption({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//     Color color = const Color(0xFFF1F1F5),
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//         decoration: BoxDecoration(
//           color: const Color(0xFF1A1A26),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: const Color(0xFF2A2A38)),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: color, size: 20),
//             const SizedBox(width: 14),
//             Text(
//               label,
//               style: TextStyle(
//                 color: color,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   bool _listEquals(List a, List b) {
//     if (a.length != b.length) return false;
//     for (int i = 0; i < a.length; i++) {
//       if (a[i] != b[i]) return false;
//     }
//     return true;
//   }

//   @override
//   void onClose() {
//     _usernameWorker?.dispose();
//     super.onClose();
//   }
// }


class ProfileController {}