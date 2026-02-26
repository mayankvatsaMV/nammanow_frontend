// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nammawave/old/homedata.dart';
// import 'package:nammawave/old/home/widgets/categorychip.dart';
// import 'package:nammawave/old/home/widgets/eventsection.dart';
// import 'package:nammawave/old/home/widgets/featuredcraousal.dart';
// import 'package:nammawave/old/home/widgets/homeappbar.dart';
// import 'package:nammawave/old/home/widgets/homebutton_nav.dart';
// import 'package:nammawave/old/home/widgets/homesearchbar.dart';
// import 'package:nammawave/old/home/widgets/latestnewstile.dart';
// import 'package:nammawave/old/home/widgets/liveplus.dart';
// import 'package:nammawave/old/home/widgets/sectionheader.dart';
// import 'package:nammawave/themes/apptheme.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final ScrollController _scrollController = ScrollController();
//   double _appBarOpacity = 0.0;

//   @override
//   void initState() {
//     super.initState();
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         statusBarIconBrightness: Brightness.light,
//       ),
//     );
//     _scrollController.addListener(_onScroll);
//   }

//   void _onScroll() {
//     final opacity = (_scrollController.offset / 80).clamp(0.0, 1.0);
//     if (opacity != _appBarOpacity) {
//       setState(() => _appBarOpacity = opacity);
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.bg,
//       extendBodyBehindAppBar: true,
//       body: Stack(
//         children: [
//           // Subtle background gradient noise
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(gradient: AppColors.bgGradient),
//             ),
//           ),

//           // Top glow accent
//           Positioned(
//             top: -80,
//             left: -60,
//             child: Container(
//               width: 260,
//               height: 260,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColors.purple.withOpacity(0.07),
//               ),
//             ),
//           ),

//           // Scrollable content
//           CustomScrollView(
//             controller: _scrollController,
//             slivers: [
//               // Status bar spacer
//               SliverToBoxAdapter(
//                 child: SizedBox(
//                   height: MediaQuery.of(context).padding.top + 16,
//                 ),
//               ),

//               // App bar
//               SliverToBoxAdapter(child: HomeAppBar()),

//               const SliverToBoxAdapter(child: SizedBox(height: 20)),

//               // Search
//               const SliverToBoxAdapter(child: HomeSearchBar()),

//               const SliverToBoxAdapter(child: SizedBox(height: 16)),

//               // Live pulse
//               const SliverToBoxAdapter(child: LivePulseStrip()),

//               const SliverToBoxAdapter(child: SizedBox(height: 20)),

//               // Category chips
//               SliverToBoxAdapter(
//                 child: CategoryChips(categories: HomeData.categories),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 20)),

//               // Featured section header
//               SliverToBoxAdapter(
//                 child: SectionHeader(
//                   title: '🔥 Top Stories',
//                   actionLabel: 'See all',
//                   onAction: () {},
//                 ),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 14)),

//               // Featured carousel
//               SliverToBoxAdapter(
//                 child: FeaturedCarousel(articles: HomeData.featuredArticles),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 24)),

//               // Latest news header
//               SliverToBoxAdapter(
//                 child: SectionHeader(
//                   title: '📰 Latest News',
//                   actionLabel: 'More',
//                   onAction: () {},
//                 ),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 14)),

//               // Latest news tiles
//               SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                   (context, i) => LatestNewsTile(
//                     article: HomeData.latestNews[i],
//                     isLast: i == HomeData.latestNews.length - 1,
//                   ),
//                   childCount: HomeData.latestNews.length,
//                 ),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 24)),

//               // Events header
//               SliverToBoxAdapter(
//                 child: SectionHeader(
//                   title: '🗓️ Happening In City',
//                   actionLabel: 'All events',
//                   onAction: () {},
//                 ),
//               ),

//               const SliverToBoxAdapter(child: SizedBox(height: 14)),

//               // Events list
//               SliverToBoxAdapter(
//                 child: EventsSection(events: HomeData.upcomingEvents),
//               ),

//               // Bottom padding for nav bar
//               const SliverToBoxAdapter(child: SizedBox(height: 20)),
//             ],
//           ),

//           // Frosted sticky top bar on scroll
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: AnimatedOpacity(
//               opacity: _appBarOpacity,
//               duration: const Duration(milliseconds: 100),
//               child: Container(
//                 height: MediaQuery.of(context).padding.top + 0,
//                 decoration: BoxDecoration(
//                   color: AppColors.bg.withOpacity(0.95),
//                   border: Border(
//                     bottom: BorderSide(color: AppColors.border, width: 1),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: const HomeBottomNav(),
//     );
//   }
// }