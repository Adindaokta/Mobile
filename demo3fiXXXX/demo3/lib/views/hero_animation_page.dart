import 'package:flutter/material.dart';

class HeroAnimationPage extends StatelessWidget {
  const HeroAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hero Animation"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'hero-logo',
              child: Icon(
                Icons.local_laundry_service,
                size: 120,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HeroDetailPage()),
                );
              },
              child: const Text("Lihat Detail Animasi"),
            ),
          ],
        ),
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  const HeroDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Hero"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Hero(
          tag: 'hero-logo',
          child: Icon(
            Icons.local_laundry_service,
            size: 250,
            color: Colors.purpleAccent,
          ),
        ),
      ),
    );
  }
}
