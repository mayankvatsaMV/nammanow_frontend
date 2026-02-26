// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/screens/mapscreen/mapscreen.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';

// class IdentityScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   final VoidCallback onBack;
//   const IdentityScreen({super.key, required this.onNext, required this.onBack});

//   @override
//   State<IdentityScreen> createState() => _IdentityScreenState();
// }

// class _IdentityScreenState extends State<IdentityScreen> {
//   final _nameCtrl     = TextEditingController();
//   final _usernameCtrl = TextEditingController();
//   bool _hasPhoto = false;

//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _usernameCtrl.dispose();
//     super.dispose();
//   }

//   void _onNameChanged(String v) {
//     final suggested = v.trim().toLowerCase().replaceAll(' ', '_');
//     if (suggested.isNotEmpty) {
//       _usernameCtrl.text = "${suggested}_${(100 + v.length * 3) % 999}";
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final topPad = MediaQuery.of(context).padding.top;
//     final btmPad = MediaQuery.of(context).padding.bottom;

//     return GestureDetector(
//       onTap: FocusScope.of(context).unfocus,
//       child: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),
//         child: Padding(
//           padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildTopRow(),
//               const SizedBox(height: 32),
//               _buildTitle(),
//               const SizedBox(height: 36),
//               _buildAvatarPicker(),
//               const SizedBox(height: 32),
//               _buildNameField(),
//               const SizedBox(height: 20),
//               _buildUsernameField(),
//               const SizedBox(height: 40),
//               buildPrimaryButton(
//                 label: "Continue",
//                 onTap: widget.onNext,
//                 trailing: const Icon(Icons.arrow_forward_rounded,
//                     color: Colors.white, size: 18),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── Section builders ──────────────────────────────────────────────────────

//   Widget _buildTopRow() {
//     return Row(
//       children: [
//         buildBackBtn(onBack: widget.onBack),
//         const Spacer(),
//         buildProgressDots(total: 6, current: 1),
//         const Spacer(),
//         const SizedBox(width: 40),
//       ],
//     );
//   }

//   Widget _buildTitle() {
//     return const Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Who are you?",
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 30,
//             fontWeight: FontWeight.w900,
//             letterSpacing: -0.8,
//           ),
//         ),
//         SizedBox(height: 6),
//         Text(
//           "Let the city know you're here.",
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
//         ),
//       ],
//     );
//   }

//   Widget _buildAvatarPicker() {
//     return Center(
//       child: GestureDetector(
//         onTap: () {
//           HapticFeedback.selectionClick();
//           setState(() => _hasPhoto = !_hasPhoto);
//         },
//         child: Stack(
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               width: 110,
//               height: 110,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: _hasPhoto ? AppColors.primaryGradient : null,
//                 color: _hasPhoto ? null : AppColors.bgCardLight,
//                 border: Border.all(
//                   color: _hasPhoto ? AppColors.orange : AppColors.glassBorder,
//                   width: 2,
//                 ),
//                 boxShadow: _hasPhoto
//                     ? [BoxShadow(color: AppColors.orange.withOpacity(0.4),
//                         blurRadius: 24, spreadRadius: 2)]
//                     : [],
//               ),
//               child: _hasPhoto
//                   ? const Center(child: Text("👤", style: TextStyle(fontSize: 42)))
//                   : const Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.add_a_photo_rounded,
//                               color: AppColors.textMuted, size: 28),
//                           SizedBox(height: 6),
//                           Text("Add Photo",
//                               style: TextStyle(color: AppColors.textMuted,
//                                   fontSize: 10, fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                     ),
//             ),
//             if (_hasPhoto)
//               Positioned(
//                 bottom: 2, right: 2,
//                 child: Container(
//                   width: 30, height: 30,
//                   decoration: BoxDecoration(
//                     gradient: AppColors.primaryGradient,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.bg, width: 2),
//                   ),
//                   child: const Icon(Icons.edit_rounded, color: Colors.white, size: 14),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNameField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         buildFieldLabel("Full Name"),
//         const SizedBox(height: 8),
//         buildTextField(
//           controller: _nameCtrl,
//           hint: "e.g. Arjun Sharma",
//           icon: Icons.person_rounded,
//           onChanged: _onNameChanged,
//         ),
//         const SizedBox(height: 6),
//         const Text(
//           "Your name will be visible in events you join.",
//           style: TextStyle(color: AppColors.textMuted, fontSize: 11),
//         ),
//       ],
//     );
//   }

//   Widget _buildUsernameField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         buildFieldLabel("Username"),
//         const SizedBox(height: 8),
//         buildTextField(
//           controller: _usernameCtrl,
//           hint: "e.g. arjun_blr",
//           icon: Icons.alternate_email_rounded,
//           prefix: "@",
//         ),
//         const SizedBox(height: 6),
//         Row(
//           children: [
//             Container(
//               width: 6, height: 6,
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle, color: AppColors.green),
//             ),
//             const SizedBox(width: 6),
//             const Text(
//               "Username is available",
//               style: TextStyle(color: AppColors.green, fontSize: 11,
//                   fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/profilescreen/profilecontroller.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';

class IdentityScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const IdentityScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<IdentityScreen> createState() => _IdentityScreenState();
}

class _IdentityScreenState extends State<IdentityScreen> {
  final _ctrl = Get.find<ProfileController>();

  // Local TextEditingControllers stay — they drive the UI.
  // We sync their values into the controller's Rx fields.
  late final TextEditingController _nameCtrl;
  late final TextEditingController _usernameCtrl;

  @override
  void initState() {
    super.initState();

    // Seed from controller (handles back-navigation restoring state)
    _nameCtrl     = TextEditingController(text: _ctrl.editName.value);
    _usernameCtrl = TextEditingController(text: _ctrl.editUsername.value);

    // Start username debounce worker
    _ctrl.listenUsernameChanges();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    super.dispose();
  }

  void _onNameChanged(String v) {
    _ctrl.editName.value = v;

    // Auto-suggest username only when user hasn't manually touched it
    if (_ctrl.editUsername.value.isEmpty ||
        _ctrl.editUsername.value.startsWith(
            v.trim().toLowerCase().replaceAll(' ', '_').split('_').first)) {
      final suggested = v.trim().toLowerCase().replaceAll(' ', '_');
      if (suggested.isNotEmpty) {
        final auto = '${suggested}_${(100 + v.length * 3) % 999}';
        _usernameCtrl.text    = auto;
        _ctrl.editUsername.value = auto;
      }
    }
  }

  void _onUsernameChanged(String v) {
    _ctrl.editUsername.value = v; // triggers the debounce worker
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopRow(),
              const SizedBox(height: 32),
              _buildTitle(),
              const SizedBox(height: 36),
              _buildAvatarPicker(),
              const SizedBox(height: 32),
              _buildNameField(),
              const SizedBox(height: 20),
              _buildUsernameField(),
              const SizedBox(height: 40),
              buildPrimaryButton(
                label: "Continue",
                onTap: widget.onNext,
                trailing: const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Section builders ──────────────────────────────────────────────────────

  Widget _buildTopRow() {
    return Row(
      children: [
        buildBackBtn(onBack: widget.onBack),
        const Spacer(),
        buildProgressDots(total: 6, current: 1),
        const Spacer(),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Who are you?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 30,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.8,
          ),
        ),
        SizedBox(height: 6),
        Text(
          "Let the city know you're here.",
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildAvatarPicker() {
    return Center(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          _ctrl.showPhotoOptions(); // controller owns the bottom sheet + picker
        },
        child: Obx(() {
          final hasPhoto = _ctrl.pendingPhoto.value != null ||
              (_ctrl.profile.value?.photoUrl != null);

          return Stack(
            children: [
              // ── Avatar circle ──────────────────────────────────────────
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: hasPhoto ? AppColors.primaryGradient : null,
                  color: hasPhoto ? null : AppColors.bgCardLight,
                  border: Border.all(
                    color: hasPhoto ? AppColors.orange : AppColors.glassBorder,
                    width: 2,
                  ),
                  boxShadow: hasPhoto
                      ? [BoxShadow(color: AppColors.orange.withOpacity(0.4),
                          blurRadius: 24, spreadRadius: 2)]
                      : [],
                ),
                child: _buildAvatarContent(hasPhoto),
              ),

              // ── Edit badge (shown when photo exists) ───────────────────
              if (hasPhoto)
                Positioned(
                  bottom: 2, right: 2,
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.bg, width: 2),
                    ),
                    child: const Icon(Icons.edit_rounded,
                        color: Colors.white, size: 14),
                  ),
                ),

              // ── Upload progress overlay ────────────────────────────────
              Obx(() {
                if (!_ctrl.isUploadingPhoto.value) return const SizedBox.shrink();
                return Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.55),
                    ),
                    child: const Center(
                      child: SizedBox(
                        width: 24, height: 24,
                        child: CircularProgressIndicator(
                          color: AppColors.orange, strokeWidth: 2.5),
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildAvatarContent(bool hasPhoto) {
    // Pending local file takes priority
    if (_ctrl.pendingPhoto.value != null) {
      return ClipOval(
        child: Image.file(_ctrl.pendingPhoto.value!,
            width: 110, height: 110, fit: BoxFit.cover),
      );
    }

    // Remote URL (existing profile photo)
    final remoteUrl = _ctrl.profile.value?.photoUrl;
    if (remoteUrl != null) {
      return ClipOval(
        child: Image.network(remoteUrl,
            width: 110, height: 110, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _placeholderAvatar()),
      );
    }

    return _placeholderAvatar();
  }

  Widget _placeholderAvatar() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add_a_photo_rounded, color: AppColors.textMuted, size: 28),
          SizedBox(height: 6),
          Text("Add Photo",
              style: TextStyle(color: AppColors.textMuted, fontSize: 10,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel("Full Name"),
        const SizedBox(height: 8),
        buildTextField(
          controller: _nameCtrl,
          hint: "e.g. Arjun Sharma",
          icon: Icons.person_rounded,
          onChanged: _onNameChanged,
        ),
        const SizedBox(height: 6),
        const Text(
          "Your name will be visible in events you join.",
          style: TextStyle(color: AppColors.textMuted, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildUsernameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel("Username"),
        const SizedBox(height: 8),
        buildTextField(
          controller: _usernameCtrl,
          hint: "e.g. arjun_blr",
          icon: Icons.alternate_email_rounded,
          prefix: "@",
          onChanged: _onUsernameChanged,
        ),
        const SizedBox(height: 6),
        _buildUsernameStatus(),
      ],
    );
  }

  /// Reactive username availability indicator
  Widget _buildUsernameStatus() {
    return Obx(() {
      // Checking spinner
      if (_ctrl.isCheckingUsername.value) {
        return const Row(
          children: [
            SizedBox(
              width: 10, height: 10,
              child: CircularProgressIndicator(
                  color: AppColors.textMuted, strokeWidth: 1.5),
            ),
            SizedBox(width: 8),
            Text("Checking...",
                style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
          ],
        );
      }

      final available = _ctrl.isUsernameAvailable.value;
      return Row(
        children: [
          Container(
            width: 6, height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: available ? AppColors.green : AppColors.pink,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            available ? "Username is available" : "Username is taken",
            style: TextStyle(
              color: available ? AppColors.green : AppColors.pink,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    });
  }
}