import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        body: const Center(
          child: RecipeCard(),
        ),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: const Color(0xFFF6F5EB),
      elevation: 5,
      margin: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Image.asset(
                'assets/chicken.jpg',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Lemon Herb Roasted Chicken',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: const [
                        Icon(Icons.timer, size: 35, color: Color(0xFF4e7ba8)),
                        SizedBox(width: 6),
                        Text("Prep: 15 min",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(width: 10),
                        Icon(Icons.check, size: 35, color: Color(0xFF4e7ba8)),
                        SizedBox(width: 6),
                        Text("Difficulty: Easy",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: const [
                        FaIcon(FontAwesomeIcons.star,
                            size: 35, color: Color(0xFF4e7ba8)),
                        SizedBox(width: 6),
                        Text("Cook: 45 min",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(width: 20),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ingredients',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text("• 1 whole chicken", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 2),
                  const Text("• lemons", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 2),
                  const Text("• lemons", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 2),
                  const Text("• Fresh rosemary", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 2),
                  const Text("• Reciple cornman", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 2),
                  const Text("• Pelite 1 ont chicken", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: IconButton(
                      icon: Icon(Icons.favorite, color: Colors.black), // filled heart, black color
                      onPressed: () {},
                    ),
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
