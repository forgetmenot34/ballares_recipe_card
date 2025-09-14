import 'package:flutter/material.dart';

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
        backgroundColor: const Color(0xFFE7EEF4),
        body: const Center(child: RecipeCard()),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key});

  @override
  Widget build(BuildContext context) {

    double deviceWidth = MediaQuery.of(context).size.width;
    double cardWidth = deviceWidth * 0.9 > 400 ? 400 : deviceWidth * 0.9;

    return Center(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        elevation: 2,
        child: SizedBox(
          width: cardWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image on top
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(5),
                ),
                child: Image.network(
                  'https://d14iv1hjmfkv57.cloudfront.net/assets/recipes/skillet-roasted-lemon-chicken/_1200x600_crop_center-center_82_line/131_Gart_9780307464897_art_r1_RGB-2-copy.jpg',
                  height: 180,
                  width: cardWidth, // responsive width
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Lemon Herb Roasted Chicken",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Info row
                    Row(
                      children: [
                        _buildInfo(Icons.access_time, "Prep: 15 min"),
                        const SizedBox(width: 10),
                        _buildInfo(Icons.leaderboard, "Difficulty: Easy"),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(children: [_buildInfo(Icons.star, "Cook: 45 min")]),

                    const SizedBox(height: 16),

                    const Text(
                      "Ingredients",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("• 1 whole chicken"),
                        Text("• lemons"),
                        Text("• Fresh rosemary"),
                        Text("• Resiple cormarn"),
                        Text("• Pelite 1 ont Chicken"),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Favorite button
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(Icons.favorite_border, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildInfo(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.blue),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
