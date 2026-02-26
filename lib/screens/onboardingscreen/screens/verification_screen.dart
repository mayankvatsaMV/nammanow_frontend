// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/screens/mapscreen/mapscreen.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';


// class VerificationScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   final VoidCallback onBack;
//   const VerificationScreen({super.key, required this.onNext, required this.onBack});

//   @override
//   State<VerificationScreen> createState() => _VerificationScreenState();
// }

// class _VerificationScreenState extends State<VerificationScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _shieldCtrl;
//   late Animation<double> _shieldAnim;

//   @override
//   void initState() {
//     super.initState();
//     _shieldCtrl = AnimationController(
//         vsync: this, duration: const Duration(seconds: 3))
//       ..repeat(reverse: true);
//     _shieldAnim = CurvedAnimation(parent: _shieldCtrl, curve: Curves.easeInOut);
//   }

//   @override
//   void dispose() {
//     _shieldCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final topPad = MediaQuery.of(context).padding.top;
//     final btmPad = MediaQuery.of(context).padding.bottom;

//     return SingleChildScrollView(
//       physics: const BouncingScrollPhysics(),
//       child: Padding(
//         padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildTopRow(),
//             const SizedBox(height: 36),
//             _buildAnimatedShield(),
//             const SizedBox(height: 28),
//             _buildHeading(),
//             const SizedBox(height: 32),
//             _buildBenefit(
//               icon: Icons.lock_open_rounded,
//               color: AppColors.orange,
//               title: "Host Private Events",
//               desc: "Access to invite-only parties & house events",
//             ),
//             const SizedBox(height: 12),
//             _buildBenefit(
//               icon: Icons.verified_rounded,
//               color: AppColors.blue,
//               title: "Verified Badge",
//               desc: "Stand out with a trust badge on your profile",
//             ),
//             const SizedBox(height: 12),
//             _buildBenefit(
//               icon: Icons.people_alt_rounded,
//               color: AppColors.green,
//               title: "More RSVPs",
//               desc: "Attendees trust verified hosts more",
//             ),
//             const SizedBox(height: 28),
//             _buildPrivacyNote(),
//             const SizedBox(height: 24),
//             _buildVerifyCta(),
//             const SizedBox(height: 12),
//             buildGhostButton(label: "Skip for now", onTap: widget.onNext),
//           ],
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
//         buildProgressDots(total: 6, current: 4),
//         const Spacer(),
//         GestureDetector(
//           onTap: widget.onNext,
//           child: const Text("Skip",
//               style: TextStyle(color: AppColors.textMuted, fontSize: 13,
//                   fontWeight: FontWeight.w600)),
//         ),
//       ],
//     );
//   }

//   Widget _buildAnimatedShield() {
//     return Center(
//       child: AnimatedBuilder(
//         animation: _shieldAnim,
//         builder: (_, __) => Container(
//           width: 100, height: 100,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.green.withOpacity(0.12 + 0.10 * _shieldAnim.value),
//                 blurRadius: 30, spreadRadius: 5,
//               ),
//             ],
//           ),
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.green.withOpacity(0.18),
//                   AppColors.blue.withOpacity(0.12),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.green.withOpacity(0.35), width: 2),
//             ),
//             child: const Center(child: Text("🛡️", style: TextStyle(fontSize: 44))),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeading() {
//     return const Column(
//       children: [
//         Center(
//           child: Text("Get Verified",
//               style: TextStyle(color: AppColors.textPrimary, fontSize: 28,
//                   fontWeight: FontWeight.w900, letterSpacing: -0.5)),
//         ),
//         SizedBox(height: 8),
//         Center(
//           child: Text(
//             "Want to host private events?\nGet verified for better reach & trust.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildBenefit({
//     required IconData icon,
//     required Color color,
//     required String title,
//     required String desc,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.bgCardLight,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.glassBorder),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 40, height: 40,
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.12),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: color, size: 20),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(color: AppColors.textPrimary,
//                         fontSize: 13, fontWeight: FontWeight.w700)),
//                 const SizedBox(height: 2),
//                 Text(desc,
//                     style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPrivacyNote() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.bgCardLight,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.glassBorder),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 34, height: 34,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.green.withOpacity(0.1),
//               border: Border.all(color: AppColors.green.withOpacity(0.3)),
//             ),
//             child: const Icon(Icons.security_rounded, color: AppColors.green, size: 16),
//           ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Text(
//               "🔒 Your Aadhaar data is encrypted end-to-end "
//               "and never publicly visible on your profile.",
//               style: TextStyle(color: AppColors.textSecondary, fontSize: 11, height: 1.5),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVerifyCta() {
//     return GestureDetector(
//       onTap: () {
//         HapticFeedback.mediumImpact();
//         widget.onNext();
//       },
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 15),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF4ADE80), Color(0xFF059669)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(26),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.green.withOpacity(0.4),
//               blurRadius: 20, offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: const Center(
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text("🛡️", style: TextStyle(fontSize: 16)),
//               SizedBox(width: 8),
//               Text("Verify with Aadhaar",
//                   style: TextStyle(color: Colors.white, fontSize: 15,
//                       fontWeight: FontWeight.w800)),
//             ],
//           ),
//         ),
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

class VerificationScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VerificationScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen>
    with SingleTickerProviderStateMixin {
  final _ctrl = Get.find<ProfileController>();

  late AnimationController _shieldCtrl;
  late Animation<double> _shieldAnim;

  @override
  void initState() {
    super.initState();
    _shieldCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 3))
      ..repeat(reverse: true);
    _shieldAnim =
        CurvedAnimation(parent: _shieldCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _shieldCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopRow(),
            const SizedBox(height: 36),
            _buildAnimatedShield(),
            const SizedBox(height: 28),
            _buildHeading(),
            const SizedBox(height: 32),
            _buildBenefit(
              icon: Icons.lock_open_rounded,
              color: AppColors.orange,
              title: "Host Private Events",
              desc: "Access to invite-only parties & house events",
            ),
            const SizedBox(height: 12),
            _buildBenefit(
              icon: Icons.verified_rounded,
              color: AppColors.blue,
              title: "Verified Badge",
              desc: "Stand out with a trust badge on your profile",
            ),
            const SizedBox(height: 12),
            _buildBenefit(
              icon: Icons.people_alt_rounded,
              color: AppColors.green,
              title: "More RSVPs",
              desc: "Attendees trust verified hosts more",
            ),
            const SizedBox(height: 28),
            _buildPrivacyNote(),
            const SizedBox(height: 24),
            _buildVerifyCta(),
            const SizedBox(height: 12),
            buildGhostButton(label: "Skip for now", onTap: widget.onNext),
          ],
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
        buildProgressDots(total: 6, current: 4),
        const Spacer(),
        GestureDetector(
          onTap: widget.onNext,
          child: const Text("Skip",
              style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildAnimatedShield() {
    return Center(
      child: AnimatedBuilder(
        animation: _shieldAnim,
        builder: (_, __) => Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.green
                    .withOpacity(0.12 + 0.10 * _shieldAnim.value),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.green.withOpacity(0.18),
                  AppColors.blue.withOpacity(0.12),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              border: Border.all(
                  color: AppColors.green.withOpacity(0.35), width: 2),
            ),
            child: const Center(
                child: Text("🛡️", style: TextStyle(fontSize: 44))),
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Column(
      children: [
        Center(
          child: Text("Get Verified",
              style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5)),
        ),
        SizedBox(height: 8),
        Center(
          child: Text(
            "Want to host private events?\nGet verified for better reach & trust.",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textSecondary, fontSize: 14, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildBenefit({
    required IconData icon,
    required Color color,
    required String title,
    required String desc,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(desc,
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.green.withOpacity(0.1),
              border:
                  Border.all(color: AppColors.green.withOpacity(0.3)),
            ),
            child: const Icon(Icons.security_rounded,
                color: AppColors.green, size: 16),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "🔒 Your Aadhaar data is encrypted end-to-end "
              "and never publicly visible on your profile.",
              style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  /// CTA button — reacts to the controller's loading state.
  Widget _buildVerifyCta() {
    return Obx(() {
      final isLoading = _ctrl.isSaving.value;

      return GestureDetector(
        onTap: isLoading
            ? null
            : () {
                HapticFeedback.mediumImpact();
                _ctrl.startAadhaarVerification().then((_) {
                  // Navigate forward only after the flow completes/skips
                  if (_ctrl.isAadhaarVerified) widget.onNext();
                });
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            gradient: isLoading
                ? null
                : const LinearGradient(
                    colors: [Color(0xFF4ADE80), Color(0xFF059669)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            color: isLoading ? AppColors.bgCardLight : null,
            borderRadius: BorderRadius.circular(26),
            boxShadow: isLoading
                ? []
                : [
                    BoxShadow(
                      color: AppColors.green.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                        color: AppColors.green, strokeWidth: 2.5),
                  )
                : const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("🛡️", style: TextStyle(fontSize: 16)),
                      SizedBox(width: 8),
                      Text("Verify with Aadhaar",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800)),
                    ],
                  ),
          ),
        ),
      );
    });
  }
}