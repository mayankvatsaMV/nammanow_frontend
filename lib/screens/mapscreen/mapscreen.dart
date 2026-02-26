// // import 'package:flutter/material.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:latlong2/latlong.dart';
// // import 'package:geolocator/geolocator.dart';

// // class OpenStreetMapScreen extends StatefulWidget {
// //   const OpenStreetMapScreen({super.key});

// //   @override
// //   State<OpenStreetMapScreen> createState() => _OpenStreetMapScreenState();
// // }

// // class _OpenStreetMapScreenState extends State<OpenStreetMapScreen> {
// //   LatLng? currentLocation;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _getLocation();
// //   }

// //   Future<void> _getLocation() async {
// //     await Geolocator.requestPermission();
// //     final position = await Geolocator.getCurrentPosition();
// //     setState(() {
// //       currentLocation = LatLng(position.latitude, position.longitude);
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (currentLocation == null) {
// //       return const Scaffold(body: Center(child: CircularProgressIndicator()));
// //     }

// //     return Scaffold(
// //       body: FlutterMap(
// //         options: MapOptions(initialCenter: currentLocation!, initialZoom: 15),
// //         children: [
// //           TileLayer(
// //             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
// //           ),
// //           MarkerLayer(
// //             markers: [
// //               Marker(
// //   point: currentLocation!,
// //   width: 70,
// //   height: 70,
// //   child: Column(
// //     children: [
// //       Container(
// //         padding: const EdgeInsets.all(4),
// //         decoration: BoxDecoration(
// //           shape: BoxShape.circle,
// //           border: Border.all(color: Colors.white, width: 3),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.2),
// //               blurRadius: 6,
// //             ),
// //           ],
// //         ),
// //         child: const CircleAvatar(
// //           radius: 20,
// //           backgroundColor: Colors.blue,
// //           child: Icon(Icons.person, color: Colors.white),
// //         ),
// //       ),
// //       const SizedBox(height: 2),
// //       Container(
// //         width: 6,
// //         height: 6,
// //         decoration: const BoxDecoration(
// //           color: Colors.blue,
// //           shape: BoxShape.circle,
// //         ),
// //       )
// //     ],
// //   ),
// // ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:nammawave/themes/apptheme.dart';

// class AdvancedMapScreen extends StatefulWidget {
//   const AdvancedMapScreen({super.key});

//   @override
//   State<AdvancedMapScreen> createState() => _AdvancedMapScreenState();
// }

// class _AdvancedMapScreenState extends State<AdvancedMapScreen>
//     with TickerProviderStateMixin {
//   LatLng? currentLocation;
//   int? _selectedEventIndex;

//   late AnimationController _pulseController;
//   late Animation<double> _pulseAnimation;
//   late AnimationController _cardSlideController;
//   late Animation<Offset> _cardSlideAnimation;

//   final MapController _mapController = MapController();

//   final List<Map<String, dynamic>> events = [
//     {
//       "title": "Karaoke Night",
//       "location": "Social Junction",
//       "time": "7:00 PM",
//       "category": "🎵 Music",
//       "interested": 92,
//       "distance": "1.2 km",
//       "isFree": false,
//       "imageUrl":
//           "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400",
//       "latlng": LatLng(12.9716, 77.5946),
//     },
//     {
//       "title": "Startup Mixer",
//       "location": "Indiranagar",
//       "time": "8:30 PM",
//       "category": "💼 Tech",
//       "interested": 158,
//       "distance": "2.4 km",
//       "isFree": true,
//       "imageUrl":
//           "https://images.unsplash.com/photo-1556761175-4b46a572b786?w=400",
//       "latlng": LatLng(12.9728, 77.5975),
//     },
//     {
//       "title": "House Party",
//       "location": "Koramangala",
//       "time": "9:00 PM",
//       "category": "🔥 Party",
//       "interested": 44,
//       "distance": "3.1 km",
//       "isFree": false,
//       "imageUrl":
//           "https://images.unsplash.com/photo-1529543544282-ea669407fca3?w=400",
//       "latlng": LatLng(12.9695, 77.5910),
//     },
//     {
//       "title": "Open Mic Night",
//       "location": "Urban Grind Coffee",
//       "time": "6:30 PM",
//       "category": "🎤 Comedy",
//       "interested": 67,
//       "distance": "0.8 km",
//       "isFree": true,
//       "imageUrl":
//           "https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400",
//       "latlng": LatLng(12.9702, 77.5960),
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _getLocation();

//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat();

//     _pulseAnimation =
//         Tween<double>(begin: 40, end: 90).animate(_pulseController);

//     _cardSlideController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );

//     _cardSlideAnimation = Tween<Offset>(
//       begin: const Offset(0, 1),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _cardSlideController,
//       curve: Curves.easeOut,
//     ));
//   }

//   Future<void> _getLocation() async {
//     await Geolocator.requestPermission();
//     final position = await Geolocator.getCurrentPosition();
//     setState(() {
//       currentLocation = LatLng(position.latitude, position.longitude);
//     });
//   }

//   @override
//   void dispose() {
//     _pulseController.dispose();
//     _cardSlideController.dispose();
//     super.dispose();
//   }

//   // Tap event highlight card → fly to location
//   void _onHighlightTap(int index) {
//     setState(() => _selectedEventIndex = index);
//     _mapController.move(
//       events[index]["latlng"] as LatLng,
//       16.5,
//     );
//   }

//   // Tap map pin → open full bottom sheet
//   void _showEventSheet(Map<String, dynamic> event) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (_) => _EventBottomSheet(event: event),
//     );
//   }

//   // Select event on map tap
//   void _onMarkerTap(int index) {
//     setState(() => _selectedEventIndex = index);
//     _cardSlideController.forward(from: 0);
//     _showEventSheet(events[index]);
//   }

//   void _deselectEvent() {
//     setState(() => _selectedEventIndex = null);
//     _cardSlideController.reverse();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (currentLocation == null) {
//       return Scaffold(
//         backgroundColor: AppColors.bg,
//         body: const Center(
//           child: CircularProgressIndicator(color: AppColors.orange),
//         ),
//       );
//     }

//     return Scaffold(
//       body: GestureDetector(
//         onTap: _deselectEvent,
//         child: Stack(
//           children: [
//             // ── Map ────────────────────────────────────────────────────────
//             FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: currentLocation!,
//                 initialZoom: 15,
//                 onTap: (_, __) => _deselectEvent(),
//               ),
//               children: [
//                 // Dark tile layer
//                 TileLayer(
//                   urlTemplate:
//                       "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   userAgentPackageName: 'com.nammawave.app',
//                 ),

//                 // Heatmap circles
//                 CircleLayer(
//                   circles: events.asMap().entries.map((e) {
//                     final isSelected = _selectedEventIndex == e.key;
//                     return CircleMarker(
//                       point: e.value["latlng"] as LatLng,
//                       radius: isSelected ? 140 : 100,
//                       useRadiusInMeter: true,
//                       color: AppColors.orange
//                           .withOpacity(isSelected ? 0.25 : 0.12),
//                       borderColor: AppColors.orange
//                           .withOpacity(isSelected ? 0.8 : 0.3),
//                       borderStrokeWidth: isSelected ? 2 : 1,
//                     );
//                   }).toList(),
//                 ),

//                 // Event markers
//                 MarkerLayer(
//                   markers: [
//                     ...events.asMap().entries.map((e) {
//                       final i = e.key;
//                       final event = e.value;
//                       final isSelected = _selectedEventIndex == i;

//                       return Marker(
//                         point: event["latlng"] as LatLng,
//                         width: isSelected ? 140 : 110,
//                         height: 50,
//                         child: GestureDetector(
//                           onTap: () => _onMarkerTap(i),
//                           child: AnimatedContainer(
//                             duration: const Duration(milliseconds: 200),
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 6),
//                             decoration: BoxDecoration(
//                               gradient: isSelected
//                                   ? AppColors.primaryGradient
//                                   : null,
//                               color: isSelected
//                                   ? null
//                                   : AppColors.bgCard
//                                       .withOpacity(0.95),
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 color: isSelected
//                                     ? Colors.transparent
//                                     : AppColors.orange.withOpacity(0.6),
//                                 width: 1.5,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.orange.withOpacity(
//                                       isSelected ? 0.5 : 0.2),
//                                   blurRadius: isSelected ? 16 : 8,
//                                 ),
//                               ],
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 const Icon(Icons.location_on,
//                                     color: AppColors.orange, size: 14),
//                                 const SizedBox(width: 4),
//                                 Flexible(
//                                   child: Text(
//                                     event["title"] as String,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       color: isSelected
//                                           ? Colors.white
//                                           : AppColors.textPrimary,
//                                       fontSize: 11,
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     }),

//                     // Animated user marker
//                     Marker(
//                       point: currentLocation!,
//                       width: 120,
//                       height: 120,
//                       child: AnimatedBuilder(
//                         animation: _pulseAnimation,
//                         builder: (context, child) {
//                           return Stack(
//                             alignment: Alignment.center,
//                             children: [
//                               Container(
//                                 width: _pulseAnimation.value,
//                                 height: _pulseAnimation.value,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: AppColors.blue.withOpacity(0.15),
//                                 ),
//                               ),
//                               Container(
//                                 width: 40,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: AppColors.blue,
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color:
//                                           AppColors.blue.withOpacity(0.5),
//                                       blurRadius: 12,
//                                     ),
//                                   ],
//                                 ),
//                                 child: const Icon(Icons.person_rounded,
//                                     color: Colors.white, size: 20),
//                               ),
//                             ],
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),

//             // ── Top: event highlight cards (horizontal scroll) ─────────────
//             Positioned(
//               top: MediaQuery.of(context).padding.top + 12,
//               left: 0,
//               right: 0,
//               child: SizedBox(
//                 height: 72,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   physics: const BouncingScrollPhysics(),
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   itemCount: events.length,
//                   itemBuilder: (context, index) {
//                     final event = events[index];
//                     final isSelected = _selectedEventIndex == index;

//                     return GestureDetector(
//                       onTap: () => _onHighlightTap(index),
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 200),
//                         margin: const EdgeInsets.only(right: 10),
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 12, vertical: 8),
//                         decoration: BoxDecoration(
//                           gradient: isSelected
//                               ? AppColors.primaryGradient
//                               : null,
//                           color: isSelected
//                               ? null
//                               : AppColors.bgCard.withOpacity(0.95),
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(
//                             color: isSelected
//                                 ? Colors.transparent
//                                 : AppColors.glassBorder,
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.3),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             // Title
//                             Text(
//                               event["title"] as String,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                             const SizedBox(height: 3),
//                             // Time + distance
//                             Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Text(
//                                   event["time"] as String,
//                                   style: TextStyle(
//                                     color: isSelected
//                                         ? Colors.white70
//                                         : AppColors.textMuted,
//                                     fontSize: 10,
//                                   ),
//                                 ),
//                                 Text(
//                                   '  ·  ${event["distance"]}',
//                                   style: TextStyle(
//                                     color: isSelected
//                                         ? Colors.white70
//                                         : AppColors.textMuted,
//                                     fontSize: 10,
//                                   ),
//                                 ),
//                                 if (event["isFree"] == true) ...[
//                                   const SizedBox(width: 6),
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 5, vertical: 1),
//                                     decoration: BoxDecoration(
//                                       color: isSelected
//                                           ? Colors.white24
//                                           : AppColors.green
//                                               .withOpacity(0.2),
//                                       borderRadius:
//                                           BorderRadius.circular(4),
//                                     ),
//                                     child: Text(
//                                       'FREE',
//                                       style: TextStyle(
//                                         color: isSelected
//                                             ? Colors.white
//                                             : AppColors.green,
//                                         fontSize: 8,
//                                         fontWeight: FontWeight.w700,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),

//             // ── Bottom right: recenter button ──────────────────────────────
//             Positioned(
//               bottom: 30,
//               right: 16,
//               child: GestureDetector(
//                 onTap: () => _mapController.move(currentLocation!, 15),
//                 child: Container(
//                   width: 50,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     color: AppColors.bgCard.withOpacity(0.95),
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.glassBorder),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.3),
//                         blurRadius: 8,
//                       ),
//                     ],
//                   ),
//                   child: const Icon(Icons.my_location_rounded,
//                       color: AppColors.blue, size: 20),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ── Full event bottom sheet ───────────────────────────────────────────────────
// class _EventBottomSheet extends StatelessWidget {
//   final Map<String, dynamic> event;
//   const _EventBottomSheet({required this.event});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: AppColors.bgCard,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Handle
//           const SizedBox(height: 12),
//           Center(
//             child: Container(
//               width: 36,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: AppColors.glassBorder,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),
//           const SizedBox(height: 4),

//           // Event image
//           ClipRRect(
//             borderRadius:
//                 const BorderRadius.vertical(top: Radius.circular(24)),
//             child: SizedBox(
//               height: 180,
//               width: double.infinity,
//               child: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Image.network(
//                     event["imageUrl"] as String,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) =>
//                         Container(color: AppColors.bgCardLight),
//                   ),
//                   // Gradient overlay
//                   DecoratedBox(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           AppColors.bgCard.withOpacity(0.9),
//                         ],
//                         stops: const [0.5, 1.0],
//                       ),
//                     ),
//                   ),
//                   // Category badge
//                   Positioned(
//                     top: 12,
//                     left: 12,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 4),
//                       decoration: BoxDecoration(
//                         gradient: AppColors.primaryGradient,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         event["category"] as String,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 11,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   ),
//                   // FREE badge
//                   if (event["isFree"] == true)
//                     Positioned(
//                       top: 12,
//                       right: 12,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: AppColors.green.withOpacity(0.15),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                               color: AppColors.green.withOpacity(0.6)),
//                         ),
//                         child: const Text(
//                           'FREE',
//                           style: TextStyle(
//                             color: AppColors.green,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // Info
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title
//                 Text(
//                   event["title"] as String,
//                   style: const TextStyle(
//                     color: AppColors.textPrimary,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 10),

//                 // Info rows
//                 _infoRow(Icons.location_on_rounded,
//                     event["location"] as String),
//                 const SizedBox(height: 6),
//                 _infoRow(Icons.access_time_rounded,
//                     event["time"] as String),
//                 const SizedBox(height: 6),
//                 _infoRow(Icons.near_me_rounded,
//                     event["distance"] as String),
//                 const SizedBox(height: 6),
//                 _infoRow(Icons.local_fire_department_rounded,
//                     '${event["interested"]} Interested'),

//                 const SizedBox(height: 20),

//                 // Action buttons
//                 Row(
//                   children: [
//                     Expanded(
//                       child: GestureDetector(
//                         onTap: () => Navigator.pop(context),
//                         child: Container(
//                           padding:
//                               const EdgeInsets.symmetric(vertical: 14),
//                           decoration: BoxDecoration(
//                             gradient: AppColors.primaryGradient,
//                             borderRadius: BorderRadius.circular(24),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.orange.withOpacity(0.4),
//                                 blurRadius: 12,
//                                 offset: const Offset(0, 4),
//                               ),
//                             ],
//                           ),
//                           child: const Center(
//                             child: Text(
//                               '🔥  Interested',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Container(
//                       width: 50,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         color: AppColors.glass,
//                         borderRadius: BorderRadius.circular(24),
//                         border:
//                             Border.all(color: AppColors.glassBorder),
//                       ),
//                       child: const Icon(Icons.share_rounded,
//                           color: AppColors.textSecondary, size: 20),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 8),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _infoRow(IconData icon, String text) {
//     return Row(
//       children: [
//         Icon(icon, color: AppColors.textMuted, size: 14),
//         const SizedBox(width: 8),
//         Text(
//           text,
//           style: const TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: 13,
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  DESIGN SYSTEM
// ─────────────────────────────────────────────────────────────────────────────

class AppColors {
  static const Color bg = Color(0xFF0A0A0F);
  static const Color bgCard = Color(0xFF111118);
  static const Color bgCardLight = Color(0xFF1A1A26);
  static const Color bgSheet = Color(0xFF13131C);

  static const Color orange = Color(0xFFF97316);
  static const Color orangeLight = Color(0xFFFF9A47);
  static const Color blue = Color(0xFF3B82F6);
  static const Color green = Color(0xFF4ADE80);
  static const Color pink = Color(0xFFEC4899);
  static const Color purple = Color(0xFF9333EA);
  static const Color indigo = Color(0xFF6366F1);
  static const Color yellow = Color(0xFFF59E0B);

  static const Color textPrimary = Color(0xFFF1F1F5);
  static const Color textSecondary = Color(0xFF9999AA);
  static const Color textMuted = Color(0xFF555566);

  static const Color glassBorder = Color(0xFF2A2A38);
  static const Color glass = Color(0x1AFFFFFF);

  static LinearGradient get primaryGradient => const LinearGradient(
        colors: [Color(0xFFF97316), Color(0xFFEA580C)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get privateBadgeGradient => const LinearGradient(
        colors: [Color(0xFFEC4899), Color(0xFF9333EA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static Color categoryColor(String cat) {
    switch (cat) {
      case 'Music':
        return orange;
      case 'Tech':
        return blue;
      case 'Party':
        return pink;
      case 'Comedy':
        return green;
      case 'Rave':
        return indigo;
      case 'Fitness':
        return yellow;
      default:
        return orange;
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  DATA MODEL
// ─────────────────────────────────────────────────────────────────────────────

class EventModel {
  final int id;
  final String title;
  final String location;
  final String address; // hidden until RSVP approved for private
  final String time;
  final String date;
  final String category;
  final String emoji;
  final int interested;
  final int going;
  final String distance;
  final bool isFree;
  final String price;
  final bool isPrivate;
  final bool requiresApproval;
  final bool hostVerified;
  final String host;
  final String hostAvatar;
  final List<String> tags;
  final LatLng latlng;
  final List<Color> gradientColors;
  final int maxGuests;
  final String? inviteCode;

  const EventModel({
    required this.id,
    required this.title,
    required this.location,
    required this.address,
    required this.time,
    required this.date,
    required this.category,
    required this.emoji,
    required this.interested,
    required this.going,
    required this.distance,
    required this.isFree,
    required this.price,
    required this.isPrivate,
    required this.requiresApproval,
    required this.hostVerified,
    required this.host,
    required this.hostAvatar,
    required this.tags,
    required this.latlng,
    required this.gradientColors,
    required this.maxGuests,
    this.inviteCode,
  });
}

final List<EventModel> demoEvents = [
  EventModel(
    id: 1,
    title: "Karaoke Night",
    location: "Social Junction, Koramangala",
    address: "12A, 5th Block, Koramangala, Bengaluru – 560095",
    time: "7:00 PM",
    date: "Tonight",
    category: "Music",
    emoji: "🎵",
    interested: 92,
    going: 34,
    distance: "1.2 km",
    isFree: false,
    price: "₹299",
    isPrivate: false,
    requiresApproval: false,
    hostVerified: true,
    host: "Arjun Kapoor",
    hostAvatar: "AK",
    tags: ["Live Music", "Drinks", "18+"],
    latlng: LatLng(12.9736, 77.5946),
    gradientColors: [Color(0xFFF97316), Color(0xFFEA580C)],
    maxGuests: 150,
  ),
  EventModel(
    id: 2,
    title: "Startup Mixer",
    location: "91springboard, Indiranagar",
    address: "3rd Floor, Leela Galleria, 23 Airport Rd, Indiranagar",
    time: "8:30 PM",
    date: "Tonight",
    category: "Tech",
    emoji: "💼",
    interested: 158,
    going: 67,
    distance: "2.4 km",
    isFree: true,
    price: "Free",
    isPrivate: false,
    requiresApproval: false,
    hostVerified: true,
    host: "BLR Founders",
    hostAvatar: "BF",
    tags: ["Networking", "Investors", "Founders"],
    latlng: LatLng(12.9758, 77.6410),
    gradientColors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
    maxGuests: 200,
  ),
  EventModel(
    id: 3,
    title: "Rooftop House Party",
    location: "HSR Layout Sector 2",
    address: "🔒 Address revealed after host approval",
    time: "9:00 PM",
    date: "Tonight",
    category: "Party",
    emoji: "🔥",
    interested: 44,
    going: 18,
    distance: "3.1 km",
    isFree: false,
    price: "Invite Only",
    isPrivate: true,
    requiresApproval: true,
    hostVerified: false,
    host: "Riya & Priya",
    hostAvatar: "RP",
    tags: ["Rooftop", "Friends Only", "Vibes"],
    latlng: LatLng(12.9122, 77.6406),
    gradientColors: [Color(0xFFEC4899), Color(0xFF9333EA)],
    maxGuests: 30,
    inviteCode: "ROOFTOP24",
  ),
  EventModel(
    id: 4,
    title: "Open Mic Night",
    location: "Matteo Coffea, Church Street",
    address: "60, Church St, Shanthala Nagar, Ashok Nagar, Bengaluru",
    time: "6:30 PM",
    date: "Tonight",
    category: "Comedy",
    emoji: "🎤",
    interested: 67,
    going: 29,
    distance: "0.8 km",
    isFree: true,
    price: "Free",
    isPrivate: false,
    requiresApproval: false,
    hostVerified: true,
    host: "BLR Comics",
    hostAvatar: "BC",
    tags: ["Comedy", "Open Mic", "Chill"],
    latlng: LatLng(12.9719, 77.6078),
    gradientColors: [Color(0xFF10B981), Color(0xFF059669)],
    maxGuests: 80,
  ),
  EventModel(
    id: 5,
    title: "Techno Underground",
    location: "Hidden Venue · Whitefield",
    address: "🔒 Address shared 1hr before event",
    time: "11:00 PM",
    date: "Tonight",
    category: "Rave",
    emoji: "⚡",
    interested: 203,
    going: 89,
    distance: "8.2 km",
    isFree: false,
    price: "₹599",
    isPrivate: true,
    requiresApproval: true,
    hostVerified: true,
    host: "BLKBOX Collective",
    hostAvatar: "BB",
    tags: ["Techno", "Rave", "21+"],
    latlng: LatLng(12.9698, 77.7499),
    gradientColors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
    maxGuests: 120,
    inviteCode: "BLKBOX99",
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
//  MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class AdvancedMapScreen extends StatefulWidget {
  const AdvancedMapScreen({super.key});

  @override
  State<AdvancedMapScreen> createState() => _AdvancedMapScreenState();
}

class _AdvancedMapScreenState extends State<AdvancedMapScreen>
    with TickerProviderStateMixin {
  LatLng? currentLocation;
  EventModel? _selectedEvent;
  String _activeFilter = "All";
  bool _liveNowOnly = false;
  final Set<int> _interestedEvents = {};
  final Set<int> _goingEvents = {};

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  final MapController _mapController = MapController();

  // Map is always showing Bangalore center for demo
  final LatLng _bangaloreCenter = LatLng(12.9716, 77.5946);

  final List<String> _filters = [
    "All",
    "Music",
    "Tech",
    "Party",
    "Comedy",
    "Rave",
    "Fitness"
  ];

  List<EventModel> get _filteredEvents {
    return demoEvents.where((e) {
      if (_activeFilter != "All" && e.category != _activeFilter) return false;
      if (_liveNowOnly && e.isPrivate) return false;
      return true;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _getLocation();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );

    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.elasticOut,
    );
    _fabController.forward();
  }

  Future<void> _getLocation() async {
    try {
      await Geolocator.requestPermission();
      final position = await Geolocator.getCurrentPosition();
      if (mounted) {
        setState(() {
          currentLocation = LatLng(position.latitude, position.longitude);
        });
      }
    } catch (_) {
      // fallback to Bangalore center for demo
      if (mounted) {
        setState(() {
          currentLocation = _bangaloreCenter;
        });
      }
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _fabController.dispose();
    super.dispose();
  }

  void _onMarkerTap(EventModel event) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedEvent = (_selectedEvent?.id == event.id) ? null : event;
    });
    if (_selectedEvent != null) {
      _mapController.move(event.latlng, 15.5);
    }
  }

  void _showEventSheet(EventModel event) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _EventBottomSheet(
        event: event,
        isInterested: _interestedEvents.contains(event.id),
        isGoing: _goingEvents.contains(event.id),
        onInterested: () {
          setState(() {
            _interestedEvents.contains(event.id)
                ? _interestedEvents.remove(event.id)
                : _interestedEvents.add(event.id);
          });
        },
        onGoing: () {
          setState(() {
            _goingEvents.contains(event.id)
                ? _goingEvents.remove(event.id)
                : _goingEvents.add(event.id);
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showCreateEventSheet() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _CreateEventSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (currentLocation == null) {
      return const Scaffold(
        backgroundColor: AppColors.bg,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: AppColors.orange),
              SizedBox(height: 16),
              Text(
                "Finding your vibe...",
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // ── MAP ──────────────────────────────────────────────────────────
          _buildMap(),

          // ── TOP: Status bar + header + filters ───────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // _buildTopBar(),
                SizedBox(height: 50,),
                _buildFilterBar(),
              ],
            ),
          ),

          // ── BOTTOM RIGHT: Controls ────────────────────────────────────────
          Positioned(
            bottom: 110,
            right: 16,
            child: Column(
              children: [
                _buildControlButton(
                  icon: Icons.my_location_rounded,
                  color: AppColors.blue,
                  onTap: () => _mapController.move(currentLocation!, 15),
                ),
                const SizedBox(height: 8),
                _buildControlButton(
                  icon: _liveNowOnly
                      ? Icons.wifi_rounded
                      : Icons.wifi_off_rounded,
                  color: _liveNowOnly ? AppColors.green : AppColors.textMuted,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _liveNowOnly = !_liveNowOnly);
                  },
                  tooltip: "Live Only",
                ),
              ],
            ),
          ),

          // ── SELECTED EVENT QUICK PEEK ────────────────────────────────────
          if (_selectedEvent != null)
            Positioned(
              bottom: 110,
              left: 16,
              right: 72,
              child: _buildQuickPeekCard(_selectedEvent!),
            ),

          // ── FAB: Create Event ─────────────────────────────────────────────
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: _buildCreateEventFab(),
          ),
        ],
      ),
    );
  }

  // ── MAP LAYER ──────────────────────────────────────────────────────────────

  Widget _buildMap() {
    return GestureDetector(
      onTap: () => setState(() => _selectedEvent = null),
      child: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: currentLocation!,
          initialZoom: 13,
          onTap: (_, __) => setState(() => _selectedEvent = null),
        ),
        children: [
          // Dark OSM tile layer
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.nammanow.app',
          ),

          // Heatmap circles
          CircleLayer(
            circles: _filteredEvents.map((event) {
              final isSelected = _selectedEvent?.id == event.id;
              final color = AppColors.categoryColor(event.category);
              return CircleMarker(
                point: event.latlng,
                radius: isSelected ? 200 : 120,
                useRadiusInMeter: true,
                color: color.withOpacity(isSelected ? 0.22 : 0.1),
                borderColor: color.withOpacity(isSelected ? 0.7 : 0.25),
                borderStrokeWidth: isSelected ? 2 : 1,
              );
            }).toList(),
          ),

          // Event pins
          MarkerLayer(
            markers: [
              // User location
              Marker(
                point: currentLocation!,
                width: 120,
                height: 120,
                child: _buildUserMarker(),
              ),
              // Event markers
              ..._filteredEvents.map((event) => Marker(
                    point: event.latlng,
                    width: (_selectedEvent?.id == event.id) ? 160 : 130,
                    height: 52,
                    child: GestureDetector(
                      onTap: () => _onMarkerTap(event),
                      child: _buildEventMarker(event),
                    ),
                  )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserMarker() {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, _) {
        final pulseSize = 40.0 + (_pulseAnimation.value * 50.0);
        return Stack(
          alignment: Alignment.center,
          children: [
            Opacity(
              opacity: (1.0 - _pulseAnimation.value).clamp(0.0, 1.0),
              child: Container(
                width: pulseSize,
                height: pulseSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blue.withOpacity(0.18),
                ),
              ),
            ),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blue,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blue.withOpacity(0.55),
                    blurRadius: 14,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.person_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            // "You" label
            Positioned(
              bottom: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "You",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildEventMarker(EventModel event) {
    final isSelected = _selectedEvent?.id == event.id;
    final color = AppColors.categoryColor(event.category);
    final isInterested = _interestedEvents.contains(event.id);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.identity()
        ..scale(isSelected ? 1.06 : 1.0)
        ..translate(0.0, isSelected ? -3.0 : 0.0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: isSelected
            ? LinearGradient(
                colors: event.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isSelected ? null : AppColors.bgCard.withOpacity(0.97),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isSelected ? Colors.transparent : color.withOpacity(0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(isSelected ? 0.55 : 0.2),
            blurRadius: isSelected ? 20 : 8,
            spreadRadius: isSelected ? 1 : 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (event.isPrivate)
            const Padding(
              padding: EdgeInsets.only(right: 4),
              child: Icon(Icons.lock_rounded,
                  color: AppColors.pink, size: 11),
            ),
          Text(event.emoji, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              event.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
          ),
          if (isInterested) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.local_fire_department_rounded,
              color: isSelected ? Colors.white70 : color,
              size: 10,
            ),
          ],
        ],
      ),
    );
  }

  // ── TOP BAR ────────────────────────────────────────────────────────────────

  Widget _buildTopBar() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bg,
            AppColors.bg.withOpacity(0.85),
            AppColors.bg.withOpacity(0.0),
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(context).padding.top + 8,
        16,
        8,
      ),
      child: Row(
        children: [
          // Logo + city
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppColors.primaryGradient.createShader(bounds),
                    child: const Text(
                      "NammaNow",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.orange.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: AppColors.orange.withOpacity(0.3)),
                    ),
                    child: const Text(
                      "BETA",
                      style: TextStyle(
                        color: AppColors.orange,
                        fontSize: 8,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.green,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.green.withOpacity(0.6),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    "Bangalore · Tonight 🌃",
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          // Notification bell
          _buildIconButton(
            child: Stack(
              children: [
                const Icon(Icons.notifications_rounded,
                    color: AppColors.textSecondary, size: 22),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.orange,
                    ),
                  ),
                ),
              ],
            ),
            onTap: () {},
          ),
          const SizedBox(width: 8),
          // Profile
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.orange.withOpacity(0.35),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  "V",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── FILTER BAR ─────────────────────────────────────────────────────────────

  Widget _buildFilterBar() {
    return Container(
      height: 38,
      margin: const EdgeInsets.only(bottom: 4),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        itemBuilder: (context, i) {
          final f = _filters[i];
          final isActive = _activeFilter == f;
          final color = f == "All"
              ? AppColors.orange
              : AppColors.categoryColor(f);

          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _activeFilter = f);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 8),
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                gradient: isActive
                    ? LinearGradient(
                        colors: [color, color.withOpacity(0.7)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isActive ? null : AppColors.bgCard.withOpacity(0.92),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isActive
                      ? Colors.transparent
                      : AppColors.glassBorder,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : [],
              ),
              child: Text(
                f,
                style: TextStyle(
                  color: isActive ? Colors.white : AppColors.textMuted,
                  fontSize: 11,
                  fontWeight:
                      isActive ? FontWeight.w800 : FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── QUICK PEEK CARD ────────────────────────────────────────────────────────

  Widget _buildQuickPeekCard(EventModel event) {
    final color = AppColors.categoryColor(event.category);

    return GestureDetector(
      onTap: () => _showEventSheet(event),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.bgCard.withOpacity(0.97),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 12,
            ),
          ],
        ),
        child: Row(
          children: [
            // Emoji icon
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: event.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(event.emoji,
                    style: const TextStyle(fontSize: 22)),
              ),
            ),
            const SizedBox(width: 10),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          event.title,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (event.isPrivate)
                        Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            gradient: AppColors.privateBadgeGradient,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            "🔒 PRIVATE",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    event.location,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        color: color,
                        size: 11,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        "${event.interested} interested",
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Text(
                        "  ·  ",
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        event.time,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: event.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Text(
                "View",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── CREATE EVENT FAB ───────────────────────────────────────────────────────

  Widget _buildCreateEventFab() {
    return ScaleTransition(
      scale: _fabAnimation,
      child: Center(
        child: GestureDetector(
          onTap: _showCreateEventSheet,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.orange.withOpacity(0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_circle_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  "Host an Event",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(width: 4),
                Text("🔥", style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── HELPERS ────────────────────────────────────────────────────────────────

  Widget _buildIconButton({required Widget child, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.bgCard.withOpacity(0.92),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.glassBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 8,
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    String? tooltip,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.bgCard.withOpacity(0.95),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.glassBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  EVENT BOTTOM SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _EventBottomSheet extends StatefulWidget {
  final EventModel event;
  final bool isInterested;
  final bool isGoing;
  final VoidCallback onInterested;
  final VoidCallback onGoing;

  const _EventBottomSheet({
    required this.event,
    required this.isInterested,
    required this.isGoing,
    required this.onInterested,
    required this.onGoing,
  });

  @override
  State<_EventBottomSheet> createState() => _EventBottomSheetState();
}

class _EventBottomSheetState extends State<_EventBottomSheet> {
  late bool _isInterested;
  late bool _isGoing;

  @override
  void initState() {
    super.initState();
    _isInterested = widget.isInterested;
    _isGoing = widget.isGoing;
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final color = AppColors.categoryColor(event.category);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgSheet,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 4),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.glassBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),

          // Hero banner
          _buildHeroBanner(event, color),

          // Content
          Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, bottomPad + 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title row
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    if (event.isPrivate)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: AppColors.privateBadgeGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lock_rounded,
                                color: Colors.white, size: 10),
                            SizedBox(width: 4),
                            Text(
                              "PRIVATE",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 4),

                // Tags
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: event.tags
                      .map((t) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: color.withOpacity(0.25)),
                            ),
                            child: Text(
                              t,
                              style: TextStyle(
                                color: color,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ))
                      .toList(),
                ),

                const SizedBox(height: 14),

                // Stats row
                _buildStatsRow(event, color),

                const SizedBox(height: 14),

                // Info rows
                _infoRow(Icons.location_on_rounded, event.location),
                const SizedBox(height: 8),
                _infoRow(Icons.home_work_rounded,
                    event.isPrivate && event.requiresApproval
                        ? "🔒 Address revealed after approval"
                        : event.address),
                const SizedBox(height: 8),
                _infoRow(Icons.access_time_rounded,
                    "${event.date} · ${event.time}"),
                const SizedBox(height: 8),
                _infoRow(Icons.near_me_rounded, event.distance),
                const SizedBox(height: 8),
                _infoRow(Icons.people_rounded,
                    "${event.going}/${event.maxGuests} Going"),

                const SizedBox(height: 14),

                // Host row
                _buildHostRow(event),

                // Safety notice for private events
                if (event.isPrivate) ...[
                  const SizedBox(height: 12),
                  _buildSafetyNotice(event),
                ],

                const SizedBox(height: 18),

                // Action buttons
                _buildActionButtons(event, color),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner(EventModel event, Color color) {
    return Container(
      height: 180,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: event.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Decorative background circles
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          // Emoji
          Center(
            child: Text(
              event.emoji,
              style: const TextStyle(fontSize: 60),
            ),
          ),
          // Category badge
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Text(
                "${event.emoji} ${event.category}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          // Price badge
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: event.isFree
                    ? AppColors.green.withOpacity(0.25)
                    : Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: event.isFree
                      ? AppColors.green.withOpacity(0.5)
                      : Colors.white.withOpacity(0.2),
                ),
              ),
              child: Text(
                event.price,
                style: TextStyle(
                  color: event.isFree ? AppColors.green : Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(EventModel event, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          _statItem(
            icon: Icons.local_fire_department_rounded,
            value: "${event.interested}",
            label: "Interested",
            color: AppColors.orange,
          ),
          _divider(),
          _statItem(
            icon: Icons.check_circle_rounded,
            value: "${event.going}",
            label: "Going",
            color: AppColors.green,
          ),
          _divider(),
          _statItem(
            icon: Icons.near_me_rounded,
            value: event.distance,
            label: "Away",
            color: color,
          ),
        ],
      ),
    );
  }

  Widget _statItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 36,
      color: AppColors.glassBorder,
    );
  }

  Widget _buildHostRow(EventModel event) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                event.hostAvatar,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      event.host,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (event.hostVerified) ...[
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.verified_rounded,
                        color: AppColors.blue,
                        size: 14,
                      ),
                    ],
                  ],
                ),
                const Text(
                  "Event Host",
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: AppColors.glassBorder),
              ),
            ),
            child: const Text(
              "Follow",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyNotice(EventModel event) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.pink.withOpacity(0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.pink.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_rounded, color: AppColors.pink, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              event.requiresApproval
                  ? "Host approval required · Full address shown after RSVP is accepted"
                  : "Private event · Invite-only access",
              style: const TextStyle(
                color: AppColors.pink,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(EventModel event, Color color) {
    return Row(
      children: [
        // Main CTA
        Expanded(
          child: GestureDetector(
            onTap: () {
              HapticFeedback.mediumImpact();
              setState(() => _isGoing = !_isGoing);
              widget.onGoing();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isGoing
                      ? [AppColors.green, const Color(0xFF059669)]
                      : event.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: (_isGoing ? AppColors.green : color)
                        .withOpacity(0.45),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  event.isPrivate
                      ? (_isGoing
                          ? "✅  Request Sent"
                          : "🔒  Request Invite")
                      : (_isGoing ? "✅  You're Going!" : "🔥  I'm Going"),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Interested
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _isInterested = !_isInterested);
            widget.onInterested();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: _isInterested
                  ? AppColors.orange.withOpacity(0.2)
                  : AppColors.bgCardLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isInterested
                    ? AppColors.orange.withOpacity(0.6)
                    : AppColors.glassBorder,
              ),
            ),
            child: Icon(
              _isInterested
                  ? Icons.local_fire_department_rounded
                  : Icons.local_fire_department_outlined,
              color: _isInterested
                  ? AppColors.orange
                  : AppColors.textSecondary,
              size: 22,
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Share
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.bgCardLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: const Icon(
              Icons.ios_share_rounded,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textMuted, size: 15),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  CREATE EVENT BOTTOM SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _CreateEventSheet extends StatefulWidget {
  const _CreateEventSheet();

  @override
  State<_CreateEventSheet> createState() => _CreateEventSheetState();
}

class _CreateEventSheetState extends State<_CreateEventSheet> {
  bool _isPrivate = false;
  bool _requiresApproval = false;
  bool _hideAddress = false;
  String _selectedCategory = "Party";
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _locationCtrl = TextEditingController();

  final List<Map<String, dynamic>> _categories = [
    {"label": "Party", "emoji": "🔥"},
    {"label": "Music", "emoji": "🎵"},
    {"label": "Tech", "emoji": "💼"},
    {"label": "Comedy", "emoji": "🎤"},
    {"label": "Rave", "emoji": "⚡"},
    {"label": "Fitness", "emoji": "💪"},
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgSheet,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPad + 20),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 16),
              child: Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.glassBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),

            // Header
            Row(
              children: [
                const Text(
                  "Host an Event",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(width: 8),
                const Text("🔥", style: TextStyle(fontSize: 20)),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              "Create your vibe and let the city know.",
              style: TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),

            const SizedBox(height: 20),

            // Visibility toggle
            _buildVisibilityToggle(),

            const SizedBox(height: 16),

            // Title field
            _buildTextField(
              controller: _titleCtrl,
              hint: "Event name e.g. Rooftop Sundowner",
              icon: Icons.event_rounded,
            ),

            const SizedBox(height: 10),

            // Location field
            _buildTextField(
              controller: _locationCtrl,
              hint: "Venue / Area e.g. Koramangala",
              icon: Icons.location_on_rounded,
            ),

            const SizedBox(height: 16),

            // Category selector
            const Text(
              "Category",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _buildCategoryPicker(),

            // Private options
            if (_isPrivate) ...[
              const SizedBox(height: 16),
              _buildPrivateOptions(),
            ],

            const SizedBox(height: 20),

            // Create button
            GestureDetector(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.pop(context);
                // TODO: handle event creation
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withOpacity(0.45),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Launch Event 🚀",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisibilityToggle() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          _visibilityOption(
            isSelected: !_isPrivate,
            icon: Icons.public_rounded,
            label: "Public",
            desc: "Visible to everyone",
            color: AppColors.green,
            onTap: () => setState(() => _isPrivate = false),
          ),
          _visibilityOption(
            isSelected: _isPrivate,
            icon: Icons.lock_rounded,
            label: "Private",
            desc: "Invite only",
            color: AppColors.pink,
            onTap: () => setState(() => _isPrivate = true),
          ),
        ],
      ),
    );
  }

  Widget _visibilityOption({
    required bool isSelected,
    required IconData icon,
    required String label,
    required String desc,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
                    colors: [color.withOpacity(0.2), color.withOpacity(0.08)],
                  )
                : null,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? color.withOpacity(0.4) : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Icon(icon,
                  color: isSelected ? color : AppColors.textMuted,
                  size: 18),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.textMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    desc,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: AppColors.textMuted, fontSize: 13),
        prefixIcon: Icon(icon, color: AppColors.textMuted, size: 18),
        filled: true,
        fillColor: AppColors.bgCardLight,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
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

  Widget _buildCategoryPicker() {
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: _categories.map((c) {
          final isSelected = _selectedCategory == c["label"];
          final color = AppColors.categoryColor(c["label"]!);
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _selectedCategory = c["label"]!);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withOpacity(0.2)
                    : AppColors.bgCardLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected
                      ? color.withOpacity(0.5)
                      : AppColors.glassBorder,
                ),
              ),
              child: Row(
                children: [
                  Text(c["emoji"]!,
                      style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    c["label"]!,
                    style: TextStyle(
                      color: isSelected ? color : AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPrivateOptions() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.pink.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.pink.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lock_rounded, color: AppColors.pink, size: 14),
              SizedBox(width: 6),
              Text(
                "Private Event Settings",
                style: TextStyle(
                  color: AppColors.pink,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildToggleRow(
            label: "Require host approval",
            desc: "Review each request before confirming",
            value: _requiresApproval,
            onChanged: (v) => setState(() => _requiresApproval = v),
          ),
          const SizedBox(height: 10),
          _buildToggleRow(
            label: "Hide exact address",
            desc: "Reveal full address after RSVP approved",
            value: _hideAddress,
            onChanged: (v) => setState(() => _hideAddress = v),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleRow({
    required String label,
    required String desc,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                desc,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.orange,
          activeTrackColor: AppColors.orange.withOpacity(0.3),
          inactiveThumbColor: AppColors.textMuted,
          inactiveTrackColor: AppColors.bgCardLight,
        ),
      ],
    );
  }
}