import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

// ── Data model ────────────────────────────────────────────────────────────────
class RsvpEventData {
  final String title;
  final String backgroundImageUrl;
  final String hostName;
  final String hostImageUrl;
  final bool isHostVerified;
  final String date;
  final String time;
  final String location;
  final int attendeeCount;
  final List<String> attendeeAvatars; // first 3 shown as overlap
  final bool isExclusive;

  const RsvpEventData({
    required this.title,
    required this.backgroundImageUrl,
    required this.hostName,
    required this.hostImageUrl,
    this.isHostVerified = false,
    required this.date,
    required this.time,
    required this.location,
    this.attendeeCount = 0,
    this.attendeeAvatars = const [],
    this.isExclusive = true,
  });
}

// ── Widget function ───────────────────────────────────────────────────────────
Widget rsvpCard({
  required RsvpEventData event,
  VoidCallback? onRsvp,
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.glassBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.pink.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // ── Full background image ───────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 160,
              child: Image.network(
                event.backgroundImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.purple, AppColors.pink],
                    ),
                  ),
                ),
                loadingBuilder: (_, child, progress) => progress == null
                    ? child
                    : Container(color: AppColors.bgCardLight),
              ),
            ),

            // ── Dark gradient overlay ───────────────────────────────────
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.25),
                      Colors.black.withOpacity(0.80),
                    ],
                    stops: const [0.2, 1.0],
                  ),
                ),
              ),
            ),

            // ── Content ─────────────────────────────────────────────────
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // ── Top row: Exclusive badge + host ──────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Exclusive badge
                        if (event.isExclusive)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.45),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: const Color(0xFFFFD700), width: 1),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('👑', style: TextStyle(fontSize: 10)),
                                SizedBox(width: 5),
                                Text(
                                  'Exclusive Invite',
                                  style: TextStyle(
                                    color: Color(0xFFFFD700),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Host pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Host avatar
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AppColors.orange, width: 1.5),
                                ),
                                child: ClipOval(
                                  child: Image.network(
                                    event.hostImageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                        color: AppColors.bgCardLight),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'by ${event.hostName}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (event.isHostVerified) ...[
                                const SizedBox(width: 4),
                                Container(
                                  width: 13,
                                  height: 13,
                                  decoration: const BoxDecoration(
                                    color: AppColors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.check_rounded,
                                      color: Colors.white, size: 8),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),

                    // ── Bottom: title + details + attendees + RSVP ───────
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          event.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Date · Time · Location
                        Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                color: AppColors.textSecondary, size: 11),
                            const SizedBox(width: 4),
                            Text(
                              '${event.date}  ·  ${event.time}',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.location_on_rounded,
                                color: AppColors.textSecondary, size: 11),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                event.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Attendee avatars + count + RSVP button
                        Row(
                          children: [
                            // Overlapping avatars
                            if (event.attendeeAvatars.isNotEmpty)
                              _attendeeStack(event.attendeeAvatars),

                            if (event.attendeeCount > 0) ...[
                              const SizedBox(width: 8),
                              Text(
                                '+${event.attendeeCount} going',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],

                            const Spacer(),

                            // RSVP button
                            GestureDetector(
                              onTap: onRsvp,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 10),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          AppColors.orange.withOpacity(0.50),
                                      blurRadius: 14,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  'RSVP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ],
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
    ),
  );
}

// ── Overlapping attendee avatar stack ─────────────────────────────────────────
Widget _attendeeStack(List<String> avatars) {
  const double size = 24.0;
  const double overlap = 8.0;
  final int count = avatars.length > 3 ? 3 : avatars.length;
  final double totalWidth = size + (count - 1) * (size - overlap);

  return SizedBox(
    width: totalWidth,
    height: size,
    child: Stack(
      children: List.generate(count, (i) => Positioned(
        left: i * (size - overlap),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.bg, width: 1.5),
          ),
          child: ClipOval(
            child: Image.network(
              avatars[i],
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.bgCardLight),
            ),
          ),
        ),
      )),
    ),
  );
}