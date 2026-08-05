// certification_page.dart
import 'package:flutter/material.dart';
class CertificationPage extends StatelessWidget {
  const CertificationPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Certifications'), backgroundColor: const Color(0xFF1E293B)),
      body: const Center(child: Text('Certifications coming soon.')),
    );
  }
}