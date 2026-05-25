import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';

class WorkScreen extends StatelessWidget {
  const WorkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resume = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('ประวัติการทำงาน')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resume.workExperiences.length,
        itemBuilder: (context, index) {
          final work = resume.workExperiences[index];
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
                      Text(work.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(work.period, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  Text(work.company, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Text(work.description),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}