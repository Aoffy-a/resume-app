import 'package:flutter/material.dart';
import '../models/work_experience.dart';
import '../models/education.dart';
import '../models/project.dart';

class ResumeProvider extends ChangeNotifier {
  final String name = 'สมชาย ใจดี';
  final String role = 'Flutter Developer';
  final String email = 'somchai@email.com';
  final String phone = '089-123-4567';
  final String about = 'Flutter Developer ประสบการณ์ 3 ปี เชี่ยวชาญด้าน Mobile App Development';

  final List<WorkExperience> workExperiences = [
    WorkExperience(
      title: 'Flutter Developer',
      company: 'บริษัท เทคสยาม จำกัด',
      period: '2022 – ปัจจุบัน',
      description: 'พัฒนา Mobile App ด้วย Flutter ดูแลระบบ CI/CD และ Code Review',
    ),
    WorkExperience(
      title: 'Junior Developer',
      company: 'บริษัท ดิจิทัลพลัส จำกัด',
      period: '2020 – 2022',
      description: 'พัฒนาเว็บและแอพ React Native ร่วมกับทีม 5 คน',
    ),
  ];

  final List<Education> educations = [
    Education(
      degree: 'วิศวกรรมคอมพิวเตอร์',
      university: 'มหาวิทยาลัยเทคโนโลยีพระจอมเกล้า',
      period: '2016 – 2020',
      description: 'เกรดเฉลี่ย 3.45 — เน้นด้าน Software Engineering',
    ),
  ];

  final List<String> skills = [
    'Flutter', 'Dart', 'Provider', 'Riverpod',
    'Firebase', 'REST API', 'Git', 'CI/CD',
    'Figma', 'React Native', 'Node.js',
  ];

  final List<Project> projects = [
    Project(
      title: 'แอพจัดการงาน',
      tag: 'Flutter',
      description: 'แอพ Todo List ที่รองรับ offline-first ด้วย Hive และ sync กับ Firebase',
    ),
    Project(
      title: 'Weather App',
      tag: 'Flutter + API',
      description: 'แสดงสภาพอากาศแบบ real-time เชื่อมต่อ OpenWeather API',
    ),
    Project(
      title: 'Flutter UI Kit',
      tag: 'Open Source',
      description: 'ชุด Widget สำเร็จรูปสำหรับ Flutter มีผู้ใช้งาน 200+ stars บน GitHub',
    ),
  ];
}