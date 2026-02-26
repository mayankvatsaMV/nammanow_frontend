
import 'package:nammawave/models/homescreen/homemodel.dart';

class HomeData {
  static const List<NewsCategory> categories = [
    NewsCategory(id: 'all', label: 'For You', emoji: '✨'),
    NewsCategory(id: 'traffic', label: 'Traffic', emoji: '🚦'),
    NewsCategory(id: 'politics', label: 'Politics', emoji: '🏛️'),
    NewsCategory(id: 'food', label: 'Food', emoji: '🍽️'),
    NewsCategory(id: 'sports', label: 'Sports', emoji: '🏏'),
    NewsCategory(id: 'tech', label: 'Tech', emoji: '💻'),
    NewsCategory(id: 'culture', label: 'Culture', emoji: '🎭'),
  ];

  static const List<NewsArticle> featuredArticles = [
    NewsArticle(
      id: '1',
      category: 'Breaking',
      title: 'Metro Purple Line Inaugurated — Connects Jayanagar to Whitefield',
      summary:
          'Bengaluru celebrates as the long-awaited Purple Line extension finally opens, cutting commute time by 40 minutes.',
      source: 'Deccan Herald',
      timeAgo: '12 min ago',
      imageEmoji: '🚇',
      isBreaking: true,
      readMinutes: 3,
      accentColor: '#7B5FE4',
    ),
    NewsArticle(
      id: '2',
      category: 'Weather',
      title: 'Heavy Rains Expected This Weekend — IMD Issues Yellow Alert',
      summary:
          'The Indian Meteorological Department has warned of intense rainfall across the city from Friday evening.',
      source: 'Times of India',
      timeAgo: '1 hr ago',
      imageEmoji: '⛈️',
      isTrending: true,
      readMinutes: 2,
      accentColor: '#3B82F6',
    ),
    NewsArticle(
      id: '3',
      category: 'Traffic',
      title: 'Outer Ring Road Widening Causes Major Bottleneck Near Marathahalli',
      summary:
          'BBMP\'s road widening project has led to severe congestion. Alternate routes via Bellandur advised.',
      source: 'Bangalore Mirror',
      timeAgo: '2 hr ago',
      imageEmoji: '🚗',
      readMinutes: 2,
      accentColor: '#F59E0B',
    ),
  ];

  static const List<NewsArticle> latestNews = [
    NewsArticle(
      id: '4',
      category: 'Politics',
      title: 'BBMP Budget 2025: ₹10,000 Cr Allocated for Pothole Repair',
      summary: 'The Bruhat Bengaluru Mahanagara Palike has announced a massive allocation for road infrastructure.',
      source: 'The Hindu',
      timeAgo: '3 hr ago',
      imageEmoji: '🏗️',
      readMinutes: 4,
      accentColor: '#FF6B35',
    ),
    NewsArticle(
      id: '5',
      category: 'Food',
      title: 'Bengaluru\'s Famous Darshinis Are Going Digital with QR Menus',
      summary: 'A wave of modernization is sweeping through the city\'s beloved filter coffee joints.',
      source: 'Bangalore Times',
      timeAgo: '5 hr ago',
      imageEmoji: '☕',
      readMinutes: 3,
      accentColor: '#10B981',
    ),
    NewsArticle(
      id: '6',
      category: 'Tech',
      title: 'Bengaluru Startup Raises ₹500 Cr in Series B for AI Diagnostics',
      summary: 'HealthAI, a Koramangala-based startup, has secured major funding to expand nationally.',
      source: 'YourStory',
      timeAgo: '6 hr ago',
      imageEmoji: '🤖',
      readMinutes: 5,
      accentColor: '#6366F1',
    ),
    NewsArticle(
      id: '7',
      category: 'Sports',
      title: 'RCB Announces New Home Ground at Chinnaswamy After Renovation',
      summary: 'Royal Challengers Bengaluru confirm the iconic Chinnaswamy Stadium will reopen for the upcoming IPL season.',
      source: 'Cricbuzz',
      timeAgo: '8 hr ago',
      imageEmoji: '🏏',
      readMinutes: 3,
      accentColor: '#EF4444',
    ),
  ];

  static const List<CityEvent> upcomingEvents = [
    CityEvent(
      id: 'e1',
      title: 'Bengaluru International Film Festival',
      venue: 'PVR Orion, Rajajinagar',
      date: 'Today',
      time: '7:00 PM',
      category: 'Cinema',
      emoji: '🎬',
      price: '₹250',
      isToday: true,
    ),
    CityEvent(
      id: 'e2',
      title: 'Startup Weekend Bengaluru',
      venue: 'WeWork Galaxy, Residency Rd',
      date: 'Sat, 22 Feb',
      time: '9:00 AM',
      category: 'Tech',
      emoji: '🚀',
      price: 'Free',
    ),
    CityEvent(
      id: 'e3',
      title: 'Carnatic Music Night — Bombay Jayashri',
      venue: 'Chowdiah Memorial Hall',
      date: 'Sun, 23 Feb',
      time: '6:30 PM',
      category: 'Culture',
      emoji: '🎵',
      price: '₹500',
    ),
    CityEvent(
      id: 'e4',
      title: 'Lalbagh Flower Show 2025',
      venue: 'Lalbagh Botanical Garden',
      date: 'Mon, 24 Feb',
      time: '9:00 AM',
      category: 'Nature',
      emoji: '🌸',
      price: '₹30',
    ),
  ];
}