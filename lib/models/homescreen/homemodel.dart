// ─────────────────────────────────────────
// Models
// ─────────────────────────────────────────

class NewsArticle {
  final String id;
  final String category;
  final String title;
  final String summary;
  final String source;
  final String timeAgo;
  final String imageEmoji; // placeholder for image
  final bool isBreaking;
  final bool isTrending;
  final int readMinutes;
  final String accentColor; // hex string

  const NewsArticle({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.source,
    required this.timeAgo,
    required this.imageEmoji,
    this.isBreaking = false,
    this.isTrending = false,
    required this.readMinutes,
    required this.accentColor,
  });
}

class CityEvent {
  final String id;
  final String title;
  final String venue;
  final String date;
  final String time;
  final String category;
  final String emoji;
  final String price;
  final bool isToday;

  const CityEvent({
    required this.id,
    required this.title,
    required this.venue,
    required this.date,
    required this.time,
    required this.category,
    required this.emoji,
    required this.price,
    this.isToday = false,
  });
}

class NewsCategory {
  final String id;
  final String label;
  final String emoji;

  const NewsCategory({
    required this.id,
    required this.label,
    required this.emoji,
  });
}