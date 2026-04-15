// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:nammawave/controller/profilescreen/profilecontroller.dart';
// import 'package:nammawave/models/profilescreen/profilemodel.dart';
// import 'package:nammawave/themes/apptheme.dart';
// import 'package:share_plus/share_plus.dart';

// /// Optimized ProfileScreen — avoids rebuilding the whole sheet on dragging,
// /// removes many small BackdropFilters and keeps expensive painting isolated.

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({Key? key}) : super(key: key);

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen>
//     with SingleTickerProviderStateMixin {
//   final ProfileController controller = Get.put(ProfileController());

//   // Tracks how far the sheet has extended
//   final ValueNotifier<double> _sheetExtent = ValueNotifier(0.48);

//   late final AnimationController _enterAnim;
//   late final Animation<double> _fadeIn;

//   static const double _minExtent = 0.48;
//   static const double _maxExtent = 0.92;
//   static const double _initialExtent = 0.48;

//   @override
//   void initState() {
//     super.initState();
//     _enterAnim = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );
//     _fadeIn = CurvedAnimation(parent: _enterAnim, curve: Curves.easeOut);
//     _enterAnim.forward();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) _sheetExtent.value = _initialExtent;
//     });
//   }

//   @override
//   void dispose() {
//     _enterAnim.dispose();
//     _sheetExtent.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle.light,
//       child: Scaffold(
//         backgroundColor: AppColors.bg,
//         body: Obx(() {
//           if (controller.isLoading.value) return const _LoadingView();

//           if (controller.errorMessage.value.isNotEmpty &&
//               controller.profile.value == null) {
//             return _ErrorView(
//               message: controller.errorMessage.value,
//               onRetry: controller.fetchProfile,
//             );
//           }

//           final profile = controller.profile.value;
//           if (profile == null) {
//             return const Center(
//               child: Text(
//                 'No profile found',
//                 style: TextStyle(color: AppColors.textMuted),
//               ),
//             );
//           }

//           return FadeTransition(
//             opacity: _fadeIn,
//             child: Stack(
//               children: [
//                 // 1. Fixed hero (unchanging)
//                 Positioned.fill(
//                   child: _HeroBackground(
//                     profile: profile,
//                     controller: controller,
//                     sheetExtent: _sheetExtent,
//                   ),
//                 ),

//                 // 2. Top bar (fixed)
//                 const Positioned(
//                   top: 0,
//                   left: 0,
//                   right: 0,
//                   child: SafeArea(child: _TopBarPlaceholder()),
//                 ),

//                 // 3. Fixed profile info (fades based on extent)
//                 _FixedProfileInfo(
//                   profile: profile,
//                   controller: controller,
//                   sheetExtent: _sheetExtent,
//                   minExtent: _minExtent,
//                 ),

//                 // 4. Draggable sheet, we only use notifications to update the extent,
//                 //    and the heavy ListView is NOT rebuilt on every extent change.
//                 NotificationListener<DraggableScrollableNotification>(
//                   onNotification: (n) {
//                     _sheetExtent.value = n.extent;
//                     return false;
//                   },
//                   child: DraggableScrollableSheet(
//                     initialChildSize: _initialExtent,
//                     minChildSize: _minExtent,
//                     maxChildSize: _maxExtent,
//                     snap: true,
//                     snapSizes: const [_minExtent, _maxExtent],
//                     builder: (context, scrollController) {
//                       return _SheetContent(
//                         profile: profile,
//                         controller: controller,
//                         scrollController: scrollController,
//                         sheetExtent: _sheetExtent,
//                         minExtent: _minExtent,
//                         maxExtent: _maxExtent,
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// /// ------------------------------------------------------------
// /// HERO BACKGROUND
// /// ------------------------------------------------------------
// class _HeroBackground extends StatelessWidget {
//   final ProfileModel profile;
//   final ProfileController controller;
//   final ValueNotifier<double> sheetExtent;

//   const _HeroBackground({
//     required this.profile,
//     required this.controller,
//     required this.sheetExtent,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Keep hero simple and composited; avoid runtime re-layout per frame.
//     return Stack(
//       fit: StackFit.expand,
//       children: [
//         _buildImage(),
//         // soft ambient glows (reduced blur size)
//         Positioned(
//           top: -36,
//           right: -36,
//           child: Container(
//             width: 200,
//             height: 200,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.orange.withOpacity(0.22),
//                   blurRadius: 90,
//                   spreadRadius: 30,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         Positioned(
//           top: 140,
//           left: -40,
//           child: Container(
//             width: 140,
//             height: 140,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.purple.withOpacity(0.18),
//                   blurRadius: 70,
//                   spreadRadius: 12,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         // Bottom scrim: static gradient
//         Positioned.fill(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 stops: const [0.0, 0.35, 0.60, 1.0],
//                 colors: [
//                   Colors.black.withOpacity(0.25),
//                   Colors.transparent,
//                   AppColors.bg.withOpacity(0.55),
//                   AppColors.bg.withOpacity(0.95),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildImage() {
//     if (controller.pendingPhoto.value != null) {
//       return Image.file(
//         controller.pendingPhoto.value!,
//         fit: BoxFit.cover,
//         alignment: Alignment.topCenter,
//       );
//     }
//     if (profile.profilePic != null) {
//       return Image.network(
//         profile.profilePic!,
//         fit: BoxFit.cover,
//         alignment: Alignment.topCenter,
//         errorBuilder: (_, __, ___) => const _GradientPlaceholder(),
//         loadingBuilder: (_, child, progress) =>
//             progress == null ? child : const _GradientPlaceholder(),
//       );
//     }
//     return const _GradientPlaceholder();
//   }
// }

// /// ------------------------------------------------------------
// /// FIXED PROFILE INFO
// /// Uses ValueListenableBuilder but keeps subtree small and bounded.
// /// ------------------------------------------------------------
// class _FixedProfileInfo extends StatelessWidget {
//   final ProfileModel profile;
//   final ProfileController controller;
//   final ValueNotifier<double> sheetExtent;
//   final double minExtent;

//   const _FixedProfileInfo({
//     required this.profile,
//     required this.controller,
//     required this.sheetExtent,
//     required this.minExtent,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final screenH = MediaQuery.of(context).size.height;

//     // We intentionally rebuild only this small positioned block when extent changes.
//     return ValueListenableBuilder<double>(
//       valueListenable: sheetExtent,
//       builder: (_, extent, __) {
//         final progress = ((extent - minExtent) / (0.92 - minExtent)).clamp(
//           0.0,
//           1.0,
//         );
//         final opacity = (1.0 - progress * 2.5).clamp(0.0, 1.0);
//         final infoBottom = (extent * screenH) + 24;

//         return Positioned(
//           left: 20,
//           right: 20,
//           bottom: infoBottom,
//           child: Opacity(
//             opacity: opacity,
//             child: RepaintBoundary(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Avatar + name
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       _Avatar(
//                         profile: profile,
//                         onTap: controller.showPhotoOptions,
//                       ),
//                       const SizedBox(width: 14),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Name + verified
//                             Row(
//                               children: [
//                                 Flexible(
//                                   child: Text(
//                                     profile.fullName,
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 26,
//                                       fontWeight: FontWeight.w800,
//                                       letterSpacing: -0.5,
//                                       shadows: [
//                                         Shadow(
//                                           color: Colors.black54,
//                                           blurRadius: 10,
//                                         ),
//                                       ],
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 if (profile.isVerified) ...[
//                                   const SizedBox(width: 6),
//                                   const _VerifiedBadge(),
//                                 ],
//                               ],
//                             ),
//                             const SizedBox(height: 3),
//                             Text(
//                               '@${profile.username}',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.6),
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.location_on_rounded,
//                                   color: Colors.white.withOpacity(0.5),
//                                   size: 12,
//                                 ),
//                                 const SizedBox(width: 3),
//                                 Text(
//                                   'Bangalore, India',
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.5),
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   // if (profile.bio != null && profile.bio!.isNotEmpty)
//                     Text(
//                       "profile.bio!,",
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(1),
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         height: 1.4,
//                         shadows: const [
//                           Shadow(color: Colors.black45, blurRadius: 8),
//                         ],
//                       ),
//                     ),
//                   const SizedBox(height: 8),
//                   _RoleBadge(role: profile.isHost?"Host":"Attendee"),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// /// ------------------------------------------------------------
// /// SHEET CONTENT (optimized)
// /// - Decorative layer listens to extent (ValueListenableBuilder)
// /// - Heavy ListView is outside that builder so it doesn't rebuild on drag frames.
// /// ------------------------------------------------------------
// class _SheetContent extends StatelessWidget {
//   final ProfileModel profile;
//   final ProfileController controller;
//   final ScrollController scrollController;
//   final ValueNotifier<double> sheetExtent;
//   final double minExtent;
//   final double maxExtent;

//   const _SheetContent({
//     required this.profile,
//     required this.controller,
//     required this.scrollController,
//     required this.sheetExtent,
//     required this.minExtent,
//     required this.maxExtent,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Outer clip for rounded top
//     return ClipRRect(
//       borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//       child: Stack(
//         children: [
//           // Decorative background — listens to sheet extent but it's cheap to rebuild.
//           // We keep a single fixed BackdropFilter (fixed sigma) applied to the sheet area.
//           ValueListenableBuilder<double>(
//             valueListenable: sheetExtent,
//             builder: (_, extent, __) {
//               final progress = ((extent - minExtent) / (maxExtent - minExtent))
//                   .clamp(0.0, 1.0);

//               return BackdropFilter(
//                 // keep blur fixed and moderate (avoids dynamic recalculation)
//                 filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
//                 child: Container(
//                   // decoration depends on progress but this is cheap
//                   decoration: BoxDecoration(
//                     color: AppColors.bg.withOpacity(0.82 + progress * 0.12),
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(28),
//                     ),
//                     border: Border(
//                       top: BorderSide(
//                         color: Colors.white.withOpacity(0.08 + progress * 0.04),
//                         width: 1,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),

//           // Content: heavy ListView — DOES NOT rebuild on extent changes
//           Positioned.fill(
//             child: ListView(
//               controller: scrollController,
//               physics: const BouncingScrollPhysics(),
//               padding: EdgeInsets.zero,
//               children: [
//                 const SizedBox(height: 12),
//                 Center(
//                   child: Container(
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Wrap heavy sections in RepaintBoundary to avoid repainting them
//                       RepaintBoundary(child: _NammaPointsRow(points: 28)),
//                       const SizedBox(height: 14),
//                       _InterestChips(interests: profile.interests),
//                       const SizedBox(height: 16),
//                       _ActionButtons(controller: controller),
//                       const SizedBox(height: 22),
//                       RepaintBoundary(
//                         child: _ActivitiesSection(profile: profile),
//                       ),
//                       const SizedBox(height: 22),
//                       RepaintBoundary(
//                         child: _RatingRow(rating: 5),
//                       ),
//                       const SizedBox(height: 22),
//                       RepaintBoundary(child: _BadgesSection(profile: profile)),
//                       const SizedBox(height: 22),
//                       RepaintBoundary(
//                         child: _SocialLinksSection(profile: profile),
//                       ),
//                       const SizedBox(height: 22),
//                       RepaintBoundary(
//                         child: _AccountSection(controller: controller),
//                       ),
//                       const SizedBox(height: 120),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// ------------------------------------------------------------
// /// TOP BAR (placeholder)
// /// kept simple and const to avoid rebuilds.
// /// ------------------------------------------------------------
// class _TopBarPlaceholder extends StatelessWidget {
//   const _TopBarPlaceholder();

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ProfileController>();
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           _CircleIconButton(
//             icon: Icons.ios_share_rounded,
//             onTap: () => showProfileShareSheet(context, controller),
//           ),
//           _CircleIconButton(
//             icon: Icons.settings_rounded,
//             onTap: () {
//               controller.initEditForm();
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// void showProfileShareSheet(BuildContext context, ProfileController controller) {
//   final profile = controller.profile.value;
//   if (profile == null) return;

//   final profileUrl =
//       'nammawave.app/@${profile.username.toLowerCase().replaceAll(' ', '_')}';
//   final shareText = 'Check out my profile on NammaWave 🔥\n\n$profileUrl';

//   showModalBottomSheet(
//     context: context,
//     backgroundColor: Colors.transparent,
//     isScrollControlled: true,
//     builder: (_) => _ShareSheet(
//       profile: profile,
//       profileUrl: profileUrl,
//       shareText: shareText,
//       controller: controller,
//     ),
//   );
// }

// class _ShareSheet extends StatelessWidget {
//   final dynamic profile;
//   final String profileUrl;
//   final String shareText;
//   final ProfileController controller;

//   const _ShareSheet({
//     required this.profile,
//     required this.profileUrl,
//     required this.shareText,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//         child: Container(
//           decoration: BoxDecoration(
//             color: AppColors.bgCard.withOpacity(0.95),
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//             border: Border(
//               top: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
//             ),
//           ),
//           child: SafeArea(
//             top: false,
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ── Drag handle ─────────────────────────────────────────
//                   Center(
//                     child: Container(
//                       width: 40,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.18),
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 24),

//                   // ── Profile card preview ─────────────────────────────────
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: AppColors.bgCardLight,
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: AppColors.glassBorder,
//                         width: 1,
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         // Avatar
//                         Container(
//                           width: 56,
//                           height: 56,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(
//                               color: AppColors.orange,
//                               width: 2,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.orange.withOpacity(0.35),
//                                 blurRadius: 12,
//                                 spreadRadius: 1,
//                               ),
//                             ],
//                             gradient: profile.photoUrl == null
//                                 ? const LinearGradient(
//                                     colors: [AppColors.orange, AppColors.pink],
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                   )
//                                 : null,
//                           ),
//                           child: ClipOval(
//                             child: profile.photoUrl != null
//                                 ? Image.network(
//                                     profile.photoUrl!,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (_, __, ___) =>
//                                         _avatarFallback(profile.name),
//                                   )
//                                 : _avatarFallback(profile.name),
//                           ),
//                         ),
//                         const SizedBox(width: 14),

//                         // Name + url
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Flexible(
//                                     child: Text(
//                                       profile.name,
//                                       style: const TextStyle(
//                                         color: AppColors.textPrimary,
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w800,
//                                         letterSpacing: -0.3,
//                                       ),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                   if (profile.isVerified) ...[
//                                     const SizedBox(width: 5),
//                                     Container(
//                                       padding: const EdgeInsets.all(2),
//                                       decoration: const BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         gradient: AppColors.primaryGradient,
//                                       ),
//                                       child: const Icon(
//                                         Icons.check_rounded,
//                                         color: Colors.white,
//                                         size: 10,
//                                       ),
//                                     ),
//                                   ],
//                                 ],
//                               ),
//                               const SizedBox(height: 3),
//                               Text(
//                                 '@${profile.username}',
//                                 style: const TextStyle(
//                                   color: AppColors.textMuted,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               // URL pill
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 3,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.orange.withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(6),
//                                   border: Border.all(
//                                     color: AppColors.orange.withOpacity(0.25),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Text(
//                                   profileUrl,
//                                   style: const TextStyle(
//                                     color: AppColors.orange,
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Stats mini
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             _MiniStat(
//                               value: '${profile.eventsAttended}',
//                               label: 'Attended',
//                             ),
//                             const SizedBox(height: 6),
//                             _MiniStat(
//                               value: '${profile.eventsHosted}',
//                               label: 'Hosted',
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // ── Share actions row ────────────────────────────────────
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       _ShareActionButton(
//                         icon: Icons.copy_rounded,
//                         label: 'Copy Link',
//                         gradient: [AppColors.purple, AppColors.blue],
//                         onTap: () async {
//                           await Clipboard.setData(
//                             ClipboardData(text: shareText),
//                           );
//                           HapticFeedback.lightImpact();
//                           Get.back();
//                           Get.snackbar(
//                             'Copied!',
//                             'Profile link copied to clipboard',
//                             backgroundColor: AppColors.green.withOpacity(0.15),
//                             colorText: AppColors.green,
//                             borderColor: AppColors.green.withOpacity(0.3),
//                             borderWidth: 1,
//                             borderRadius: 12,
//                             snackPosition: SnackPosition.BOTTOM,
//                             margin: const EdgeInsets.all(16),
//                             duration: const Duration(seconds: 2),
//                             icon: const Icon(
//                               Icons.check_circle_outline_rounded,
//                               color: AppColors.green,
//                             ),
//                           );
//                         },
//                       ),
//                       _ShareActionButton(
//                         icon: Icons.ios_share_rounded,
//                         label: 'Share',
//                         gradient: [AppColors.orange, AppColors.pink],
//                         onTap: () {
//                           HapticFeedback.lightImpact();
//                           Share.share(shareText);
//                         },
//                       ),
//                       _ShareActionButton(
//                         icon: Icons.qr_code_rounded,
//                         label: 'QR Code',
//                         gradient: [AppColors.blue, AppColors.purple],
//                         onTap: () {
//                           HapticFeedback.lightImpact();
//                           Get.back();
//                           // TODO: show QR code screen
//                         },
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   // ── Divider ──────────────────────────────────────────────
//                   Divider(color: Colors.white.withOpacity(0.06), height: 1),
//                   const SizedBox(height: 20),

//                   // ── Social share row ─────────────────────────────────────
//                   Row(
//                     children: [
//                       const Text(
//                         'Share to',
//                         style: TextStyle(
//                           color: AppColors.textMuted,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                           letterSpacing: 0.5,
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Row(
//                           children: [
//                             _SocialChip(
//                               label: 'Instagram',
//                               emoji: '📸',
//                               onTap: () {
//                                 HapticFeedback.lightImpact();
//                                 // TODO: deep link to Instagram stories
//                               },
//                             ),
//                             const SizedBox(width: 8),
//                             _SocialChip(
//                               label: 'WhatsApp',
//                               emoji: '💬',
//                               onTap: () {
//                                 HapticFeedback.lightImpact();
//                                 // TODO: open WhatsApp with shareText
//                               },
//                             ),
//                             const SizedBox(width: 8),
//                             _SocialChip(
//                               label: 'More',
//                               emoji: '•••',
//                               onTap: () {
//                                 HapticFeedback.lightImpact();
//                                 Share.share(shareText);
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _avatarFallback(String name) {
//     return Center(
//       child: Text(
//         name.isNotEmpty ? name[0].toUpperCase() : '?',
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 22,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     );
//   }
// }

// // ── Mini stat label ────────────────────────────────────────────────────────────

// class _MiniStat extends StatelessWidget {
//   final String value;
//   final String label;
//   const _MiniStat({required this.value, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 14,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         Text(
//           label,
//           style: const TextStyle(
//             color: AppColors.textMuted,
//             fontSize: 10,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ── Share action button ────────────────────────────────────────────────────────

// class _ShareActionButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final List<Color> gradient;
//   final VoidCallback onTap;

//   const _ShareActionButton({
//     required this.icon,
//     required this.label,
//     required this.gradient,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: gradient,
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: gradient.first.withOpacity(0.35),
//                   blurRadius: 14,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Icon(icon, color: Colors.white, size: 22),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             label,
//             style: const TextStyle(
//               color: AppColors.textSecondary,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── Social chip ────────────────────────────────────────────────────────────────

// class _SocialChip extends StatelessWidget {
//   final String label;
//   final String emoji;
//   final VoidCallback onTap;

//   const _SocialChip({
//     required this.label,
//     required this.emoji,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//         decoration: BoxDecoration(
//           color: AppColors.bgCardLight,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: AppColors.glassBorder, width: 1),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(emoji, style: const TextStyle(fontSize: 13)),
//             const SizedBox(width: 5),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: AppColors.textSecondary,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// ------------------------------------------------------------
// /// Utility widgets — removed many small BackdropFilters and replaced
// /// with translucent containers to avoid GPU heavy painting.
// /// ------------------------------------------------------------

// class _GradientPlaceholder extends StatelessWidget {
//   const _GradientPlaceholder();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF1A0A2E), Color(0xFF2D1B69), Color(0xFF0D2D4A)],
//         ),
//       ),
//       child: Center(
//         child: Icon(
//           Icons.person_rounded,
//           size: 90,
//           color: Colors.white.withOpacity(0.1),
//         ),
//       ),
//     );
//   }
// }

// class _CircleIconButton extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   const _CircleIconButton({required this.icon, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     // Avoid BackdropFilter. Use semi-transparent circular container.
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 42,
//         height: 42,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: Colors.black.withOpacity(0.28),
//           border: Border.all(color: Colors.white.withOpacity(0.14), width: 1),
//         ),
//         child: Icon(icon, color: Colors.white.withOpacity(0.9), size: 18),
//       ),
//     );
//   }
// }

// class _Avatar extends StatelessWidget {
//   final ProfileModel profile;
//   final VoidCallback onTap;
//   const _Avatar({required this.profile, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Stack(
//         children: [
//           Container(
//             width: 76,
//             height: 76,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.orange, width: 2.5),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.orange.withOpacity(0.38),
//                   blurRadius: 14,
//                   spreadRadius: 1,
//                 ),
//               ],
//               gradient: profile.profilePic == null
//                   ? const LinearGradient(
//                       colors: [AppColors.orange, AppColors.pink],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     )
//                   : null,
//             ),
//             child: ClipOval(
//               child: profile.profilePic != null
//                   ? Image.asset(
//                       profile.profilePic!,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => _fallback(profile),
//                     )
//                   : _fallback(profile),
//             ),
//           ),
//           Positioned(
//             right: 0,
//             bottom: 0,
//             child: Container(
//               width: 24,
//               height: 24,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: const LinearGradient(
//                   colors: [AppColors.orange, AppColors.pink],
//                 ),
//                 border: Border.all(color: AppColors.bg, width: 2),
//               ),
//               child: const Icon(
//                 Icons.camera_alt_rounded,
//                 color: Colors.white,
//                 size: 11,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _fallback(ProfileModel p) => Center(
//     child: Text(
//       p.fullName.isNotEmpty ? p.fullName[0].toUpperCase() : '?',
//       style: const TextStyle(
//         color: Colors.white,
//         fontSize: 30,
//         fontWeight: FontWeight.w800,
//       ),
//     ),
//   );
// }

// class _VerifiedBadge extends StatelessWidget {
//   const _VerifiedBadge();

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.all(3),
//     decoration: const BoxDecoration(
//       shape: BoxShape.circle,
//       gradient: AppColors.primaryGradient,
//     ),
//     child: const Icon(Icons.check_rounded, color: Colors.white, size: 11),
//   );
// }

// class _RoleBadge extends StatelessWidget {
//   final String role;
//   const _RoleBadge({required this.role});

//   @override
//   Widget build(BuildContext context) {
//     final label = role == 'host'
//         ? '🎙️ Host'
//         : role == 'attendee'
//         ? '🎟️ Attendee'
//         : '🔥 Host & Attendee';
//     final color = role == 'host'
//         ? AppColors.purple
//         : role == 'attendee'
//         ? AppColors.blue
//         : AppColors.orange;

//     // Use translucent container (no BackdropFilter)
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//         decoration: BoxDecoration(
//           color: color.withAlpha(100),
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: color.withOpacity(0.35), width: 1),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: color,
//             fontSize: 12,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _SectionHeader extends StatelessWidget {
//   final String title;
//   const _SectionHeader({required this.title});

//   @override
//   Widget build(BuildContext context) => Text(
//     title,
//     style: const TextStyle(
//       color: AppColors.textPrimary,
//       fontSize: 17,
//       fontWeight: FontWeight.w700,
//       letterSpacing: -0.2,
//     ),
//   );
// }

// /// ------------------------------------------------------------
// /// LOADING / ERROR
// /// ------------------------------------------------------------
// class _LoadingView extends StatelessWidget {
//   const _LoadingView();
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           CircularProgressIndicator(color: AppColors.orange, strokeWidth: 2.5),
//           SizedBox(height: 16),
//           Text(
//             'Loading your profile...',
//             style: TextStyle(
//               color: AppColors.textMuted,
//               fontSize: 13,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ErrorView extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;
//   const _ErrorView({required this.message, required this.onRetry});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(
//               Icons.wifi_off_rounded,
//               color: AppColors.textMuted,
//               size: 48,
//             ),
//             const SizedBox(height: 16),
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: AppColors.textSecondary,
//                 fontSize: 14,
//               ),
//             ),
//             const SizedBox(height: 20),
//             GestureDetector(
//               onTap: onRetry,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [AppColors.orange, AppColors.pink],
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   'Retry',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// ------------------------------------------------------------
// /// CONTENT SECTIONS (unchanged structure, but reuse RepaintBoundary above)
// /// ------------------------------------------------------------
// class _NammaPointsRow extends StatelessWidget {
//   final int points;
//   const _NammaPointsRow({required this.points});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             AppColors.orange.withOpacity(0.14),
//             AppColors.pink.withOpacity(0.07),
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.orange.withOpacity(0.22), width: 1),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 36,
//             height: 36,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.orange.withOpacity(0.18),
//             ),
//             child: const Center(
//               child: Text('⭐', style: TextStyle(fontSize: 17)),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                         text: '$points ',
//                         style: const TextStyle(
//                           color: AppColors.orange,
//                           fontSize: 17,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                       const TextSpan(
//                         text: 'Namma Points',
//                         style: TextStyle(
//                           color: AppColors.textSecondary,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 const Text(
//                   'Earn more by hosting & attending',
//                   style: TextStyle(color: AppColors.textMuted, fontSize: 11),
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: () => HapticFeedback.lightImpact(),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColors.orange, AppColors.pink],
//                 ),
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.orange.withOpacity(0.30),
//                     blurRadius: 8,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: const Text(
//                 'Redeem',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 11,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _InterestChips extends StatelessWidget {
//   final List<String> interests;
//   const _InterestChips({required this.interests});

//   @override
//   Widget build(BuildContext context) {
//     if (interests.isEmpty) return const SizedBox.shrink();
//     return SizedBox(
//       height: 32,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         physics: const BouncingScrollPhysics(),
//         itemCount: interests.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 8),
//         itemBuilder: (_, i) => Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: AppColors.bgCardLight,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: AppColors.glassBorder, width: 1),
//           ),
//           child: Text(
//             interests[i],
//             style: const TextStyle(
//               color: AppColors.textSecondary,
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ActionButtons extends StatelessWidget {
//   final ProfileController controller;
//   const _ActionButtons({required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _GlassButton(
//             icon: Icons.waving_hand_rounded,
//             label: 'Your Nammay',
//             onTap: () {},
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _GlassButton(
//             icon: Icons.calendar_today_rounded,
//             label: 'My Events',
//             onTap: () {},
//           ),
//         ),
//         const SizedBox(width: 10),
//         GestureDetector(
//           onTap: () => HapticFeedback.lightImpact(),
//           child: Container(
//             width: 50,
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             decoration: BoxDecoration(
//               color: AppColors.glass,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: AppColors.glassBorder, width: 1),
//             ),
//             child: const Center(
//               child: Icon(
//                 Icons.qr_code_rounded,
//                 color: AppColors.textSecondary,
//                 size: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _GlassButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback onTap;
//   const _GlassButton({
//     required this.icon,
//     required this.label,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         HapticFeedback.lightImpact();
//         onTap();
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
//         decoration: BoxDecoration(
//           color: AppColors.glass,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: AppColors.glassBorder, width: 1),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: AppColors.textSecondary, size: 15),
//             const SizedBox(width: 7),
//             Flexible(
//               child: Text(
//                 label,
//                 style: const TextStyle(
//                   color: AppColors.textSecondary,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ActivitiesSection extends StatelessWidget {
//   final ProfileModel profile;
//   const _ActivitiesSection({required this.profile});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _SectionHeader(title: 'Your Activities'),
//         const SizedBox(height: 12),
//         Row(
//           children: [
//             Expanded(
//               child: _ActivityCard(
//                 value: 50,
//                 label: 'Attended',
//                 sublabel: 'Events',
//                 emoji: '🔶',
//                 accentColor: AppColors.orange,
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: _ActivityCard(
//                 value: 5,
//                 label: 'Hosted',
//                 sublabel: 'Events',
//                 emoji: '🟣',
//                 accentColor: AppColors.purple,
//               ),
//             ),
//             const SizedBox(width: 10),
//             const Expanded(
//               child: _ActivityCard(
//                 value: 9,
//                 label: 'Tonight',
//                 sublabel: 'Invites',
//                 emoji: '🔴',
//                 accentColor: AppColors.pink,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _ActivityCard extends StatelessWidget {
//   final int value;
//   final String label;
//   final String sublabel;
//   final String emoji;
//   final Color accentColor;

//   const _ActivityCard({
//     required this.value,
//     required this.label,
//     required this.sublabel,
//     required this.emoji,
//     required this.accentColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 110,
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
//       decoration: BoxDecoration(
//         color: AppColors.bgCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: accentColor.withOpacity(0.16), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: accentColor.withOpacity(0.07),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             '$value',
//             style: TextStyle(
//               color: accentColor,
//               fontSize: 28,
//               fontWeight: FontWeight.w800,
//               height: 1,
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Text(emoji, style: const TextStyle(fontSize: 9)),
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       label,
//                       style: const TextStyle(
//                         color: AppColors.textPrimary,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                 ],
//               ),
//               Text(
//                 sublabel,
//                 style: const TextStyle(
//                   color: AppColors.textMuted,
//                   fontSize: 10,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _RatingRow extends StatelessWidget {
//   final double rating;
//   const _RatingRow({required this.rating});

//   @override
//   Widget build(BuildContext context) {
//     final filled = rating.floor();
//     final hasHalf = (rating - filled) >= 0.5;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       decoration: BoxDecoration(
//         color: AppColors.bgCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.glassBorder, width: 1),
//       ),
//       child: Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Community Rating',
//                 style: TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               Row(
//                 children: [
//                   ...List.generate(5, (i) {
//                     if (i < filled) {
//                       return const Icon(
//                         Icons.star_rounded,
//                         color: Color(0xFFFFBB33),
//                         size: 18,
//                       );
//                     } else if (i == filled && hasHalf) {
//                       return const Icon(
//                         Icons.star_half_rounded,
//                         color: Color(0xFFFFBB33),
//                         size: 18,
//                       );
//                     }
//                     return const Icon(
//                       Icons.star_outline_rounded,
//                       color: AppColors.textMuted,
//                       size: 18,
//                     );
//                   }),
//                   const SizedBox(width: 6),
//                   Text(
//                     rating.toStringAsFixed(1),
//                     style: const TextStyle(
//                       color: Color(0xFFFFBB33),
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             decoration: BoxDecoration(
//               color: const Color(0xFFFFBB33).withOpacity(0.12),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: const Color(0xFFFFBB33).withOpacity(0.3),
//                 width: 1,
//               ),
//             ),
//             child: const Text(
//               'Trusted Member',
//               style: TextStyle(
//                 color: Color(0xFFFFBB33),
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _BadgesSection extends StatelessWidget {
//   final ProfileModel profile;
//   const _BadgesSection({required this.profile});

//   static const _badges = [
//     _BadgeData(
//       label: 'Ootonind Party',
//       sublabel: 'Private Invites',
//       emoji: '🎊',
//       gradient: [Color(0xFF7B5FE4), Color(0xFFE84393)],
//       imagePlaceholder: Color(0xFF2D1B69),
//     ),
//     _BadgeData(
//       label: 'Exclusive Rooftop',
//       sublabel: 'Prist Invites',
//       emoji: '🔥',
//       gradient: [Color(0xFFFF6B35), Color(0xFFE84393)],
//       imagePlaceholder: Color(0xFF3B1A0A),
//     ),
//     _BadgeData(
//       label: 'Night Owl',
//       sublabel: 'Late Night Events',
//       emoji: '🦉',
//       gradient: [Color(0xFF3B82F6), Color(0xFF7B5FE4)],
//       imagePlaceholder: Color(0xFF0A1A3B),
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const _SectionHeader(title: 'My Badges'),
//             GestureDetector(
//               onTap: () {},
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 7,
//                 ),
//                 decoration: BoxDecoration(
//                   color: AppColors.bgCard,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: AppColors.glassBorder, width: 1),
//                 ),
//                 child: const Text(
//                   'Edit Profile',
//                   style: TextStyle(
//                     color: AppColors.textSecondary,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         SizedBox(
//           height: 165,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: _badges.length,
//             separatorBuilder: (_, __) => const SizedBox(width: 12),
//             itemBuilder: (_, i) => _BadgeCard(badge: _badges[i]),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _BadgeData {
//   final String label;
//   final String sublabel;
//   final String emoji;
//   final List<Color> gradient;
//   final Color imagePlaceholder;

//   const _BadgeData({
//     required this.label,
//     required this.sublabel,
//     required this.emoji,
//     required this.gradient,
//     required this.imagePlaceholder,
//   });
// }

// class _BadgeCard extends StatelessWidget {
//   final _BadgeData badge;
//   const _BadgeCard({required this.badge});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 155,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: badge.gradient.first.withOpacity(0.26),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: badge.gradient.first.withOpacity(0.14),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     badge.imagePlaceholder,
//                     badge.imagePlaceholder.withOpacity(0.5),
//                   ],
//                 ),
//               ),
//               child: Center(
//                 child: Text(badge.emoji, style: const TextStyle(fontSize: 46)),
//               ),
//             ),
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black.withOpacity(0.88),
//                     ],
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(3),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(colors: badge.gradient),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: const Icon(
//                             Icons.local_fire_department_rounded,
//                             color: Colors.white,
//                             size: 10,
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Expanded(
//                           child: Text(
//                             badge.label,
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 11,
//                               fontWeight: FontWeight.w700,
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       badge.sublabel,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.55),
//                         fontSize: 10,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _SocialLinksSection extends StatelessWidget {
//   final ProfileModel profile;
//   const _SocialLinksSection({required this.profile});

//   @override
//   Widget build(BuildContext context) {
//     final hasInstagram = profile.instaId?.isNotEmpty ?? false;
//     final hasLinkedin = profile.linkedin?.isNotEmpty ?? false;
//     if (!hasInstagram && !hasLinkedin) return const SizedBox.shrink();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _SectionHeader(title: 'Social'),
//         const SizedBox(height: 12),
//         Container(
//           decoration: BoxDecoration(
//             color: AppColors.bgCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: AppColors.glassBorder, width: 1),
//           ),
//           child: Column(
//             children: [
//               if (hasInstagram)
//                 _SocialTile(
//                   icon: Icons.camera_alt_rounded,
//                   platform: 'Instagram',
//                   handle: profile.instaId!,
//                   color: const Color(0xFFE84393),
//                 ),
//               if (hasInstagram && hasLinkedin)
//                 Divider(
//                   height: 1,
//                   color: AppColors.divider,
//                   indent: 52,
//                   endIndent: 16,
//                 ),
//               if (hasLinkedin)
//                 _SocialTile(
//                   icon: Icons.work_rounded,
//                   platform: 'LinkedIn',
//                   handle: profile.linkedin!,
//                   color: AppColors.blue,
//                 ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _SocialTile extends StatelessWidget {
//   final IconData icon;
//   final String platform;
//   final String handle;
//   final Color color;
//   const _SocialTile({
//     required this.icon,
//     required this.platform,
//     required this.handle,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => HapticFeedback.lightImpact(),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: color, size: 18),
//             ),
//             const SizedBox(width: 12),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   platform,
//                   style: const TextStyle(
//                     color: AppColors.textMuted,
//                     fontSize: 11,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 Text(
//                   handle,
//                   style: const TextStyle(
//                     color: AppColors.textPrimary,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             const Icon(
//               Icons.arrow_forward_ios_rounded,
//               color: AppColors.textMuted,
//               size: 14,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _AccountSection extends StatelessWidget {
//   final ProfileController controller;
//   const _AccountSection({required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _SectionHeader(title: 'Account'),
//         const SizedBox(height: 12),
//         Container(
//           decoration: BoxDecoration(
//             color: AppColors.bgCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: AppColors.glassBorder, width: 1),
//           ),
//           child: Column(
//             children: [
//               Obx(
//                 () => _SettingsTile(
//                   icon: Icons.shield_rounded,
//                   label: 'Aadhaar Verification',
//                   color: AppColors.green,
//                   trailing: controller.isAadhaarVerified
//                       ? Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 3,
//                           ),
//                           decoration: BoxDecoration(
//                             color: AppColors.green.withOpacity(0.15),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: const Text(
//                             'Verified',
//                             style: TextStyle(
//                               color: AppColors.green,
//                               fontSize: 10,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         )
//                       : const Text(
//                           'Verify',
//                           style: TextStyle(
//                             color: AppColors.orange,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                   onTap: controller.startAadhaarVerification,
//                 ),
//               ),
//               Divider(
//                 height: 1,
//                 color: AppColors.divider,
//                 indent: 52,
//                 endIndent: 16,
//               ),
//               _SettingsTile(
//                 icon: Icons.delete_outline_rounded,
//                 label: 'Clear Local Data',
//                 color: AppColors.textMuted,
//                 onTap: controller.clearLocalProfile,
//               ),
//               Divider(
//                 height: 1,
//                 color: AppColors.divider,
//                 indent: 52,
//                 endIndent: 16,
//               ),
//               _SettingsTile(
//                 icon: Icons.logout_rounded,
//                 label: 'Sign Out',
//                 color: AppColors.pink,
//                 onTap: () => _confirmSignOut(context),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   void _confirmSignOut(BuildContext context) {
//     Get.dialog(
//       AlertDialog(
//         backgroundColor: AppColors.bgCard,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//         title: const Text(
//           'Sign out?',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         content: const Text(
//           "You'll need to sign in again to access your account.",
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text(
//               'Cancel',
//               style: TextStyle(color: AppColors.textMuted),
//             ),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.back();
//               // TODO: Auth signout
//             },
//             child: const Text(
//               'Sign Out',
//               style: TextStyle(
//                 color: AppColors.pink,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SettingsTile extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   final VoidCallback onTap;
//   final Widget? trailing;

//   const _SettingsTile({
//     required this.icon,
//     required this.label,
//     required this.color,
//     required this.onTap,
//     this.trailing,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         HapticFeedback.lightImpact();
//         onTap();
//       },
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.13),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: color, size: 18),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: AppColors.textPrimary,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const Spacer(),
//             trailing ??
//                 const Icon(
//                   Icons.arrow_forward_ios_rounded,
//                   color: AppColors.textMuted,
//                   size: 14,
//                 ),
//           ],
//         ),
//       ),
//     );
//   }
// }
