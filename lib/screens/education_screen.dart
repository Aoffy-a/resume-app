import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resume = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('การศึกษา')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resume.educations.length,
        itemBuilder: (context, index) {
          final edu = resume.educations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(edu.degree, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(edu.period, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  Text(edu.university, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Text(edu.description),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}