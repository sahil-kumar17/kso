// internship_page.dart
import 'package:flutter/material.dart';
class InternshipPage extends StatelessWidget {
  const InternshipPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Internships'), backgroundColor: const Color(0xFF1E293B)),
      body: const Center(child: Text('Internships coming soon.')),
    );
  }
}