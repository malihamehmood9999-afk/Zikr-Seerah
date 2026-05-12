import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'seerah_detail_screen.dart';

class SeerahScreen extends StatelessWidget {
  const SeerahScreen({super.key});

  final List<Map<String, String>> stories = const [
    {'id': 'birth', 'title': 'Birth of Prophet Muhammad ﷺ', 'subtitle': '571 CE • Year of Elephant'},
    {'id': 'revelation', 'title': 'The First Revelation', 'subtitle': '610 CE • Cave Hira'},
    {'id': 'hijrah', 'title': 'The Hijrah', 'subtitle': '622 CE • Migration to Medina'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: const Text('Seerah - Life of Prophet ﷺ')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SeerahDetailScreen(storyId: story['id']!),
              ),
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withAlpha(25),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.star, color: AppColors.gold, size: 26),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          story['subtitle']!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.gold),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}