import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/profilescreen/profilecontroller.dart';
import 'package:nammawave/screens/landingscreen/widgets/screens/landingscreen.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/identity_screen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/interests_screen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/location_notif_screen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/social_role_screen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/verification_screen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/welcome_screen.dart';

class OnboardingRouter extends StatefulWidget {
  const OnboardingRouter({super.key});

  @override
  State<OnboardingRouter> createState() => _OnboardingRouterState();
}

class _OnboardingRouterState extends State<OnboardingRouter> {
  int _currentStep = 0;

  void _next() {
    if (_currentStep < 5) {
      setState(() => _currentStep++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LandingScreen()),
      );
    }
  }

  void _prev() {
    if (_currentStep > 0) setState(() => _currentStep--);
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      WelcomeScreen(onNext: _next),
      IdentityScreen(onNext: _next, onBack: _prev),
      InterestsScreen(onNext: _next, onBack: _prev),
      SocialRoleScreen(onNext: _next, onBack: _prev),
      VerificationScreen(onNext: _next, onBack: _prev),
      LocationNotifScreen(
        onBack: _prev,
        onEnter: () async{
          ProfileController profileController=Get.find();
          await profileController.saveProfile();
          Get.offAll(LandingScreen());
        },
      ),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 380),
          transitionBuilder: (child, anim) => SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                .animate(
                  CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
                ),
            child: FadeTransition(opacity: anim, child: child),
          ),
          child: KeyedSubtree(
            key: ValueKey(_currentStep),
            child: screens[_currentStep],
          ),
        ),
      ),
    );
  }
}
