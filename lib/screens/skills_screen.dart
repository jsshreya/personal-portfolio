import 'package:flutter/material.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  // My technical skills
  final List<Map<String, dynamic>> technicalSkills = const [
    {'name': 'Flutter', 'level': 0.75},
    {'name': 'Dart', 'level': 0.75},
    {'name': 'HTML', 'level': 0.80},
    {'name': 'CSS', 'level': 0.70},
    {'name': 'Git & GitHub', 'level': 0.60},
  ];

  // My soft skills
  final List<String> softSkills = const [
    'Communication',
    'Problem Solving',
    'Teamwork',
    'Time Management',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Skills')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Technical Skills',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Technical skills
            ...technicalSkills.map(
              (skill) => technicalSkillCard(skill['name'], skill['level']),
            ),

            const SizedBox(height: 25),

            const Text(
              'Soft Skills',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Soft skills
            ...softSkills.map((skill) => softSkillCard(skill)),
          ],
        ),
      ),
    );
  }

  // Technical skill card
  Widget technicalSkillCard(String name, double level) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(value: level, minHeight: 8),
          ],
        ),
      ),
    );
  }

  // Soft skill card
  Widget softSkillCard(String skill) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: const Icon(Icons.check_circle),
        title: Text(skill, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
