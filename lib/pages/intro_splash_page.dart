// intro_splash_page.dart
//
// Netflix jaisa logo intro: "K" upar se neeche, "S" neeche se upar,
// "O" bhi K ki tarah upar se neeche aata hai — teeno center mein
// join hote hain, phir neeche chhota sa credits text fade in hota hai.
//
// Yeh page app ka pehla screen banega (main.dart mein `home:` yahan
// point karega). Animation khatam hote hi yeh khud-ba-khud existing
// onboarding SplashPage par chala jata hai.

import 'package:flutter/material.dart';
import 'splash_page.dart';

class IntroSplashPage extends StatefulWidget {
  const IntroSplashPage({super.key});

  @override
  State<IntroSplashPage> createState() => _IntroSplashPageState();
}

class _IntroSplashPageState extends State<IntroSplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<Offset> _kOffset;
  late final Animation<Offset> _sOffset;
  late final Animation<Offset> _oOffset;

  late final Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    );

    // "K" — upar se neeche
    _kOffset = Tween<Offset>(
      begin: const Offset(0, -4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
    ));

    // "S" — neeche se upar
    _sOffset = Tween<Offset>(
      begin: const Offset(0, 4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.1, 0.65, curve: Curves.easeOutBack),
    ));

    // "O" — K ki tarah upar se neeche, thoda delay ke saath
    _oOffset = Tween<Offset>(
      begin: const Offset(0, -4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.75, curve: Curves.easeOutBack),
    ));

    // Sab join hone ke baad halka sa "settle" pulse
    _logoScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.08), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.08, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.75, 0.9, curve: Curves.easeInOut),
    ));

    // Credits text — sab join hone ke baad fade in


    _controller.forward();

    // Animation + thodi si pause ke baad onboarding splash par navigate
    Future.delayed(const Duration(milliseconds: 4200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) =>
          const SplashPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _letter(String text, Animation<Offset> offset, {Color? color}) {
    return SlideTransition(
      position: offset,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 72,
          fontWeight: FontWeight.w900,
          color: color ?? Colors.white,
          letterSpacing: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E293B), // Primary Brand
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.scale(
                  scale: _logoScale.value,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _letter('K', _kOffset),
                      _letter('S', _sOffset),
                      _letter('O', _oOffset, color: const Color(0xFFF59E0B)), // Accent
                    ],
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}