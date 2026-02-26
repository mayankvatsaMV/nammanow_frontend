import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

// ── Data model ────────────────────────────────────────────────────────────────
class NearbyEventData {
  final String title;
  final String imageUrl;
  final String location;
  final String time;
  final String distance;
  final bool isFree;
  final int? matchPercent;
  final bool isInterested; // <-- new

  const NearbyEventData({
    required this.title,
    required this.imageUrl,
    required this.location,
    required this.time,
    required this.distance,
    this.isFree = false,
    this.matchPercent,
    this.isInterested = false,
  });
}

// ── Widget function ───────────────────────────────────────────────────────────
Widget publicEventsNearby({
  required List<NearbyEventData> events,
  VoidCallback? onSeeAll,
  ValueChanged<NearbyEventData>? onEventTap,
  ValueChanged<NearbyEventData>? onInterested,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      // ── Section header ────────────────────────────────────────────────
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Text(
              'Public Events Nearby',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('See all',
                      style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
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

      // ── Horizontal scroll, 2 cards per column ────────────────────────
      SizedBox(
        height: 110 * 2 + 10 + 2,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: (events.length / 2).ceil(),
          itemBuilder: (context, colIndex) {
            final topIndex = colIndex * 2;
            final bottomIndex = topIndex + 1;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: SizedBox(
                width: 280,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _nearbyEventRow(
                      event: events[topIndex],
                      onTap: () => onEventTap?.call(events[topIndex]),
                      onInterested: () => onInterested?.call(events[topIndex]),
                    ),
                    const SizedBox(height: 10),
                    if (bottomIndex < events.length)
                      _nearbyEventRow(
                        event: events[bottomIndex],
                        onTap: () => onEventTap?.call(events[bottomIndex]),
                        onInterested: () =>
                            onInterested?.call(events[bottomIndex]),
                      )
                    else
                      const SizedBox(height: 110),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}

// ── Single row card ───────────────────────────────────────────────────────────
Widget _nearbyEventRow({
  required NearbyEventData event,
  required VoidCallback onTap,
  required VoidCallback onInterested,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 110,
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      clipBehavior: Clip.hardEdge,
      child: Row(
        children: [
          // ── Thumbnail ──────────────────────────────────────────────────
          SizedBox(
            width: 90,
            height: 110,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  event.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppColors.bgCardLight),
                  loadingBuilder: (_, child, progress) => progress == null
                      ? child
                      : Container(color: AppColors.bgCardLight),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.transparent,
                          AppColors.glass.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Info + actions ─────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Title + FREE badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          event.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (event.isFree) ...[
                        const SizedBox(width: 6),
                        _freeBadge(),
                      ],
                    ],
                  ),

                  // Location
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded,
                          color: AppColors.textMuted, size: 11),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          event.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Time / distance
                  Text(
                    '${event.time}  ·  ${event.distance}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // Bottom row: match badge (left) + interested button (right)
                  Row(
                    children: [
                      // Match badge — full text, shown only if present
                      if (event.matchPercent != null)
                        Expanded(child: _matchBadge(event.matchPercent!))
                      else
                        const Spacer(),

                      const SizedBox(width: 8),

                      // Interested / Join button
                      _interestedButton(
                        isInterested: event.isInterested,
                        onTap: onInterested,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// ── Interested / Join toggle button ──────────────────────────────────────────
Widget _interestedButton({
  required bool isInterested,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        // Interested: filled gradient. Not yet: outlined ghost
        gradient: isInterested ? AppColors.primaryGradient : null,
        color: isInterested ? null : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isInterested ? Colors.transparent : AppColors.orange,
          width: 1.2,
        ),
        boxShadow: isInterested
            ? [
                BoxShadow(
                  color: AppColors.orange.withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isInterested ? '🔥' : '＋',
            style: const TextStyle(fontSize: 10),
          ),
          const SizedBox(width: 4),
          Text(
            isInterested ? 'Interested' : 'Join',
            style: TextStyle(
              color: isInterested ? Colors.white : AppColors.orange,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

// ── FREE badge ────────────────────────────────────────────────────────────────
Widget _freeBadge() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(
      color: AppColors.green.withOpacity(0.15),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: AppColors.green.withOpacity(0.5)),
    ),
    child: const Text(
      'FREE',
      style: TextStyle(
        color: AppColors.green,
        fontSize: 9,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
  );
}

// ── Match % badge ─────────────────────────────────────────────────────────────
Widget _matchBadge(int percent) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: AppColors.purple.withOpacity(0.15),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: AppColors.purple.withOpacity(0.4)),
    ),
    child: Center(
      child: Text(
        '💜 $percent% Match ',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: AppColors.purple,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}