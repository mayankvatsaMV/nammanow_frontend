// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/screens/mapscreen/mapscreen.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';

// class InterestsScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   final VoidCallback onBack;
//   const InterestsScreen({super.key, required this.onNext, required this.onBack});

//   @override
//   State<InterestsScreen> createState() => _InterestsScreenState();
// }

// class _InterestsScreenState extends State<InterestsScreen> {
//   final Set<String> _selected = {};

//   static const List<Map<String, dynamic>> _chips = [
//     {"label": "Music",         "emoji": "🎵", "color": AppColors.orange},
//     {"label": "Parties",       "emoji": "🎉", "color": AppColors.pink},
//     {"label": "Tech",          "emoji": "💻", "color": AppColors.blue},
//     {"label": "Startups",      "emoji": "🚀", "color": AppColors.indigo},
//     {"label": "Comedy",        "emoji": "🎭", "color": AppColors.yellow},
//     {"label": "Food",          "emoji": "🍕", "color": AppColors.orange},
//     {"label": "Fitness",       "emoji": "🏃", "color": AppColors.green},
//     {"label": "Art",           "emoji": "🎨", "color": AppColors.purple},
//     {"label": "Gaming",        "emoji": "🎮", "color": AppColors.indigo},
//     {"label": "College Events","emoji": "📚", "color": AppColors.blue},
//     {"label": "Nightlife",     "emoji": "🌙", "color": AppColors.pink},
//     {"label": "Networking",    "emoji": "🤝", "color": AppColors.green},
//   ];

//   bool get _canProceed => _selected.length >= 3;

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
//             const SizedBox(height: 32),
//             _buildTitle(),
//             const SizedBox(height: 24),
//             _buildChipGrid(),
//             const SizedBox(height: 36),
//             _buildContinueButton(),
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
//         buildProgressDots(total: 6, current: 2),
//         const Spacer(),
//         const SizedBox(width: 40),
//       ],
//     );
//   }

//   Widget _buildTitle() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "What's your\nvibe?",
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 30,
//             fontWeight: FontWeight.w900,
//             letterSpacing: -0.8,
//             height: 1.15,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Text(
//               "${_selected.length}",
//               style: TextStyle(
//                 color: _canProceed ? AppColors.orange : AppColors.textMuted,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             const Text(
//               "/3 selected minimum",
//               style: TextStyle(color: AppColors.textMuted, fontSize: 13),
//             ),
//           ],
//         ),
//         const SizedBox(height: 6),
//         const Text(
//           "This powers your feed, trending events &\n",
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 13, height: 1.5),
//         ),
//       ],
//     );
//   }

//   Widget _buildChipGrid() {
//     return Wrap(
//       spacing: 10,
//       runSpacing: 10,
//       children: _chips.map((c) => _buildChip(c)).toList(),
//     );
//   }

//   Widget _buildChip(Map<String, dynamic> c) {
//     final isOn  = _selected.contains(c["label"]);
//     final color = c["color"] as Color;

//     return GestureDetector(
//       onTap: () {
//         HapticFeedback.selectionClick();
//         setState(() => isOn
//             ? _selected.remove(c["label"])
//             : _selected.add(c["label"] as String));
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         decoration: BoxDecoration(
//           color: isOn ? color.withOpacity(0.18) : AppColors.bgCardLight,
//           borderRadius: BorderRadius.circular(28),
//           border: Border.all(
//             color: isOn ? color.withOpacity(0.6) : AppColors.glassBorder,
//             width: isOn ? 1.5 : 1,
//           ),
//           boxShadow: isOn
//               ? [BoxShadow(color: color.withOpacity(0.25),
//                   blurRadius: 12, offset: const Offset(0, 3))]
//               : [],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(c["emoji"] as String, style: const TextStyle(fontSize: 16)),
//             const SizedBox(width: 7),
//             Text(
//               c["label"] as String,
//               style: TextStyle(
//                 color: isOn ? color : AppColors.textSecondary,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             if (isOn) ...[
//               const SizedBox(width: 6),
//               Icon(Icons.check_circle_rounded, color: color, size: 14),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildContinueButton() {
//     return AnimatedOpacity(
//       opacity: _canProceed ? 1.0 : 0.4,
//       duration: const Duration(milliseconds: 250),
//       child: IgnorePointer(
//         ignoring: !_canProceed,
//         child: buildPrimaryButton(
//           label: _canProceed ? "Looks good! Continue →" : "Select at least 3",
//           onTap: widget.onNext,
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

class InterestsScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const InterestsScreen({super.key, required this.onNext, required this.onBack});

  static const List<Map<String, dynamic>> _chips = [
    {"label": "Music",         "emoji": "🎵", "color": AppColors.orange},
    {"label": "Parties",       "emoji": "🎉", "color": AppColors.pink},
    {"label": "Tech",          "emoji": "💻", "color": AppColors.blue},
    {"label": "Startups",      "emoji": "🚀", "color": AppColors.indigo},
    {"label": "Comedy",        "emoji": "🎭", "color": AppColors.yellow},
    {"label": "Food",          "emoji": "🍕", "color": AppColors.orange},
    {"label": "Fitness",       "emoji": "🏃", "color": AppColors.green},
    {"label": "Art",           "emoji": "🎨", "color": AppColors.purple},
    {"label": "Gaming",        "emoji": "🎮", "color": AppColors.indigo},
    {"label": "College Events","emoji": "📚", "color": AppColors.blue},
    {"label": "Nightlife",     "emoji": "🌙", "color": AppColors.pink},
    {"label": "Networking",    "emoji": "🤝", "color": AppColors.green},
  ];

  // No local state needed at all — controller owns everything.
  // Screen can be StatelessWidget.

  @override
  Widget build(BuildContext context) {
    final ctrl   = Get.find<ProfileController>();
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
            const SizedBox(height: 32),
            _buildTitle(ctrl),
            const SizedBox(height: 24),
            _buildChipGrid(ctrl),
            const SizedBox(height: 36),
            _buildContinueButton(ctrl),
          ],
        ),
      ),
    );
  }

  // ── Section builders ──────────────────────────────────────────────────────

  Widget _buildTopRow() {
    return Row(
      children: [
        buildBackBtn(onBack: onBack),
        const Spacer(),
        buildProgressDots(total: 6, current: 2),
        const Spacer(),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _buildTitle(ProfileController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "What's your\nvibe?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 30,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.8,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 8),

        // Counter reacts to selection changes
        Obx(() {
          final count      = ctrl.editInterests.length;
          final canProceed = count >= 3;
          return Row(
            children: [
              Text(
                "$count",
                style: TextStyle(
                  color: canProceed ? AppColors.orange : AppColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                "/3 selected minimum",
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
            ],
          );
        }),

        const SizedBox(height: 6),
        const Text(
          "This powers your feed, trending events &\n",
          style: TextStyle(
              color: AppColors.textSecondary, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildChipGrid(ProfileController ctrl) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _chips.map((c) => _buildChip(c, ctrl)).toList(),
    );
  }

  Widget _buildChip(Map<String, dynamic> c, ProfileController ctrl) {
    final label = c["label"] as String;
    final color = c["color"] as Color;

    return Obx(() {
      final isOn = ctrl.editInterests.contains(label);

      return GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          ctrl.toggleInterest(label); // controller mutates editInterests
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isOn ? color.withOpacity(0.18) : AppColors.bgCardLight,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isOn ? color.withOpacity(0.6) : AppColors.glassBorder,
              width: isOn ? 1.5 : 1,
            ),
            boxShadow: isOn
                ? [BoxShadow(
                    color: color.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 3))]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(c["emoji"] as String,
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  color: isOn ? color : AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (isOn) ...[
                const SizedBox(width: 6),
                Icon(Icons.check_circle_rounded, color: color, size: 14),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildContinueButton(ProfileController ctrl) {
    return Obx(() {
      final canProceed = ctrl.editInterests.length >= 3;
      return AnimatedOpacity(
        opacity: canProceed ? 1.0 : 0.4,
        duration: const Duration(milliseconds: 250),
        child: IgnorePointer(
          ignoring: !canProceed,
          child: buildPrimaryButton(
            label: canProceed ? "Looks good! Continue →" : "Select at least 3",
            onTap: onNext,
          ),
        ),
      );
    });
  }
}