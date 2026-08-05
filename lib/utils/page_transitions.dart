// page_transitions.dart
//
// Reusable "pendulum" style transition — naya screen right se slide
// hoke left mein aata hai. Popup ke "Complete Profile" button aur
// dashboard app bar ke profile avatar, dono jagah se yehi use hoga.
//
// Usage:
//   Navigator.push(context, slideRightToLeftRoute(const ProfilePage()));

import 'package:flutter/material.dart';

Route slideRightToLeftRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slideIn = Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeInOutCubic));

      // Purani screen thodi si left mein slide hoke fade hoti hai —
      // isi se "pendulum" wala feel aata hai.
      final slideOut = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(-0.15, 0.0),
      ).chain(CurveTween(curve: Curves.easeInOutCubic));

      return SlideTransition(
        position: secondaryAnimation.drive(slideOut),
        child: SlideTransition(
          position: animation.drive(slideIn),
          child: child,
        ),
      );
    },
  );
}