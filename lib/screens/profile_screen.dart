import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resume = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('โปรไฟล์')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 12),
            Text(resume.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(resume.role, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(resume.email),
            Text(resume.phone),
            const SizedBox(height: 16),
            Text(resume.about, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}