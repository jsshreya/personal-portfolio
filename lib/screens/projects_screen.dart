import 'package:flutter/material.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  final List<Map<String, String>> projects = const [
    {
      'title': 'Smart Quiz App',
      'description':
          'A mobile quiz application where users can answer questions '
          'and test their knowledge.',
      'technology': 'Flutter • Dart',
    },
    {
      'title': 'Expense Tracker',
      'description':
          'A simple application for adding, storing and managing '
          'daily expenses.',
      'technology': 'Dart',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Projects')),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: projects.length,

        itemBuilder: (context, index) {
          final project = projects[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 18),

            child: Padding(
              padding: const EdgeInsets.all(18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(radius: 25, child: Icon(Icons.folder)),

                  const SizedBox(height: 15),

                  Text(
                    project['title']!,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    project['description']!,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    project['technology']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('View Project'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
