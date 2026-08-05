// scholarship_page.dart
import 'package:flutter/material.dart';
class ScholarshipPage extends StatelessWidget {
  const ScholarshipPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scholarships'), backgroundColor: const Color(0xFF1E293B)),
      body: const Center(child: Text('Scholarships coming soon.')),
    );
  }
}