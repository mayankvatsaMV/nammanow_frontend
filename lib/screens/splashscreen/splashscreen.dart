import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:nammawave/animations/splash_animation_controller.dart';
import 'package:nammawave/controller/splashscreen/splashscreencontroller.dart';
import 'package:nammawave/screens/splashscreen/widgets/splash_bottom_section.dart';
import 'widgets/splash_background.dart';
import 'widgets/city_skyline_widget.dart';
import 'widgets/splash_logo.dart';
import 'widgets/splash_tagline.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final SplashAnimationController _anim;
  late final SplashController _controller;

  bool _locationAlreadyGranted = false;
  bool _permissionChecked = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    _anim = SplashAnimationController(vsync: this);
    _controller = Get.put(SplashController());
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    final status = await Permission.location.status;
    final isGranted = status.isGranted;

    if (mounted) {
      setState(() {
        _locationAlreadyGranted = isGranted;
        _permissionChecked = true;
      });
    }

    // Permission already granted → skip the card, auto-proceed
    if (isGranted) {
      await _controller.requestLocation();
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _anim.listenable,
          builder: (context, _) {
            return Stack(
              children: [
                // Layer 1: Background
                SplashBackground(
                  pulseValue: _anim.pulse.value,
                  screenSize: size,
                ),

                // Layer 2: City skyline
                Positioned(
                  bottom: size.height * 0.25,
                  left: 0,
                  right: 0,
                  child: CitySkylineWidget(
                    slideValue: _anim.skylineSlide.value,
                  ),
                ),

                // Layer 3: Ground reflection glow
                Positioned(
                  bottom: size.height * 0.22,
                  left: 0,
                  right: 0,
                  child: _buildGroundReflection(),
                ),

                // Layer 4: Logo + tagline
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      SplashLogo(
                        scaleValue: _anim.logoScale.value,
                        fadeValue: _anim.logoFade.value,
                        shimmerValue: _anim.shimmerAnim.value,
                      ),
                      const SizedBox(height: 16),
                      SplashTagline(
                        fadeValue: _anim.taglineFade.value,
                        slideValue: _anim.taglineSlide.value,
                      ),
                    ],
                  ),
                ),

                // Layer 5: Bottom card — only shown if permission NOT granted
                if (_permissionChecked && !_locationAlreadyGranted)
                  SplashBottomCard(
                    fadeValue: _anim.bottomFade.value,
                    slideValue: _anim.bottomSlide.value,
                    pulseAnimation: _anim.pulseAnim,
                    onAllowLocation: _controller.requestLocation,
                    onNotNow: () {},
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildGroundReflection() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x00FF6B35),
            Color(0x15FF6B35),
            Color(0x08FF6B35),
            Color(0x00000000),
          ],
        ),
      ),
    );
  }
}
