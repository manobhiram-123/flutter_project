import 'package:flutter/material.dart';
import '../widgets/destination_card.dart';
import '../widgets/bottom_navbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destinations = [
      {"name": "Paris", "image": "assets/images/paris.jpg"},
      {"name": "London", "image": "assets/images/london.jpg"},
      {"name": "Tokyo", "image": "assets/images/tokyo.jpg"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Travel Explorer')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),
          itemCount: destinations.length,
          itemBuilder: (context, index) {
            final item = destinations[index];
            return DestinationCard(
              name: item["name"]!,
              image: item["image"]!,
              onTap: () {
                Navigator.pushNamed(context, '/details',
                    arguments: item["name"]);
              },
            );
          },
        ),
      ),
      bottomNavigationBar: const BottomNavbar(currentIndex: 0),
    );
  }
}
