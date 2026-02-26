// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/screens/mapscreen/mapscreen.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';


// class SocialRoleScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   final VoidCallback onBack;
//   const SocialRoleScreen({super.key, required this.onNext, required this.onBack});

//   @override
//   State<SocialRoleScreen> createState() => _SocialRoleScreenState();
// }

// class _SocialRoleScreenState extends State<SocialRoleScreen> {
//   String _role = "both";
//   final _igCtrl = TextEditingController();
//   final _liCtrl = TextEditingController();

//   @override
//   void dispose() {
//     _igCtrl.dispose();
//     _liCtrl.dispose();
//     super.dispose();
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
//               const SizedBox(height: 28),
//               _buildRoleCards(),
//               const SizedBox(height: 28),
//               _buildSocialLinksSection(),
//               const SizedBox(height: 16),
//               _buildTrustBadgeNote(),
//               const SizedBox(height: 32),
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
//         buildProgressDots(total: 6, current: 3),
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
//           "How do you\nroll?",
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 30,
//             fontWeight: FontWeight.w900,
//             letterSpacing: -0.8,
//             height: 1.15,
//           ),
//         ),
//         SizedBox(height: 8),
//         Text(
//           "Tell us your role in the city's social scene.",
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
//         ),
//       ],
//     );
//   }

//   Widget _buildRoleCards() {
//     return Column(
//       children: [
//         Row(
//           children: [
//             _RoleCard(
//               emoji: "👤",
//               label: "Attendee",
//               desc: "I explore & attend events",
//               isSelected: _role == "attendee",
//               onTap: () => setState(() => _role = "attendee"),
//             ),
//             const SizedBox(width: 10),
//             _RoleCard(
//               emoji: "🎉",
//               label: "Host",
//               desc: "I organise & create events",
//               isSelected: _role == "host",
//               onTap: () => setState(() => _role = "host"),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         _buildBothCard(),
//       ],
//     );
//   }

//   Widget _buildBothCard() {
//     final isSelected = _role == "both";
//     return GestureDetector(
//       onTap: () {
//         HapticFeedback.selectionClick();
//         setState(() => _role = "both");
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         width: double.infinity,
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.orange.withOpacity(0.12) : AppColors.bgCardLight,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: isSelected ? AppColors.orange.withOpacity(0.5) : AppColors.glassBorder,
//             width: isSelected ? 1.5 : 1,
//           ),
//         ),
//         child: Row(
//           children: [
//             const Text("⚡", style: TextStyle(fontSize: 22)),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       const Text("Both",
//                           style: TextStyle(color: AppColors.textPrimary,
//                               fontSize: 14, fontWeight: FontWeight.w800)),
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                         decoration: BoxDecoration(
//                           gradient: AppColors.primaryGradient,
//                           borderRadius: BorderRadius.circular(6),
//                         ),
//                         child: const Text("POPULAR",
//                             style: TextStyle(color: Colors.white, fontSize: 8,
//                                 fontWeight: FontWeight.w800)),
//                       ),
//                     ],
//                   ),
//                   const Text("I attend events and also host them",
//                       style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
//                 ],
//               ),
//             ),
//             if (isSelected)
//               const Icon(Icons.check_circle_rounded, color: AppColors.orange, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialLinksSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Text("Social Links",
//                 style: TextStyle(color: AppColors.textSecondary, fontSize: 12,
//                     fontWeight: FontWeight.w700, letterSpacing: 0.5)),
//             const SizedBox(width: 8),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
//               decoration: BoxDecoration(
//                 color: AppColors.bgCardLight,
//                 borderRadius: BorderRadius.circular(6),
//                 border: Border.all(color: AppColors.glassBorder),
//               ),
//               child: const Text("Optional",
//                   style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         const Text("Link your socials to earn a trust badge.",
//             style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
//         const SizedBox(height: 14),
//         _buildSocialField(
//           controller: _igCtrl,
//           hint: "@your_instagram",
//           icon: "📸",
//           label: "Instagram",
//         ),
//         const SizedBox(height: 10),
//         _buildSocialField(
//           controller: _liCtrl,
//           hint: "linkedin.com/in/yourprofile",
//           icon: "💼",
//           label: "LinkedIn",
//         ),
//       ],
//     );
//   }

//   Widget _buildSocialField({
//     required TextEditingController controller,
//     required String hint,
//     required String icon,
//     required String label,
//   }) {
//     return TextField(
//       controller: controller,
//       style: const TextStyle(color: AppColors.textPrimary, fontSize: 13,
//           fontWeight: FontWeight.w500),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
//         prefixIcon: Padding(
//           padding: const EdgeInsets.only(left: 14, right: 10),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(icon, style: const TextStyle(fontSize: 16)),
//               const SizedBox(width: 8),
//               Text(label,
//                   style: const TextStyle(color: AppColors.textMuted, fontSize: 12,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(width: 6),
//               Container(width: 1, height: 16, color: AppColors.glassBorder),
//             ],
//           ),
//         ),
//         prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
//         filled: true,
//         fillColor: AppColors.bgCardLight,
//         contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: AppColors.glassBorder),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: AppColors.glassBorder),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
//         ),
//       ),
//     );
//   }

//   Widget _buildTrustBadgeNote() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.blue.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.blue.withOpacity(0.2)),
//       ),
//       child: const Row(
//         children: [
//           Icon(Icons.verified_rounded, color: AppColors.blue, size: 18),
//           SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               "Verified via social · Builds trust with hosts & attendees",
//               style: TextStyle(color: AppColors.blue, fontSize: 11,
//                   fontWeight: FontWeight.w500),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── Role card widget ──────────────────────────────────────────────────────────

// class _RoleCard extends StatelessWidget {
//   final String emoji;
//   final String label;
//   final String desc;
//   final bool isSelected;
//   final VoidCallback onTap;
//   const _RoleCard({
//     required this.emoji,
//     required this.label,
//     required this.desc,
//     required this.isSelected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           HapticFeedback.selectionClick();
//           onTap();
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 200),
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: isSelected
//                 ? AppColors.orange.withOpacity(0.12)
//                 : AppColors.bgCardLight,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: isSelected
//                   ? AppColors.orange.withOpacity(0.5)
//                   : AppColors.glassBorder,
//               width: isSelected ? 1.5 : 1,
//             ),
//             boxShadow: isSelected
//                 ? [BoxShadow(color: AppColors.orange.withOpacity(0.2),
//                     blurRadius: 14, offset: const Offset(0, 4))]
//                 : [],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(emoji, style: const TextStyle(fontSize: 28)),
//               const SizedBox(height: 8),
//               Text(label,
//                   style: TextStyle(
//                     color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w800,
//                   )),
//               const SizedBox(height: 3),
//               Text(desc,
//                   style: const TextStyle(color: AppColors.textMuted,
//                       fontSize: 10, height: 1.4)),
//               if (isSelected) ...[
//                 const SizedBox(height: 8),
//                 const Align(
//                   alignment: Alignment.centerRight,
//                   child: Icon(Icons.check_circle_rounded,
//                       color: AppColors.orange, size: 16),
//                 ),
//               ],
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

class SocialRoleScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const SocialRoleScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<SocialRoleScreen> createState() => _SocialRoleScreenState();
}

class _SocialRoleScreenState extends State<SocialRoleScreen> {
  final _ctrl = Get.find<ProfileController>();

  // TextEditingControllers stay local — synced into ctrl on change
  late final TextEditingController _igCtrl;
  late final TextEditingController _liCtrl;

  @override
  void initState() {
    super.initState();
    // Seed from controller so back-navigation restores values
    _igCtrl = TextEditingController(text: _ctrl.editInstagram.value);
    _liCtrl = TextEditingController(text: _ctrl.editLinkedin.value);
  }

  @override
  void dispose() {
    _igCtrl.dispose();
    _liCtrl.dispose();
    super.dispose();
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
              const SizedBox(height: 28),
              _buildRoleCards(),
              const SizedBox(height: 28),
              _buildSocialLinksSection(),
              const SizedBox(height: 16),
              _buildTrustBadgeNote(),
              const SizedBox(height: 32),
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
        buildProgressDots(total: 6, current: 3),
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
          "How do you\nroll?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 30,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.8,
            height: 1.15,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Tell us your role in the city's social scene.",
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildRoleCards() {
    return Obx(() {
      final role = _ctrl.editRole.value;
      return Column(
        children: [
          Row(
            children: [
              _RoleCard(
                emoji: "👤",
                label: "Attendee",
                desc: "I explore & attend events",
                isSelected: role == "attendee",
                onTap: () => _ctrl.setRole("attendee"),
              ),
              const SizedBox(width: 10),
              _RoleCard(
                emoji: "🎉",
                label: "Host",
                desc: "I organise & create events",
                isSelected: role == "host",
                onTap: () => _ctrl.setRole("host"),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildBothCard(role),
        ],
      );
    });
  }

  Widget _buildBothCard(String currentRole) {
    final isSelected = currentRole == "both";
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        _ctrl.setRole("both");
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.orange.withOpacity(0.12)
              : AppColors.bgCardLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.orange.withOpacity(0.5)
                : AppColors.glassBorder,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            const Text("⚡", style: TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text("Both",
                          style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w800)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text("POPULAR",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                  const Text("I attend events and also host them",
                      style:
                          TextStyle(color: AppColors.textMuted, fontSize: 11)),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle_rounded,
                  color: AppColors.orange, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLinksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Social Links",
                style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5)),
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.bgCardLight,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.glassBorder),
              ),
              child: const Text("Optional",
                  style:
                      TextStyle(color: AppColors.textMuted, fontSize: 9)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text("Link your socials to earn a trust badge.",
            style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
        const SizedBox(height: 14),
        _buildSocialField(
          controller: _igCtrl,
          hint: "@your_instagram",
          icon: "📸",
          label: "Instagram",
          onChanged: (v) => _ctrl.editInstagram.value = v,
        ),
        const SizedBox(height: 10),
        _buildSocialField(
          controller: _liCtrl,
          hint: "linkedin.com/in/yourprofile",
          icon: "💼",
          label: "LinkedIn",
          onChanged: (v) => _ctrl.editLinkedin.value = v,
        ),
      ],
    );
  }

  Widget _buildSocialField({
    required TextEditingController controller,
    required String hint,
    required String icon,
    required String label,
    required ValueChanged<String> onChanged,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: AppColors.textMuted, fontSize: 13),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(icon, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(label,
                  style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
              const SizedBox(width: 6),
              Container(width: 1, height: 16, color: AppColors.glassBorder),
            ],
          ),
        ),
        prefixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: AppColors.bgCardLight,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: AppColors.orange, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildTrustBadgeNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blue.withOpacity(0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.blue.withOpacity(0.2)),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_rounded, color: AppColors.blue, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              "Verified via social · Builds trust with hosts & attendees",
              style: TextStyle(
                  color: AppColors.blue,
                  fontSize: 11,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Role card widget ──────────────────────────────────────────────────────────
// Kept as a StatelessWidget — it's self-contained and receives
// isSelected as a plain bool (already read inside the Obx above).

class _RoleCard extends StatelessWidget {
  final String emoji;
  final String label;
  final String desc;
  final bool isSelected;
  final VoidCallback onTap;
  const _RoleCard({
    required this.emoji,
    required this.label,
    required this.desc,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.orange.withOpacity(0.12)
                : AppColors.bgCardLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? AppColors.orange.withOpacity(0.5)
                  : AppColors.glassBorder,
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                        color: AppColors.orange.withOpacity(0.2),
                        blurRadius: 14,
                        offset: const Offset(0, 4))
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 8),
              Text(label,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 3),
              Text(desc,
                  style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 10,
                      height: 1.4)),
              if (isSelected) ...[
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Icon(Icons.check_circle_rounded,
                      color: AppColors.orange, size: 16),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}