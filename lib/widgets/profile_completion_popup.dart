// profile_completion_popup.dart
//
// Reusable popup jo un users ko dikhta hai jinka profile 90% se kam
// complete ho. Tap karne par direct profile edit screen par le jata hai.
//
// Usage (dashboard_page.dart ke initState ya postFrameCallback mein):
//
//   ProfileCompletionPopup.showIfIncomplete(
//     context,
//     completion: 0.62, // 0.0 to 1.0 — apne user model se lein
//     onCompleteProfile: () {
//       Navigator.pop(context); // dialog band karo
//       Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfilePage()));
//     },
//   );

import 'package:flutter/material.dart';

class ProfileCompletionPopup extends StatelessWidget {
  final double completion; // 0.0 - 1.0
  final VoidCallback onCompleteProfile;
  final VoidCallback? onLater;

  const ProfileCompletionPopup({
    super.key,
    required this.completion,
    required this.onCompleteProfile,
    this.onLater,
  });

  /// Sirf tab dikhata hai jab completion < 90%. Dashboard ke initState
  /// (postFrameCallback ke andar) se call karein taake context ready ho.
  static void showIfIncomplete(
      BuildContext context, {
        required double completion,
        required VoidCallback onCompleteProfile,
        double threshold = 0.9,
      }) {
    if (completion >= threshold) return;

    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: const Color(0xFF0F172A).withOpacity(0.55),
      builder: (_) => ProfileCompletionPopup(
        completion: completion,
        onCompleteProfile: onCompleteProfile,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final percentText = '${(completion * 100).round()}%';

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        decoration: BoxDecoration(
          color: Colors.white, // Surface / Cards
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Icon badge ─────────────────────────────
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withOpacity(0.12), // Amber tint
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_search_rounded,
                color: Color(0xFFF59E0B), // Accent / CTA
                size: 32,
              ),
            ),
            const SizedBox(height: 18),

            // ── Title ──────────────────────────────────
            const Text(
              'Complete Your Profile',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A), // Primary Text
              ),
            ),
            const SizedBox(height: 8),

            // ── Subtitle ───────────────────────────────
            const Text(
              'Aap ka profile abhi mukammal nahi hai. Scholarships aur '
                  'internships dekhne ke liye pehle apna profile complete karein.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: Color(0xFF64748B), // Muted Text
              ),
            ),
            const SizedBox(height: 20),

            // ── Progress bar ───────────────────────────
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: completion.clamp(0.0, 1.0),
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE2E8F0),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF0D9488), // Secondary Brand
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  percentText,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D9488),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── CTA button (whole popup is "clickable" via this) ──
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: onCompleteProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B), // Accent / CTA
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Complete Profile',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // ── Later (dismiss) ────────────────────────
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onLater?.call();
              },
              child: const Text(
                'Later',
                style: TextStyle(
                  color: Color(0xFF64748B), // Muted Text
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}