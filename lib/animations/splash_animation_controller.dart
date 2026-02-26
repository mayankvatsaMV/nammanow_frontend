import 'package:flutter/material.dart';

class SplashAnimationController {
  late final AnimationController master;
  late final AnimationController pulse;
  late final AnimationController shimmer;

  late final Animation<double> skylineSlide;
  late final Animation<double> logoScale;
  late final Animation<double> logoFade;
  late final Animation<double> taglineFade;
  late final Animation<double> taglineSlide;
  late final Animation<double> bottomFade;
  late final Animation<double> bottomSlide;
  late final Animation<double> pulseAnim;
  late final Animation<double> shimmerAnim;

  SplashAnimationController({required TickerProvider vsync}) {
    master = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 2400),
    );

    pulse = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    shimmer = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    skylineSlide = Tween<double>(begin: 80, end: 0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
      ),
    );

    logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.2, 0.6, curve: Curves.elasticOut),
      ),
    );

    logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.2, 0.5, curve: Curves.easeOut),
      ),
    );

    taglineFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
      ),
    );

    taglineSlide = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
      ),
    );

    bottomFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
      ),
    );

    bottomSlide = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(
        parent: master,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: pulse, curve: Curves.easeInOut),
    );

    shimmerAnim = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: shimmer, curve: Curves.easeInOut),
    );

    master.forward();
  }

  Listenable get listenable => Listenable.merge([master, pulse, shimmer]);

  void dispose() {
    master.dispose();
    pulse.dispose();
    shimmer.dispose();
  }
}