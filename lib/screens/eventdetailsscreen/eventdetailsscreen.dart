import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ── AppColors (as provided) ───────────────────────────────────────────────────
class AppColors {
  static const Color bg = Color(0xFF0A0E27);
  static const Color bgCard = Color(0xFF151A3A);
  static const Color bgCardLight = Color(0xFF1E2452);
  static const Color glass = Color(0x661A1F40);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color divider = Color(0x1AFFFFFF);
  static const Color orange = Color(0xFFFF6B35);
  static const Color orangeLight = Color(0xFFFF8C42);
  static const Color pink = Color(0xFFE84393);
  static const Color purple = Color(0xFF7B5FE4);
  static const Color blue = Color(0xFF3B82F6);
  static const Color green = Color(0xFF10B981);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8C1EC);
  static const Color textMuted = Color(0xFF7C86B2);
  static const Color glowOrange = Color(0x33FF6B35);
  static const Color glowPurple = Color(0x337B5FE4);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [orange, pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0A0E27), Color(0xFF0D1235)],
  );
}

// ── Data Models ───────────────────────────────────────────────────────────────
enum EventBadge { hot, newEvent, limitedSeats }

class EventDetailData {
  final String title;
  final String imageUrl;
  final String location;
  final String fullAddress;
  final String date;
  final String time;
  final String? endTime;
  final String? distance;
  final int interestedCount;
  final int goingCount;
  final EventBadge? badge;
  final bool isPrivate;
  final bool isFree;
  final String? price;
  final String hostName;
  final String hostImageUrl;
  final bool isHostVerified;
  final String description;
  final List<String> tags;
  final List<AttendeePreview> attendees;
  final int? matchPercent;

  const EventDetailData({
    required this.title,
    required this.imageUrl,
    required this.location,
    required this.fullAddress,
    required this.date,
    required this.time,
    this.endTime,
    this.distance,
    required this.interestedCount,
    required this.goingCount,
    this.badge,
    this.isPrivate = false,
    this.isFree = false,
    this.price,
    required this.hostName,
    required this.hostImageUrl,
    this.isHostVerified = false,
    required this.description,
    required this.tags,
    required this.attendees,
    this.matchPercent,
  });
}

class AttendeePreview {
  final String name;
  final String avatarUrl;
  const AttendeePreview({required this.name, required this.avatarUrl});
}

// ── Entry Point ───────────────────────────────────────────────────────────────
void main() {
  runApp(const _PreviewApp());
}

class _PreviewApp extends StatelessWidget {
  const _PreviewApp();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: EventDetailScreen(
        event: const EventDetailData(
          title: 'Karaoke Night',
          imageUrl:
              'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=800',
          location: 'Social Junction',
          fullAddress: '12, 100 Feet Road, Indiranagar, Bengaluru - 560038',
          date: 'Tonight, Fri Mar 22',
          time: '7:00 PM',
          endTime: '11:00 PM',
          distance: '3.2 km away',
          interestedCount: 92,
          goingCount: 38,
          badge: EventBadge.hot,
          isFree: true,
          hostName: 'Rohan Mehta',
          hostImageUrl: 'https://i.pravatar.cc/150?img=11',
          isHostVerified: true,
          description:
              'The most iconic karaoke night in Indiranagar is back! Come belt out your favourite songs, make new friends, and vibe with the crowd. Surprise performers, drink specials, and a DJ to keep you dancing between sets. Open to all skill levels — whether you\'re a shower-singer or a stage veteran, tonight is your night.',
          tags: ['Music', 'Nightlife', 'Social', 'Free Entry'],
          matchPercent: 94,
          attendees: [
            AttendeePreview(
                name: 'Priya', avatarUrl: 'https://i.pravatar.cc/150?img=44'),
            AttendeePreview(
                name: 'Dev', avatarUrl: 'https://i.pravatar.cc/150?img=33'),
            AttendeePreview(
                name: 'Aisha', avatarUrl: 'https://i.pravatar.cc/150?img=5'),
            AttendeePreview(
                name: 'Karan', avatarUrl: 'https://i.pravatar.cc/150?img=9'),
            AttendeePreview(
                name: 'Nisha', avatarUrl: 'https://i.pravatar.cc/150?img=15'),
          ],
        ),
      ),
    );
  }
}

// ── Main Screen ───────────────────────────────────────────────────────────────
class EventDetailScreen extends StatefulWidget {
  final EventDetailData event;
  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late Animation<double> _pulse;
  late Animation<double> _fadeIn;

  bool _isInterested = false;
  bool _isGoing = false;
  final ScrollController _scrollController = ScrollController();
  double _heroOpacity = 1.0;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      setState(() {
        _heroOpacity = (1.0 - offset / 220).clamp(0.0, 1.0);
      });
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _fadeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: Stack(
          children: [
            // Background gradient layers
            _buildBackground(size),

            // Scrollable content
            FadeTransition(
              opacity: _fadeIn,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Hero image sliver
                  SliverToBoxAdapter(
                    child: _buildHeroSection(event, size),
                  ),

                  // Content body
                  SliverToBoxAdapter(
                    child: _buildContentBody(event),
                  ),

                  // Bottom spacer for CTA
                  const SliverToBoxAdapter(child: SizedBox(height: 110)),
                ],
              ),
            ),

            // Top nav bar (back + share)
            _buildTopNav(),

            // Bottom CTA bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _buildBottomCTA(event),
            ),
          ],
        ),
      ),
    );
  }

  // ── Background ──────────────────────────────────────────────────────────────
  Widget _buildBackground(Size size) {
    return Stack(children: [
      Container(
          decoration: const BoxDecoration(gradient: AppColors.bgGradient)),
      Positioned(
        top: -60,
        left: 0,
        right: 0,
        child: AnimatedBuilder(
          animation: _pulse,
          builder: (_, __) => Container(
            height: size.height * 0.45,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.0, -0.3),
                radius: 0.85,
                colors: [
                  AppColors.purple.withOpacity(0.15 + 0.07 * _pulse.value),
                  AppColors.blue.withOpacity(0.06 + 0.03 * _pulse.value),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),
      Positioned(
        bottom: -40,
        right: -60,
        child: AnimatedBuilder(
          animation: _pulse,
          builder: (_, __) => Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.orange.withOpacity(0.18 - 0.05 * _pulse.value),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),
      Positioned.fill(child: CustomPaint(painter: _GridPainter())),
    ]);
  }

  // ── Hero Section ────────────────────────────────────────────────────────────
  Widget _buildHeroSection(EventDetailData event, Size size) {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          // Hero Image
          Positioned.fill(
            child: Image.network(
              event.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.bgCardLight),
            ),
          ),

          // Gradient overlay
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.bg.withOpacity(0.3),
                    AppColors.bg.withOpacity(0.6),
                    AppColors.bg.withOpacity(0.95),
                  ],
                  stops: const [0.0, 0.6, 1.0],
                ),
              ),
            ),
          ),

          // Badge
          if (event.badge != null)
            Positioned(
              top: 70,
              left: 20,
              child: _badgeWidget(event.badge!),
            ),

          // Match percent chip
          if (event.matchPercent != null)
            Positioned(
              top: 70,
              right: 20,
              child: _matchChip(event.matchPercent!),
            ),

          // Title area at bottom of hero
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (event.isPrivate)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _glassChip('🔒 Private Event'),
                  ),
                Text(
                  event.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded,
                        color: AppColors.orange, size: 13),
                    const SizedBox(width: 3),
                    Text(
                      event.location,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (event.distance != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        event.distance!,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Content Body ────────────────────────────────────────────────────────────
  Widget _buildContentBody(EventDetailData event) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          // Stat row
          _buildStatRow(event),

          const SizedBox(height: 20),
          _divider(),
          const SizedBox(height: 20),

          // Date & time card
          _buildDateTimeCard(event),

          const SizedBox(height: 16),

          // Location card
          _buildLocationCard(event),

          const SizedBox(height: 20),
          _divider(),
          const SizedBox(height: 20),

          // Host
          _buildHostRow(event),

          const SizedBox(height: 20),
          _divider(),
          const SizedBox(height: 20),

          // Description
          _buildDescription(event),

          const SizedBox(height: 20),

          // Tags
          _buildTags(event),

          const SizedBox(height: 20),
          _divider(),
          const SizedBox(height: 20),

          // Attendees
          _buildAttendees(event),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ── Stat Row ─────────────────────────────────────────────────────────────────
  Widget _buildStatRow(EventDetailData event) {
    return Row(
      children: [
        _statItem('🔥', '${event.interestedCount}', 'Interested'),
        const SizedBox(width: 12),
        _statItem('✅', '${event.goingCount}', 'Going'),
        const Spacer(),
        // Free / Paid chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: event.isFree
                ? LinearGradient(
                    colors: [
                      AppColors.green.withOpacity(0.2),
                      AppColors.green.withOpacity(0.1),
                    ],
                  )
                : LinearGradient(
                    colors: [
                      AppColors.orange.withOpacity(0.2),
                      AppColors.pink.withOpacity(0.1),
                    ],
                  ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: event.isFree
                  ? AppColors.green.withOpacity(0.4)
                  : AppColors.orange.withOpacity(0.4),
              width: 1.0,
            ),
          ),
          child: Text(
            event.isFree ? 'Free Entry' : (event.price ?? 'Paid'),
            style: TextStyle(
              color: event.isFree ? AppColors.green : AppColors.orange,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statItem(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 5),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // ── Date & Time Card ─────────────────────────────────────────────────────────
  Widget _buildDateTimeCard(EventDetailData event) {
    return _glassCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.purple, AppColors.blue],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.calendar_today_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.date,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  event.endTime != null
                      ? '${event.time} – ${event.endTime}'
                      : event.time,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.purple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.purple.withOpacity(0.4)),
              ),
              child: const Text(
                'Add to Cal',
                style: TextStyle(
                  color: AppColors.purple,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Location Card ────────────────────────────────────────────────────────────
  Widget _buildLocationCard(EventDetailData event) {
    return _glassCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.orange, AppColors.pink],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.location_on_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.location,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  event.fullAddress,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.orange, AppColors.pink],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Maps',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Host Row ─────────────────────────────────────────────────────────────────
  Widget _buildHostRow(EventDetailData event) {
    return Row(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: NetworkImage(event.hostImageUrl),
            ),
            if (event.isHostVerified)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.blue,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: AppColors.bg, width: 1.5),
                  ),
                  child: const Icon(Icons.check,
                      color: Colors.white, size: 8),
                ),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hosted by',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                event.hostName,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.glass,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: const Text(
              'View Profile',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Description ──────────────────────────────────────────────────────────────
  Widget _buildDescription(EventDetailData event) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About this event',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          event.description,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.65,
          ),
        ),
      ],
    );
  }

  // ── Tags ─────────────────────────────────────────────────────────────────────
  Widget _buildTags(EventDetailData event) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: event.tags.map((tag) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.bgCardLight,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Text(
            '#$tag',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Attendees ─────────────────────────────────────────────────────────────────
  Widget _buildAttendees(EventDetailData event) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Who\'s going',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              '${event.goingCount} attending',
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            // Overlapping avatars
            SizedBox(
              width: (event.attendees.length > 5 ? 5 : event.attendees.length) *
                      26.0 +
                  18,
              height: 40,
              child: Stack(
                children: List.generate(
                    event.attendees.length > 5 ? 5 : event.attendees.length,
                    (i) => Positioned(
                          left: i * 26.0,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: AppColors.bg, width: 2),
                            ),
                            child: CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage(
                                  event.attendees[i].avatarUrl),
                            ),
                          ),
                        )),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${event.attendees.first.name} and ${event.goingCount - 1} others are going',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Top Nav ───────────────────────────────────────────────────────────────────
  Widget _buildTopNav() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 8,
          left: 16,
          right: 16,
          bottom: 12,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.bg.withOpacity(0.85 * _heroOpacity + 0.1),
              Colors.transparent,
            ],
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.glass,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.glassBorder),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textPrimary, size: 16),
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.glass,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.glassBorder),
                ),
                child: const Icon(Icons.share_rounded,
                    color: AppColors.textPrimary, size: 16),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.glass,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.glassBorder),
                ),
                child: const Icon(Icons.bookmark_border_rounded,
                    color: AppColors.textPrimary, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom CTA ────────────────────────────────────────────────────────────────
  Widget _buildBottomCTA(EventDetailData event) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, MediaQuery.of(context).padding.bottom + 14),
      decoration: BoxDecoration(
        color: AppColors.bg.withOpacity(0.97),
        border:
            Border(top: BorderSide(color: AppColors.glassBorder, width: 0.5)),
      ),
      child: Row(
        children: [
          // Interested toggle
          GestureDetector(
            onTap: () => setState(() => _isInterested = !_isInterested),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
              decoration: BoxDecoration(
                color: _isInterested
                    ? AppColors.orange.withOpacity(0.15)
                    : AppColors.glass,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _isInterested
                      ? AppColors.orange.withOpacity(0.6)
                      : AppColors.glassBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_isInterested ? '🔥' : '🤍',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 6),
                  Text(
                    _isInterested ? 'Interested' : 'Interested?',
                    style: TextStyle(
                      color: _isInterested
                          ? AppColors.orange
                          : AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 10),

          // RSVP / Going button
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isGoing = !_isGoing),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  gradient: _isGoing
                      ? const LinearGradient(
                          colors: [AppColors.green, Color(0xFF059669)],
                        )
                      : AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: (_isGoing ? AppColors.green : AppColors.orange)
                          .withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_isGoing ? '✅' : '🎟️',
                          style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 8),
                      Text(
                        _isGoing ? 'You\'re Going!' : 'RSVP Now',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────────
  Widget _glassCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: child,
    );
  }

  Widget _glassChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(height: 0.5, color: AppColors.divider);
  }

  Widget _matchChip(int percent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.purple, AppColors.blue],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome_rounded,
              color: Colors.white, size: 11),
          const SizedBox(width: 4),
          Text(
            '$percent% match',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Badge Widget ──────────────────────────────────────────────────────────────
Widget _badgeWidget(EventBadge badge) {
  switch (badge) {
    case EventBadge.hot:
      return _badge(
          label: 'HOT 🔥',
          gradient: const LinearGradient(
              colors: [AppColors.orange, AppColors.pink]));
    case EventBadge.newEvent:
      return _badge(
          label: 'NEW ✨',
          gradient: const LinearGradient(
              colors: [AppColors.purple, AppColors.blue]));
    case EventBadge.limitedSeats:
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1400),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFFFD700), width: 1.0),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD700).withOpacity(0.45),
              blurRadius: 8,
            ),
          ],
        ),
        child: const Text(
          '⚡ Limited Seats',
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      );
  }
}

Widget _badge(
    {required String label, required LinearGradient gradient}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: gradient.colors.first.withOpacity(0.4),
          blurRadius: 10,
        ),
      ],
    ),
    child: Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
  );
}

// ── Grid Painter ──────────────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFFB0B8D8).withOpacity(0.035)
      ..strokeWidth = 0.5;
    const spacing = 28.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
    final dotPaint = Paint()
      ..color = const Color(0xFFB0B8D8).withOpacity(0.08);
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 0.7, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}