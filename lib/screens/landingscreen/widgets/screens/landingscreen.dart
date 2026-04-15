import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/landingscreen/landingconntroller.dart';
import 'package:nammawave/old/home/homescreen.dart';
import 'package:nammawave/screens/homescreen/homescreen.dart';
import 'package:nammawave/screens/landingscreen/widgets/botomnavbar.dart';
import 'package:nammawave/screens/landingscreen/widgets/screens/dummyscreen.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';
import 'package:nammawave/screens/profilescreen/profilescreen.dart';

class LandingScreen extends StatelessWidget {
  LandingScreen({super.key});

  final LandingController controller = Get.find<LandingController>();

  final List<Widget> pages = [
    HomeScreen(),
    AdvancedMapScreen(),
    CreateEventScreen(),
    MyEventsScreen(),
    // ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: SafeArea(
          child: NammaBottomNavBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeTab,
          ),
        ),
      ),
    );
  }
}
