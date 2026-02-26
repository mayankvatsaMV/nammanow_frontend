// import 'package:flutter/material.dart';
// import 'package:nammawave/themes/apptheme.dart'; // adjust to your import path

// // ──────────────────────────────────────────────────────────────────────────────
// // socialFilterRow()
// //
// // Usage in HomeScreen:
// //   socialFilterRow(
// //     context:          context,
// //     selectedDistance: 5,
// //     selectedFilter:   'Trending',
// //     users:            [ ... ],
// //     glowAnimation:    _pulse,
// //     onDistanceTap:    () => showDistancePicker(...),
// //     onFilterChanged:  (f) { ... },
// //     onSortTap:        () { ... },
// //   )
// // ──────────────────────────────────────────────────────────────────────────────
// Widget socialFilterRow({
// required BuildContext context,
// required int selectedDistance,
// required String selectedFilter,
// required List<Map<String, dynamic>> users,
// required Animation<double> glowAnimation,
// required VoidCallback onDistanceTap,
// required ValueChanged<String> onFilterChanged,
// VoidCallback? onSortTap,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       // ── Row 1: Avatars + Distance + Sort ──────────────────────────────────
//       Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Row(
//           children: [
//             // Avatar bubbles with names
//             ..._buildAvatarList(users: users, glow: glowAnimation),

//             const Spacer(),

//             // Distance chip
//             GestureDetector(
//               onTap: onDistanceTap,
//               child: _distanceChip(km: selectedDistance),
//             ),

//             const SizedBox(width: 8),

//             // Sort by chip
//             GestureDetector(
//               onTap: onSortTap,
//               child: _sortByChip(),
//             ),
//           ],
//         ),
//       ),

//       const SizedBox(height: 8),

//       // ── Row 2: Filter chips ───────────────────────────────────────────────
//       Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           physics: const BouncingScrollPhysics(),
//           child: Row(
//             children: [
//               {'label': 'Trending', 'icon': '🔥'},
//               {'label': 'Nearest',  'icon': '📍'},
//               {'label': 'Free',     'icon': '⚡'},
//             ]
//                 .map((f) => Padding(
//                       padding: const EdgeInsets.only(right: 8),
//                       child: _filterChip(
//                         label: f['label'] as String,
//                         icon: f['icon'] as String,
//                         selected: selectedFilter == f['label'],
//                         onTap: () => onFilterChanged(f['label'] as String),
//                       ),
//                     ))
//                 .toList(),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// // ──────────────────────────────────────────────────────────────────────────────
// // showDistancePicker()
// // ──────────────────────────────────────────────────────────────────────────────
// void showDistancePicker({
//   required BuildContext context,
//   required int current,
//   required ValueChanged<int> onSelected,
// }) {
//   showModalBottomSheet(
//     context: context,
//     backgroundColor: AppColors.bgCard,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (_) => _distancePicker(
//       current: current,
//       onSelected: (km) {
//         onSelected(km);
//         Navigator.pop(context);
//       },
//     ),
//   );
// }

// // ─────────────────────────────── private helpers ──────────────────────────────

// /// Builds the overlapping avatars each with a name label underneath
// List<Widget> _buildAvatarList({
//   required List<Map<String, dynamic>> users,
//   required Animation<double> glow,
// }) {
//   const double avatarSize = 44.0;
//   const double overlap = 10.0;

//   // We use a Stack for overlap + Row of name labels
//   final int count = users.length;
//   final double stackWidth = avatarSize + (count - 1) * (avatarSize - overlap);

//   return [
//     SizedBox(
//       width: stackWidth,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Overlapping avatar stack
//           SizedBox(
//             width: stackWidth,
//             height: avatarSize + 4,
//             child: Stack(
//               children: List.generate(count, (i) {
//                 final user = users[i];
//                 return Positioned(
//                   left: i * (avatarSize - overlap),
//                   child: AnimatedBuilder(
//                     animation: glow,
//                     builder: (_, __) => _avatarBubble(
//                       imageUrl: user['imageUrl'] as String,
//                       hasActivity: (user['hasActivity'] as bool?) ?? false,
//                       size: avatarSize,
//                       glowIntensity: glow.value,
//                     ),
//                   ),
//                 );
//               }),
//             ),
//           ),

//           const SizedBox(height: 4),

//           // Name labels row — spaced to match avatar positions
//           SizedBox(
//             width: stackWidth,
//             height: 14,
//             child: Stack(
//               children: List.generate(count, (i) {
//                 final user = users[i];
//                 return Positioned(
//                   left: i * (avatarSize - overlap),
//                   width: avatarSize,
//                   child: Text(
//                     user['name'] as String,
//                     textAlign: TextAlign.center,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       color: AppColors.textSecondary,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 );
//               }),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ];
// }

// Widget _avatarBubble({
//   required String imageUrl,
//   required bool hasActivity,
//   required double size,
//   required double glowIntensity,
// }) {
//   return Container(
//     width: size,
//     height: size,
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       border: Border.all(color: AppColors.bg, width: 2),
//       boxShadow: hasActivity
//           ? [
//               BoxShadow(
//                 color: AppColors.orange
//                     .withOpacity(0.30 + 0.20 * glowIntensity),
//                 blurRadius: 8 + 4 * glowIntensity,
//                 spreadRadius: 1,
//               ),
//             ]
//           : null,
//     ),
//     child: Stack(
//       children: [
//         if (hasActivity)
//           Positioned.fill(
//             child: CustomPaint(
//               painter: _GradientRingPainter(
//                 colors: const [AppColors.orange, AppColors.pink],
//                 strokeWidth: 2.0,
//               ),
//             ),
//           ),
//         Padding(
//           padding: const EdgeInsets.all(2.5),
//           child: ClipOval(
//             child: Image.network(
//               imageUrl,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) => Container(
//                 color: AppColors.bgCardLight,
//                 child: const Icon(Icons.person,
//                     color: AppColors.textMuted, size: 18),
//               ),
//               loadingBuilder: (_, child, progress) {
//                 if (progress == null) return child;
//                 return Container(color: AppColors.bgCardLight);
//               },
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// Widget _distanceChip({required int km}) {
//   return Container(
//     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//     decoration: BoxDecoration(
//       color: AppColors.glass,
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: AppColors.glassBorder),
//     ),
//     child: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Text(
//           '$km km',
//           style: const TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 12,
//             fontWeight: FontWeight.w600,
//             letterSpacing: 0.3,
//           ),
//         ),
//         const SizedBox(width: 3),
//         const Icon(Icons.keyboard_arrow_down_rounded,
//             color: AppColors.textSecondary, size: 14),
//       ],
//     ),
//   );
// }

// Widget _sortByChip() {
//   return Container(
//     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//     decoration: BoxDecoration(
//       color: AppColors.glass,
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: AppColors.glassBorder),
//     ),
//     child: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: const [
//         Text(
//           'Sort by',
//           style: TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         SizedBox(width: 4),
//         Text('👑', style: TextStyle(fontSize: 11)),
//         SizedBox(width: 3),
//         Icon(Icons.chevron_right_rounded,
//             color: AppColors.textMuted, size: 14),
//         Icon(Icons.chevron_right_rounded,
//             color: AppColors.textMuted, size: 14),
//       ],
//     ),
//   );
// }

// Widget _filterChip({
//   required String label,
//   required String icon,
//   required bool selected,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//       decoration: BoxDecoration(
//         gradient: selected ? AppColors.primaryGradient : null,
//         color: selected ? null : AppColors.glass,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//             color: selected ? Colors.transparent : AppColors.glassBorder),
//         boxShadow: selected
//             ? [
//                 BoxShadow(
//                   color: AppColors.orange.withOpacity(0.35),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ]
//             : null,
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(icon, style: const TextStyle(fontSize: 11)),
//           const SizedBox(width: 5),
//           Text(
//             label,
//             style: TextStyle(
//               color: selected
//                   ? AppColors.textPrimary
//                   : AppColors.textSecondary,
//               fontSize: 12,
//               fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
//               letterSpacing: 0.2,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _distancePicker({
//   required int current,
//   required ValueChanged<int> onSelected,
// }) {
//   const options = [1, 2, 5, 10, 20, 50];
//   return Padding(
//     padding: const EdgeInsets.all(20),
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Distance',
//             style: TextStyle(
//                 color: AppColors.textPrimary,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700)),
//         const SizedBox(height: 16),
//         Wrap(
//           spacing: 10,
//           runSpacing: 10,
//           children: options
//               .map((km) => GestureDetector(
//                     onTap: () => onSelected(km),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 8),
//                       decoration: BoxDecoration(
//                         gradient: current == km
//                             ? AppColors.primaryGradient
//                             : null,
//                         color: current == km ? null : AppColors.bgCardLight,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                             color: current == km
//                                 ? Colors.transparent
//                                 : AppColors.glassBorder),
//                       ),
//                       child: Text(
//                         '$km km',
//                         style: TextStyle(
//                           color: current == km
//                               ? Colors.white
//                               : AppColors.textSecondary,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 13,
//                         ),
//                       ),
//                     ),
//                   ))
//               .toList(),
//         ),
//         const SizedBox(height: 12),
//       ],
//     ),
//   );
// }

// // ──────────────────────────────────────────────────────────────────────────────
// // Gradient ring painter
// // ──────────────────────────────────────────────────────────────────────────────
// class _GradientRingPainter extends CustomPainter {
//   final List<Color> colors;
//   final double strokeWidth;
//   const _GradientRingPainter(
//       {required this.colors, required this.strokeWidth});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..shader =
//           SweepGradient(colors: colors).createShader(Offset.zero & size)
//       ..strokeWidth = strokeWidth
//       ..style = PaintingStyle.stroke;
//     canvas.drawOval(
//       Rect.fromLTWH(strokeWidth / 2, strokeWidth / 2,
//           size.width - strokeWidth, size.height - strokeWidth),
//       paint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter old) => false;
// }

// import 'package:flutter/material.dart';

// Widget socialFilterRow({
//   required BuildContext context,
//   required int selectedDistance,
//   required String selectedFilter,
//   required List<Map<String, dynamic>> users,
//   required Animation<double> glowAnimation,
//   required VoidCallback onDistanceTap,
//   required ValueChanged<String> onFilterChanged,
//   VoidCallback? onSortTap,
// }) {
//   return Container(
//     width: MediaQuery.of(context).size.width * 0.9,
//     height: 80,
//     child: Row(
//       children: [
//         Container(
//           width: MediaQuery.of(context).size.width * 0.5,
//           child: Expanded(
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: 4,
//               itemBuilder: (context, index) => Padding(
//                 padding: const EdgeInsets.only(right: 8),
//                 child: Column(
//                   children: [
//                     CircleAvatar(radius: 15, backgroundColor: Colors.amber),
//                     SizedBox(height: 5),
//                     Text(
//                       'Name',
//                       style: TextStyle(fontSize: 15, color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),

//         Container(
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Container(child: Text("5KM")),
//                   Icon(Icons.arrow_downward),
//                   //SortBy thing
//                 ],
//               ),
//               //trending Nearest free thing

//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

Widget socialFilterRow({
  required BuildContext context,
  required int selectedDistance,
  required String selectedFilter,
  required List<Map<String, dynamic>> users,
  required Animation<double> glowAnimation,
  required VoidCallback onDistanceTap,
  required ValueChanged<String> onFilterChanged,
  VoidCallback? onSortTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── LEFT: Avatar list with names ──────────────────────────────────
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.45,
          height: 70, // ✅ ADD THIS
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final hasActivity = (user['hasActivity'] as bool?) ?? false;

              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Avatar with gradient ring
                    AnimatedBuilder(
                      animation: glowAnimation,
                      builder: (_, __) => Container(
                        width: 31,
                        height: 31,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.bg, width: 2),
                          boxShadow: hasActivity
                              ? [
                                  BoxShadow(
                                    color: AppColors.orange.withOpacity(
                                      0.28 + 0.22 * glowAnimation.value,
                                    ),
                                    blurRadius: 8 + 5 * glowAnimation.value,
                                    spreadRadius: 0.5,
                                  ),
                                ]
                              : null,
                        ),
                        child: Stack(
                          children: [
                            if (hasActivity)
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: _RingPainter(
                                    colors: const [
                                      AppColors.orange,
                                      AppColors.pink,
                                      AppColors.purple,
                                    ],
                                  ),
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(2.5),
                              child: ClipOval(
                                child: Image.network(
                                  user['imageUrl'] as String,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: AppColors.bgCardLight,
                                    child: const Icon(
                                      Icons.person_rounded,
                                      color: AppColors.textMuted,
                                      size: 20,
                                    ),
                                  ),
                                  loadingBuilder: (_, child, progress) =>
                                      progress == null
                                      ? child
                                      : Container(color: AppColors.bgCardLight),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Name label
                    Text(
                      user['name'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const Spacer(),

        // ── RIGHT: Distance + Sort row / Filter chips column ──────────────
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Row: "5 km ▾"  +  "Sort by 👑 >>"
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Distance chip
                GestureDetector(
                  onTap: onDistanceTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.glass,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$selectedDistance km',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.textSecondary,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                // Sort by chip
                GestureDetector(
                  onTap: onSortTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.glass,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Sort by',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text('👑', style: TextStyle(fontSize: 10)),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textMuted,
                          size: 12,
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textMuted,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisSize: MainAxisSize.min,
              children:
                  [
                    {
                      'label': 'Trending',
                      'icon': Icons.local_fire_department_rounded,
                    },
                    {'label': 'Nearest', 'icon': Icons.location_on_rounded},
                    {'label': 'Free', 'icon': Icons.bolt_rounded},
                  ].map((item) {
                    final label = item['label'] as String;
                    final icon = item['icon'] as IconData;
                    final isSelected = selectedFilter == label;

                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onFilterChanged(label),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                icon,
                                size: 16,
                                color: isSelected
                                    ? AppColors.orange
                                    : AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 2),
                            AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.orange
                                    : AppColors.textSecondary,
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                letterSpacing: 0.2,
                              ),
                              child: Text(label),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ],
        ),
      ],
    ),
  );
}

// ──────────────────────────────────────────────────────────────────────────────
// showDistancePicker
// ──────────────────────────────────────────────────────────────────────────────
void showDistancePicker({
  required BuildContext context,
  required int current,
  required ValueChanged<int> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.bgCard,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      const options = [1, 2, 5, 10, 20, 50];
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.glassBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Select distance',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: options
                  .map(
                    (km) => GestureDetector(
                      onTap: () {
                        onSelected(km);
                        Navigator.pop(context);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          gradient: current == km
                              ? AppColors.primaryGradient
                              : null,
                          color: current == km ? null : AppColors.bgCardLight,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: current == km
                                ? Colors.transparent
                                : AppColors.glassBorder,
                          ),
                        ),
                        child: Text(
                          '$km km',
                          style: TextStyle(
                            color: current == km
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      );
    },
  );
}

// ──────────────────────────────────────────────────────────────────────────────
// Sweep gradient ring painter
// ──────────────────────────────────────────────────────────────────────────────
class _RingPainter extends CustomPainter {
  final List<Color> colors;
  const _RingPainter({required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 2.0;
    canvas.drawOval(
      Rect.fromLTWH(
        strokeWidth / 2,
        strokeWidth / 2,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      Paint()
        ..shader = SweepGradient(
          colors: colors,
        ).createShader(Offset.zero & size)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
