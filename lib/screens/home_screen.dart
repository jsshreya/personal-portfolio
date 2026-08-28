import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onExplorePressed;

  const HomeScreen({super.key, required this.onExplorePressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.menu, size: 28),
                ),
              ),

              const Spacer(),

              const CircleAvatar(
                radius: 75,
                backgroundColor: Colors.black12,
                child: Icon(Icons.person, size: 75, color: Colors.black54),
              ),

              const SizedBox(height: 25),

              const Text(
                'Hello, I am',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),

              const SizedBox(height: 8),

              const Text(
                'Shreya JS',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                'CSE Student | Aspiring App Developer',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 20),

              const Text(
                'I am a 2nd-year Computer Science Engineering '
                'student who loves developing mobile applications '
                'and learning new technologies.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5, color: Colors.grey),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: onExplorePressed,
                  child: const Text(
                    'Explore My Work',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const Spacer(),

              const Text(
                'Welcome to my portfolio',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
