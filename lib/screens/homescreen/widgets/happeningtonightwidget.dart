import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

// ── Data model ────────────────────────────────────────────────────────────────
class EventCardData {
  final String title;
  final String imageUrl;
  final String location;
  final String time;
  final String? distance;
  final int interestedCount;
  final EventBadge? badge;
  final bool isPrivate;

  const EventCardData({
    required this.title,
    required this.imageUrl,
    required this.location,
    required this.time,
    this.distance,
    required this.interestedCount,
    this.badge,
    this.isPrivate = false,
  });
}

enum EventBadge { hot, newEvent, limitedSeats }

// ── Main widget function ──────────────────────────────────────────────────────
Widget happeningTonight({
  required List<EventCardData> events,
  VoidCallback? onSeeAll,
  ValueChanged<EventCardData>? onEventTap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      // Section header
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Text(
              'Happening Tonight',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(width: 6),
            const Text('🔥', style: TextStyle(fontSize: 16)),
            const Spacer(),
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'See all',
                    style: TextStyle(
                      color: AppColors.orange,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.chevron_right_rounded,
                      color: AppColors.orange, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 12),

      // Horizontal scrolling event cards
      SizedBox(
        height: 220,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: events.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _eventCard(
              event: events[index],
              onTap: () => onEventTap?.call(events[index]),
            ),
          ),
        ),
      ),
    ],
  );
}

// ── Single event card ─────────────────────────────────────────────────────────
Widget _eventCard({
  required EventCardData event,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: event.badge == EventBadge.limitedSeats
              ? const Color(0xFFFFD700)
              : AppColors.glassBorder,
          width: event.badge == EventBadge.limitedSeats ? 1.5 : 1.0,
        ),
        // boxShadow: [
        //   if (event.badge == EventBadge.limitedSeats) ...[
        //     BoxShadow(
        //       color: const Color(0xFFFFD700).withOpacity(0.45),
        //       blurRadius: 16,
        //       spreadRadius: 1,
        //       offset: const Offset(0, 0),
        //     ),
        //     BoxShadow(
        //       color: const Color(0xFFFFD700).withOpacity(0.20),
        //       blurRadius: 32,
        //       spreadRadius: 4,
        //       offset: const Offset(0, 0),
        //     ),
        //   ],
          // BoxShadow(
          //   color: Colors.black.withOpacity(0.35),
          //   blurRadius: 12,
          //   offset: const Offset(0, 4),
          // ),
        // ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // ── Background image ──────────────────────────────────────────────
          Positioned.fill(
            child: Image.network(
              event.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.bgCardLight),
              loadingBuilder: (_, child, progress) =>
                  progress == null ? child : Container(color: AppColors.bgCardLight),
            ),
          ),

          // ── Dark gradient overlay (bottom) ────────────────────────────────
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.55),
                    Colors.black.withOpacity(0.90),
                  ],
                  stops: const [0.35, 0.65, 1.0],
                ),
              ),
            ),
          ),

          // ── Badge (HOT / NEW / Limited Seats) ────────────────────────────
          if (event.badge != null)
            Positioned(
              top: 10,
              left: 10,
              child: _badgeWidget(event.badge!),
            ),

          // ── Bottom content ────────────────────────────────────────────────
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  event.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 3),

                // Location
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded,
                        color: AppColors.textSecondary, size: 11),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(
                        event.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 3),

                // Time + distance
                Row(
                  children: [
                    Text(
                      event.time,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (event.distance != null) ...[
                      const SizedBox(width: 6),
                      Text(
                        event.distance!,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                    if (event.isPrivate) ...[
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.glass,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppColors.glassBorder),
                        ),
                        child: const Text(
                          'Private',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 6),

                // Interested button / count
                event.isPrivate
                    ? _interestedButton(showCount: false)
                    : Row(
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 11)),
                          const SizedBox(width: 4),
                          Text(
                            '${event.interestedCount} Interested',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _badgeWidget(EventBadge badge) {
  switch (badge) {
    case EventBadge.hot:
      return _badge(label: 'HOT', gradient: const LinearGradient(
        colors: [AppColors.orange, AppColors.pink],
      ));
    case EventBadge.newEvent:
      return _badge(label: 'NEW', gradient: const LinearGradient(
        colors: [AppColors.purple, AppColors.blue],
      ));
    case EventBadge.limitedSeats:
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1400),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFFFD700), width: 1.0),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD700).withOpacity(0.55),
              blurRadius: 8,
              spreadRadius: 0,
            ),
          ],
        ),
        child: const Text(
          'Limited Seats',
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      );
  }
}

Widget _badge({required String label, required LinearGradient gradient}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 9,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
  );
}

Widget _interestedButton({bool showCount = true}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      gradient: AppColors.primaryGradient,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: AppColors.orange.withOpacity(0.35),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Text('🔥', style: TextStyle(fontSize: 10)),
        SizedBox(width: 4),
        Text(
          'Interested',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}