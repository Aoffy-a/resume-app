import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resume = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('ทักษะ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: resume.skills.map((skill) {
            return Chip(label: Text(skill));
          }).toList(),
        ),
      ),
    );
  }
}