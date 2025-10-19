import 'package:flutter/material.dart';

class CityDetailsScreen extends StatelessWidget {
  final String city;

  const CityDetailsScreen({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    // Map of city information
    final cityInfo = {
      "Paris":
          "Paris is the capital of France, famous for the Eiffel Tower, Louvre Museum, and charming streets.",
      "London":
          "London is the capital of England, known for Big Ben, the London Eye, Buckingham Palace, and historic sites.",
      "Tokyo":
          "Tokyo is the capital of Japan, famous for Shibuya Crossing, temples, sushi, and high-tech city life.",
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(city),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          cityInfo[city] ?? "Information not available",
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
