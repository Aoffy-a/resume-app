import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'profile_screen.dart';
import 'work_screen.dart';
import 'education_screen.dart';
import 'skills_screen.dart';
import 'projects_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ProfileScreen(),
    const WorkScreen(),
    const EducationScreen(),
    const SkillsScreen(),
    const ProjectsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final auth = context.read<AuthProvider>();
              await auth.logout();
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'งาน'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'การศึกษา'),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'ทักษะ'),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'ผลงาน'),
        ],
      ),
    );
  }
}