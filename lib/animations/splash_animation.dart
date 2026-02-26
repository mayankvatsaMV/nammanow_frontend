import 'package:flutter/material.dart';

class SplashAnimations {
  final TickerProvider vsync;

  late AnimationController master;
  late AnimationController pulse;
  late AnimationController shimmer;

  late Animation<double> logoScale;
  late Animation<double> logoFade;
  late Animation<double> taglineFade;
  late Animation<double> taglineSlide;
  late Animation<double> bottomFade;
  late Animation<double> bottomSlide;
  late Animation<double> pulseAnim;
  late Animation<double> shimmerAnim;

  SplashAnimations(this.vsync) {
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

    logoScale = Tween(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: master, curve: Curves.elasticOut),
    );

    logoFade = Tween(begin: 0.0, end: 1.0).animate(master);

    taglineFade = Tween(begin: 0.0, end: 1.0).animate(master);

    taglineSlide = Tween(begin: 20.0, end: 0.0).animate(master);

    bottomFade = Tween(begin: 0.0, end: 1.0).animate(master);

    bottomSlide = Tween(begin: 40.0, end: 0.0).animate(master);

    pulseAnim = Tween(begin: 0.85, end: 1.0).animate(pulse);

    shimmerAnim = Tween(begin: -1.0, end: 2.0).animate(shimmer);
  }

  Listenable get merged => Listenable.merge([master, pulse, shimmer]);

  void start() => master.forward();

  void dispose() {
    master.dispose();
    pulse.dispose();
    shimmer.dispose();
  }
}
