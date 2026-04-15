import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nammawave/common/searchbar.dart';
import 'package:nammawave/controller/locationcontroller.dart';
import 'package:nammawave/old/home/widgets/categorychip.dart';
import 'package:nammawave/old/home/widgets/nammaappbarwidget.dart';
import 'package:nammawave/screens/eventdetailsscreen/eventdetailsscreen.dart' hide EventBadge;
import 'package:nammawave/screens/homescreen/widgets/categorychip.dart';
import 'package:nammawave/screens/homescreen/widgets/happeningtonightwidget.dart';
import 'package:nammawave/screens/homescreen/widgets/homebottomsection.dart';
import 'package:nammawave/screens/homescreen/widgets/livenowwidget.dart';
import 'package:nammawave/screens/homescreen/widgets/publiceventsnearbuwidget.dart';
import 'package:nammawave/screens/homescreen/widgets/rsvpcard.dart';
import 'package:nammawave/screens/homescreen/widgets/socialfilterrow.dart';
import 'package:nammawave/screens/homescreen/widgets/suggestionstrip.dart';
import 'package:nammawave/themes/apptheme.dart' hide AppColors;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _orbitController;
  late Animation<double> _pulse;
  late Animation<double> _orbit;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _pulse = CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _orbit = _orbitController;
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationController = Get.find<LocationController>();
    final size = MediaQuery.of(context).size;
    const attendees = [
  AttendeePreview(
    name: "Rahul Sharma",
    avatarUrl: "https://randomuser.me/api/portraits/men/1.jpg",
  ),
  AttendeePreview(
    name: "Priya Singh",
    avatarUrl: "https://randomuser.me/api/portraits/women/2.jpg",
  ),
  AttendeePreview(
    name: "Amit Verma",
    avatarUrl: "https://randomuser.me/api/portraits/men/3.jpg",
  ),
];

    return Scaffold(
      body: Stack(
        children: [
          // ── 1. Base gradient (AppColors.bgGradient) ────────────────────────
          Container(
            decoration: const BoxDecoration(gradient: AppColors.bgGradient),
          ),

          // ── 2. Radial depth glow (center-top) ─────────────────────────────
          Positioned(
            top: -80,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) => Container(
                height: size.height * 0.55,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.2, -0.1),
                    radius: 0.9,
                    colors: [
                      AppColors.purple.withOpacity(0.18 + 0.08 * _pulse.value),
                      AppColors.blue.withOpacity(0.08 + 0.04 * _pulse.value),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── 3. Orange ember glow (bottom-left) ────────────────────────────
          Positioned(
            bottom: -40,
            left: -60,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) => Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.orange.withOpacity(0.22 - 0.06 * _pulse.value),
                      AppColors.pink.withOpacity(0.08),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── 4. Pink accent glow (bottom-right) ────────────────────────────
          Positioned(
            bottom: 40,
            right: -80,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) => Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.pink.withOpacity(0.14 + 0.06 * _pulse.value),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── 5. Grid pattern overlay ────────────────────────────────────────
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),

          // ── 6. Orbiting ring (large decorative) ───────────────────────────
          Positioned(
            top: size.height * 0.12,
            right: -size.width * 0.35,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, _) => Transform.rotate(
                angle: _orbit.value * 2 * math.pi,
                child: CustomPaint(
                  size: Size(size.width * 0.8, size.width * 0.8),
                  painter: _RingPainter(
                    color: AppColors.purple.withOpacity(0.12),
                    strokeWidth: 1.0,
                    dashCount: 32,
                  ),
                ),
              ),
            ),
          ),

          // ── 7. Counter-rotating ring ───────────────────────────────────────
          Positioned(
            bottom: size.height * 0.05,
            left: -size.width * 0.2,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, _) => Transform.rotate(
                angle: -_orbit.value * 2 * math.pi * 0.6,
                child: CustomPaint(
                  size: Size(size.width * 0.6, size.width * 0.6),
                  painter: _RingPainter(
                    color: AppColors.orange.withOpacity(0.10),
                    strokeWidth: 0.8,
                    dashCount: 24,
                  ),
                ),
              ),
            ),
          ),

          // ── 8. Floating city dots (bokeh) ──────────────────────────────────
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) =>
                  CustomPaint(painter: _BokehPainter(pulse: _pulse.value)),
            ),
          ),

          // ── 9. Crisp geometric accent lines ───────────────────────────────
          Positioned.fill(child: CustomPaint(painter: _AccentLinesPainter())),

          // ── 10. Top vignette (AppBar readability) ─────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 180,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.bg.withOpacity(0.9), Colors.transparent],
                ),
              ),
            ),
          ),

          // ── 11. Bottom vignette ────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 160,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [AppColors.bg.withOpacity(0.85), Colors.transparent],
                ),
              ),
            ),
          ),

          // ── Your content goes here ─────────────────────────────────────────
          //App Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NammaAppBar(locationName: locationController.city.value),
          ),

          Positioned.fill(
            top: 100,
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //Search Bar
                    GlassSearchBar(
                      hintText: "Search events, places...",
                      onChanged: (value) {
                        print("Searching: $value");
                      },
                      onTap: () {
                        print("Search tapped");
                      },
                      icon: Icons.search,
                    ),
                    SizedBox(height: 10),
                    // In HomeScreen's Column (you already have _pulseController there — reuse it or pass _orbit):
                    socialFilterRow(
                      context: context,
                      selectedDistance:
                          5, // swap with controller.distance.value later
                      selectedFilter:
                          'Trending', // swap with controller.filter.value later
                      users: const [
                        {
                          'name': 'Rohan',
                          'imageUrl': 'https://i.pravatar.cc/150?img=11',
                          'hasActivity': true,
                        },
                        {
                          'name': 'StartupHub',
                          'imageUrl': 'https://i.pravatar.cc/150?img=22',
                          'hasActivity': true,
                        },
                        {
                          'name': 'ClubX',
                          'imageUrl': 'https://i.pravatar.cc/150?img=33',
                          'hasActivity': false,
                        },
                        {
                          'name': 'HBAR',
                          'imageUrl': 'https://i.pravatar.cc/150?img=44',
                          'hasActivity': true,
                        },
                      ],
                      glowAnimation:
                          _pulse, // reuse the existing _pulse from HomeScreen
                      onDistanceTap: () {},
                      onFilterChanged: (v) {},
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        liveNowBanner(eventCount: 6, pulseAnimation: _pulse),
                      ],
                    ),
                    const SizedBox(height: 16),
                    happeningTonight(
                      onSeeAll: () {},
                      // From happeningTonight or publicEventsNearby:
                      onEventTap: (event) => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EventDetailScreen(
                            event: EventDetailData(
                              title: event.title,
                              imageUrl: event.imageUrl,
                              location: event.location,
                              fullAddress: event.location,
                              date: event.time,
                              time: '',
                              interestedCount: event.interestedCount,
                              goingCount: event.interestedCount,
                              hostName: '',
                              hostImageUrl: '',
                              description: '',
                              tags: ["Gym","Music","Dance"],
                              attendees: [...attendees],
                              // ... map your fields
                            ),
                          ),
                        ),
                      ),
                      events: [
                        EventCardData(
                          title: 'Karaoke Night',
                          imageUrl:
                              'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400',
                          location: 'Social Junction',
                          time: '7:00 PM',
                          interestedCount: 92,
                          badge: EventBadge.hot,
                        ),
                        EventCardData(
                          title: 'Startup Mixer',
                          imageUrl:
                              'https://images.unsplash.com/photo-1556761175-4b46a572b786?w=400',
                          location: 'Indiranagar',
                          time: '8:30 PM',
                          distance: '8.30 km',
                          interestedCount: 158,
                          badge: EventBadge.newEvent,
                        ),
                        EventCardData(
                          title: 'House Party',
                          imageUrl:
                              'https://images.unsplash.com/photo-1529543544282-ea669407fca3?w=400',
                          location: '',
                          time: '9:00 PM',
                          interestedCount: 0,
                          badge: EventBadge.limitedSeats,
                          isPrivate: true,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    categoryChips(
                      selectedCategory: 'Music',
                      onCategoryChanged: (cat) {},
                      //   categories: const [
                      //     CategoryChipData(label: 'Music', icon: '🎵'),
                      //     CategoryChipData(label: 'Tech', icon: '💻'),
                      //     CategoryChipData(label: 'Party', icon: '🎉'),
                      //     CategoryChipData(label: 'Sports', icon: '⚽'),
                      //     CategoryChipData(label: 'Food', icon: '🍕'),
                      //   ],
                    ),
                    const SizedBox(height: 20),
                    publicEventsNearby(
                      onSeeAll: () {},
                      onEventTap: (event) => print(event.title),
                      onInterested: (event) =>
                          print('Interested in ${event.title}'),
                      events: const [
                        NearbyEventData(
                          title: 'Outdoor EDM Party',
                          imageUrl:
                              'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400',
                          location: 'Social Junction',
                          time: '10:00 PM',
                          distance: '5.2 km',
                          isFree: true,
                        ),
                        NearbyEventData(
                          title: 'Open Mic Night',
                          imageUrl:
                              'https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400',
                          location: 'Urban Grind Coffee',
                          time: '6:30 PM',
                          distance: '1.8 km',
                          matchPercent: 86,
                        ),
                        NearbyEventData(
                          title: 'Jazz & Chill',
                          imageUrl:
                              'https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?w=400',
                          location: 'The Humming Tree',
                          time: '8:00 PM',
                          distance: '3.4 km',
                          isFree: true,
                        ),
                        NearbyEventData(
                          title: 'Startup Pitch Night',
                          imageUrl:
                              'https://images.unsplash.com/photo-1556761175-4b46a572b786?w=400',
                          location: 'WeWork Indiranagar',
                          time: '7:00 PM',
                          distance: '2.1 km',
                          matchPercent: 92,
                        ),
                        NearbyEventData(
                          title: 'Rooftop Yoga',
                          imageUrl:
                              'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400',
                          location: 'Sky Deck, Koramangala',
                          time: '6:00 AM',
                          distance: '4.7 km',
                          isFree: false,
                        ),
                        NearbyEventData(
                          title: 'Comedy Open Night',
                          imageUrl:
                              'https://images.unsplash.com/photo-1527224538127-2104bb71c51b?w=400',
                          location: 'Canvas Laugh Club',
                          time: '9:00 PM',
                          distance: '6.3 km',
                          matchPercent: 74,
                        ),
                      ],
                    ),
                    // After publicEventsNearby
                    const SizedBox(height: 16),
                    suggestionStrip(
                      temp: 24,
                      message: 'Perfect for outdoor events.',
                    ),

                    const SizedBox(height: 16),
                    const SizedBox(height: 16),
                    rsvpCard(
                      onRsvp: () {},
                      onTap: () {},
                      event: const RsvpEventData(
                        title: 'Exclusive Rooftop Party',
                        backgroundImageUrl:
                            'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=400',
                        hostName: 'Rohan',
                        hostImageUrl: 'https://i.pravatar.cc/150?img=11',
                        isHostVerified: true,
                        date: 'Sat, Feb 24',
                        time: '9:00 PM',
                        location: 'Sky Lounge, Indiranagar',
                        attendeeCount: 47,
                        isExclusive: true,
                        attendeeAvatars: [
                          'https://i.pravatar.cc/150?img=5',
                          'https://i.pravatar.cc/150?img=9',
                          'https://i.pravatar.cc/150?img=15',
                        ],
                      ),
                    ),
                    // const SizedBox(height: 100), // bottom nav breathing room
                    const SizedBox(height: 20),
                    friendsActivityCard(
                      onSeeAll: () {},
                      activities: const [
                        FriendActivityData(
                          name: 'Rohan',
                          avatarUrl: 'https://i.pravatar.cc/150?img=11',
                          action: 'is going to',
                          eventName: 'Karaoke Night',
                          timeAgo: '2m ago',
                        ),
                        FriendActivityData(
                          name: 'StartupHub',
                          avatarUrl: 'https://i.pravatar.cc/150?img=22',
                          action: 'is interested in',
                          eventName: 'Outdoor EDM Party',
                          timeAgo: '5m ago',
                        ),
                        FriendActivityData(
                          name: 'Priya',
                          avatarUrl: 'https://i.pravatar.cc/150?img=44',
                          action: 'just joined',
                          eventName: 'Open Mic Night',
                          timeAgo: '12m ago',
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    trendingStatsCard(
                      area: 'Bangalore',
                      topEventName: 'Karaoke Night @ Social Junction',
                      topEventCategory: '🎵 Music',
                      stats: const [
                        TrendingStatData(
                          icon: '🎉',
                          value: '47',
                          label: 'Events\ntoday',
                        ),
                        TrendingStatData(
                          icon: '👥',
                          value: '1.2k',
                          label: 'People\nout tonight',
                        ),
                        TrendingStatData(
                          icon: '📍',
                          value: '5km',
                          label: 'Nearest\nevent',
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    noMatchingEventsCard(
                      onHostEvent: () {},
                      onExpandSearch: () {},
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Subtle dot grid — city map feel
// ─────────────────────────────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFFB0B8D8).withOpacity(0.04)
      ..strokeWidth = 0.5;

    const spacing = 28.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Intersection dots — slightly brighter
    final dotPaint = Paint()..color = const Color(0xFFB0B8D8).withOpacity(0.10);
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 0.8, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Dashed ring — orbital decorative element
// ─────────────────────────────────────────────────────────────────────────────
class _RingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final int dashCount;

  _RingPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final dashAngle = math.pi / (dashCount * 1.5);

    for (int i = 0; i < dashCount; i++) {
      final startAngle = (2 * math.pi / dashCount) * i;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dashAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Bokeh dots — floating city lights, crisp with minimal blur
// ─────────────────────────────────────────────────────────────────────────────
class _BokehPainter extends CustomPainter {
  final double pulse;
  _BokehPainter({required this.pulse});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(42);
    final colors = [
      AppColors.orange,
      AppColors.pink,
      AppColors.purple,
      AppColors.blue,
      AppColors.orangeLight,
    ];

    for (int i = 0; i < 50; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final baseRadius = 0.8 + rng.nextDouble() * 1.8;
      final radius = baseRadius + (i.isEven ? 0.3 * pulse : 0.0);
      final color = colors[rng.nextInt(colors.length)];
      final opacity = 0.25 + rng.nextDouble() * 0.45;

      // Crisp dot (no blur)
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()..color = color.withOpacity(opacity),
      );

      // Tiny halo only on larger dots — very restrained blur
      if (baseRadius > 1.4) {
        canvas.drawCircle(
          Offset(x, y),
          radius * 2.2,
          Paint()
            ..color = color.withOpacity(0.06)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BokehPainter old) => old.pulse != pulse;
}

// ─────────────────────────────────────────────────────────────────────────────
// Crisp geometric accent lines — diagonal energy
// ─────────────────────────────────────────────────────────────────────────────
class _AccentLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Orange diagonals from bottom-left
    _drawLine(
      canvas,
      Offset(0, size.height * 0.75),
      Offset(size.width * 0.45, size.height * 0.3),
      AppColors.orange.withOpacity(0.14),
      1.0,
    );
    _drawLine(
      canvas,
      Offset(0, size.height * 0.85),
      Offset(size.width * 0.35, size.height * 0.5),
      AppColors.orange.withOpacity(0.07),
      0.6,
    );

    // Purple diagonals from top-right
    _drawLine(
      canvas,
      Offset(size.width, size.height * 0.2),
      Offset(size.width * 0.55, size.height * 0.65),
      AppColors.purple.withOpacity(0.14),
      1.0,
    );
    _drawLine(
      canvas,
      Offset(size.width, size.height * 0.1),
      Offset(size.width * 0.65, size.height * 0.45),
      AppColors.purple.withOpacity(0.07),
      0.6,
    );

    // Blue horizontal hairlines
    _drawLine(
      canvas,
      Offset(size.width * 0.06, size.height * 0.38),
      Offset(size.width * 0.38, size.height * 0.38),
      AppColors.blue.withOpacity(0.10),
      0.6,
    );
    _drawLine(
      canvas,
      Offset(size.width * 0.62, size.height * 0.62),
      Offset(size.width * 0.94, size.height * 0.62),
      AppColors.blue.withOpacity(0.10),
      0.6,
    );

    // Pink short accent
    _drawLine(
      canvas,
      Offset(size.width * 0.08, size.height * 0.55),
      Offset(size.width * 0.22, size.height * 0.55),
      AppColors.pink.withOpacity(0.12),
      0.7,
    );
  }

  void _drawLine(
    Canvas canvas,
    Offset p1,
    Offset p2,
    Color color,
    double width,
  ) {
    canvas.drawLine(
      p1,
      p2,
      Paint()
        ..color = color
        ..strokeWidth = width,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
