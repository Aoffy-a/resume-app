import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resume = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('โปรเจค / ผลงาน')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resume.projects.length,
        itemBuilder: (context, index) {
          final project = resume.projects[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(project.tag, style: const TextStyle(fontSize: 11)),
                    padding: EdgeInsets.zero,
                  ),
                  Text(project.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(project.description),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}