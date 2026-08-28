import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Me')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About Me',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              'A little bit about me and my journey.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // Background
            infoCard(
              icon: Icons.person,
              title: 'Background',
              description:
                  'I am a 2nd-year Computer Science Engineering '
                  'student who loves coding and developing mobile '
                  'applications.',
            ),

            // Education
            infoCard(
              icon: Icons.school,
              title: 'Education',
              description:
                  'Bachelor of Engineering in Computer Science '
                  'and Engineering\n\n'
                  'Acharya Institute of Technology\n'
                  'Currently studying in 2nd Year.',
            ),

            // Career Objective
            infoCard(
              icon: Icons.work,
              title: 'Career Objective',
              description:
                  'To improve my programming skills, build useful '
                  'applications, and grow as a software developer.',
            ),

            // Interests
            infoCard(
              icon: Icons.favorite,
              title: 'Interests & Hobbies',
              description:
                  '• Classical Dancing\n'
                  '• Coding\n'
                  '• Learning new technologies',
            ),
          ],
        ),
      ),
    );
  }

  // Reusable information card
  Widget infoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
