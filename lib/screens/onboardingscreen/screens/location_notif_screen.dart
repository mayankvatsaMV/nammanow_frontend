// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/screens/mapscreen/mapscreen.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';

// class LocationNotifScreen extends StatefulWidget {
//   final VoidCallback onBack;
//   const LocationNotifScreen({super.key, required this.onBack});

//   @override
//   State<LocationNotifScreen> createState() => _LocationNotifScreenState();
// }

// class _LocationNotifScreenState extends State<LocationNotifScreen>
//     with SingleTickerProviderStateMixin {
//   bool _locationGranted = false;
//   bool _notifGranted    = false;

//   late AnimationController _pingCtrl;
//   late Animation<double> _pingAnim;

//   @override
//   void initState() {
//     super.initState();
//     _pingCtrl = AnimationController(
//         vsync: this, duration: const Duration(seconds: 2))
//       ..repeat();
//     _pingAnim = CurvedAnimation(parent: _pingCtrl, curve: Curves.easeOut);
//   }

//   @override
//   void dispose() {
//     _pingCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final topPad = MediaQuery.of(context).padding.top;
//     final btmPad = MediaQuery.of(context).padding.bottom;

//     return Padding(
//       padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildTopRow(),
//           const Spacer(),
//           _buildAnimatedPing(),
//           const SizedBox(height: 24),
//           _buildHeading(),
//           const SizedBox(height: 32),
//           _buildPermissionCard(
//             emoji: "📍",
//             title: "Location Access",
//             desc: "Shows events, distances & nearby hosts",
//             isGranted: _locationGranted,
//             onAllow: () { HapticFeedback.mediumImpact(); setState(() => _locationGranted = true); },
//             onDeny:  () { HapticFeedback.selectionClick(); setState(() => _locationGranted = false); },
//           ),
//           const SizedBox(height: 10),
//           _buildPermissionCard(
//             emoji: "🔔",
//             title: "Notifications",
//             desc: "Get alerts for live events & invite requests",
//             isGranted: _notifGranted,
//             onAllow: () { HapticFeedback.mediumImpact(); setState(() => _notifGranted = true); },
//             onDeny:  () { HapticFeedback.selectionClick(); setState(() => _notifGranted = false); },
//           ),
//           const Spacer(),
//           _buildEnterAppButton(),
//           const SizedBox(height: 12),
//           _buildSettingsNote(),
//         ],
//       ),
//     );
//   }

//   // ── Section builders ──────────────────────────────────────────────────────

//   Widget _buildTopRow() {
//     return Row(
//       children: [
//         buildBackBtn(onBack: widget.onBack),
//         const Spacer(),
//         buildProgressDots(total: 6, current: 5),
//         const Spacer(),
//         const SizedBox(width: 40),
//       ],
//     );
//   }

//   Widget _buildAnimatedPing() {
//     return Center(
//       child: SizedBox(
//         width: 130, height: 130,
//         child: AnimatedBuilder(
//           animation: _pingAnim,
//           builder: (_, __) => Stack(
//             alignment: Alignment.center,
//             children: [
//               Opacity(
//                 opacity: (1 - _pingAnim.value).clamp(0.0, 1.0),
//                 child: Container(
//                   width: 80 + _pingAnim.value * 50,
//                   height: 80 + _pingAnim.value * 50,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                         color: AppColors.orange.withOpacity(0.4), width: 1.5),
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 90, height: 90,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppColors.orange.withOpacity(0.1),
//                   border: Border.all(
//                       color: AppColors.orange.withOpacity(0.3), width: 2),
//                 ),
//                 child: const Center(
//                     child: Text("📍", style: TextStyle(fontSize: 38))),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeading() {
//     return const Column(
//       children: [
//         Center(
//           child: Text("Enable Location",
//               style: TextStyle(color: AppColors.textPrimary, fontSize: 28,
//                   fontWeight: FontWeight.w900, letterSpacing: -0.5)),
//         ),
//         SizedBox(height: 8),
//         Center(
//           child: Text(
//             "We use your location to show events\nhappening near you right now.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildPermissionCard({
//     required String emoji,
//     required String title,
//     required String desc,
//     required bool isGranted,
//     required VoidCallback onAllow,
//     required VoidCallback onDeny,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 220),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: isGranted ? AppColors.green.withOpacity(0.07) : AppColors.bgCardLight,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: isGranted ? AppColors.green.withOpacity(0.35) : AppColors.glassBorder,
//           width: isGranted ? 1.5 : 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           Text(emoji, style: const TextStyle(fontSize: 26)),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(color: AppColors.textPrimary,
//                         fontSize: 13, fontWeight: FontWeight.w800)),
//                 const SizedBox(height: 2),
//                 Text(desc,
//                     style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
//               ],
//             ),
//           ),
//           const SizedBox(width: 10),
//           if (!isGranted)
//             GestureDetector(
//               onTap: onAllow,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//                 decoration: BoxDecoration(
//                   gradient: AppColors.primaryGradient,
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(color: AppColors.orange.withOpacity(0.35), blurRadius: 8)
//                   ],
//                 ),
//                 child: const Text("Allow",
//                     style: TextStyle(color: Colors.white, fontSize: 12,
//                         fontWeight: FontWeight.w700)),
//               ),
//             )
//           else
//             Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: AppColors.green.withOpacity(0.15),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(Icons.check_rounded, color: AppColors.green, size: 16),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEnterAppButton() {
//     final anyGranted = _locationGranted || _notifGranted;
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       decoration: BoxDecoration(
//         gradient: anyGranted ? AppColors.primaryGradient : null,
//         color: anyGranted ? null : AppColors.bgCardLight,
//         borderRadius: BorderRadius.circular(26),
//         boxShadow: anyGranted
//             ? [BoxShadow(color: AppColors.orange.withOpacity(0.45),
//                 blurRadius: 24, offset: const Offset(0, 8))]
//             : [],
//         border: Border.all(
//           color: anyGranted ? Colors.transparent : AppColors.glassBorder,
//         ),
//       ),
//       child: GestureDetector(
//         onTap: () => HapticFeedback.mediumImpact(),
//         child: Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           child: Center(
//             child: Text(
//               anyGranted ? "Enter NammaNow 🚀" : "Allow & Continue",
//               style: TextStyle(
//                 color: anyGranted ? Colors.white : AppColors.textMuted,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSettingsNote() {
//     return const Center(
//       child: Text(
//         "You can change these any time in Settings.",
//         style: TextStyle(color: AppColors.textMuted, fontSize: 10),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/profilescreen/profilecontroller.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';

class LocationNotifScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onEnter;
  const LocationNotifScreen({
    super.key,
    required this.onBack,
    required this.onEnter,
  });

  @override
  State<LocationNotifScreen> createState() => _LocationNotifScreenState();
}

class _LocationNotifScreenState extends State<LocationNotifScreen>
    with SingleTickerProviderStateMixin {
  final _ctrl = Get.find<ProfileController>();

  // Permission state lives here as RxBools —
  // no setState needed anywhere on this screen.
  final _locationGranted = false.obs;
  final _notifGranted    = false.obs;

  late AnimationController _pingCtrl;
  late Animation<double>   _pingAnim;

  @override
  void initState() {
    super.initState();
    _pingCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
    _pingAnim = CurvedAnimation(parent: _pingCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _pingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopRow(),
          const Spacer(),
          _buildAnimatedPing(),
          const SizedBox(height: 24),
          _buildHeading(),
          const SizedBox(height: 32),
          _buildLocationCard(),
          const SizedBox(height: 10),
          _buildNotifCard(),
          const Spacer(),
          _buildEnterAppButton(),
          const SizedBox(height: 12),
          _buildSettingsNote(),
        ],
      ),
    );
  }

  // ── Section builders ──────────────────────────────────────────────────────

  Widget _buildTopRow() {
    return Row(
      children: [
        buildBackBtn(onBack: widget.onBack),
        const Spacer(),
        buildProgressDots(total: 6, current: 5),
        const Spacer(),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _buildAnimatedPing() {
    return Center(
      child: SizedBox(
        width: 130, height: 130,
        child: AnimatedBuilder(
          animation: _pingAnim,
          builder: (_, __) => Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: (1 - _pingAnim.value).clamp(0.0, 1.0),
                child: Container(
                  width: 80 + _pingAnim.value * 50,
                  height: 80 + _pingAnim.value * 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: AppColors.orange.withOpacity(0.4), width: 1.5),
                  ),
                ),
              ),
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orange.withOpacity(0.1),
                  border: Border.all(
                      color: AppColors.orange.withOpacity(0.3), width: 2),
                ),
                child: const Center(
                    child: Text("📍", style: TextStyle(fontSize: 38))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Column(
      children: [
        Center(
          child: Text("Enable Location",
              style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5)),
        ),
        SizedBox(height: 8),
        Center(
          child: Text(
            "We use your location to show events\nhappening near you right now.",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textSecondary, fontSize: 14, height: 1.5),
          ),
        ),
      ],
    );
  }

  // Each card gets its own tight Obx — only that card rebuilds on toggle.

  Widget _buildLocationCard() {
    return Obx(() => _buildPermissionCard(
          emoji: "📍",
          title: "Location Access",
          desc: "Shows events, distances & nearby hosts",
          isGranted: _locationGranted.value,
          onAllow: () {
            HapticFeedback.mediumImpact();
            _locationGranted.value = true;
          },
        ));
  }

  Widget _buildNotifCard() {
    return Obx(() => _buildPermissionCard(
          emoji: "🔔",
          title: "Notifications",
          desc: "Get alerts for live events & invite requests",
          isGranted: _notifGranted.value,
          onAllow: () {
            HapticFeedback.mediumImpact();
            _notifGranted.value = true;
          },
        ));
  }

  Widget _buildPermissionCard({
    required String emoji,
    required String title,
    required String desc,
    required bool isGranted,
    required VoidCallback onAllow,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isGranted
            ? AppColors.green.withOpacity(0.07)
            : AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isGranted
              ? AppColors.green.withOpacity(0.35)
              : AppColors.glassBorder,
          width: isGranted ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(desc,
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (!isGranted)
            GestureDetector(
              onTap: onAllow,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.orange.withOpacity(0.35),
                        blurRadius: 8)
                  ],
                ),
                child: const Text("Allow",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700)),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.green.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  color: AppColors.green, size: 16),
            ),
        ],
      ),
    );
  }

  /// Reacts to both permission flags — only this button rebuilds.
  Widget _buildEnterAppButton() {
    return Obx(() {
      final anyGranted = _locationGranted.value || _notifGranted.value;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          gradient: anyGranted ? AppColors.primaryGradient : null,
          color: anyGranted ? null : AppColors.bgCardLight,
          borderRadius: BorderRadius.circular(26),
          boxShadow: anyGranted
              ? [
                  BoxShadow(
                      color: AppColors.orange.withOpacity(0.45),
                      blurRadius: 24,
                      offset: const Offset(0, 8))
                ]
              : [],
          border: Border.all(
            color: anyGranted ? Colors.transparent : AppColors.glassBorder,
          ),
        ),
        child: GestureDetector(
          onTap: () {
            HapticFeedback.mediumImpact();
            // Save granted permissions to the controller so the rest
            // of the app (location service, notif service) can read them.
            _ctrl.onPermissionsGranted(
              location: _locationGranted.value,
              notifications: _notifGranted.value,
            );
            widget.onEnter();
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                anyGranted ? "Enter NammaNow 🚀" : "Allow & Continue",
                style: TextStyle(
                  color: anyGranted ? Colors.white : AppColors.textMuted,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildSettingsNote() {
    return const Center(
      child: Text(
        "You can change these any time in Settings.",
        style: TextStyle(color: AppColors.textMuted, fontSize: 10),
      ),
    );
  }
}