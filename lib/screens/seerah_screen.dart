import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'seerah_detail_screen.dart';

class SeerahScreen extends StatelessWidget {
  const SeerahScreen({super.key});

  final List<Map<String, String>> stories = const [
    {'id': 'year_of_elephant', 'title': 'The Year of Elephant', 'subtitle': '570 CE • Abraha\'s Attack on Kaaba'},
    {'id': 'birth', 'title': 'Birth of Prophet Muhammad ﷺ', 'subtitle': '571 CE • Year of Elephant • Mecca'},
    {'id': 'childhood', 'title': 'Childhood of the Prophet', 'subtitle': '575-595 CE • Early Years'},
    {'id': 'marriage', 'title': 'Marriage to Khadijah (RA)', 'subtitle': '595 CE • First & Most Beloved Wife'},
    {'id': 'revelation', 'title': 'The First Revelation', 'subtitle': '610 CE • Cave Hira • Mount Noor'},
    {'id': 'open_preaching', 'title': 'Open Preaching', 'subtitle': '613 CE • Spreading Islam in Mecca'},
    {'id': 'hijrah', 'title': 'The Hijrah', 'subtitle': '622 CE • Migration to Medina'},
    {'id': 'battle_of_badr', 'title': 'Battle of Badr', 'subtitle': '624 CE • First Major Battle'},
    {'id': 'conquest_of_mecca', 'title': 'Conquest of Mecca', 'subtitle': '630 CE • Victory Without Bloodshed'},
    {'id': 'farewell_sermon', 'title': 'Farewell Sermon', 'subtitle': '632 CE • Final Message at Mount Arafat'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/auth.jpg'),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: Text(
                    'Seerah - Life of Prophet ﷺ',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.gold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              // Stories List
              Expanded(
                child: ListView.builder(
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
                          color: Colors.white.withAlpha(30),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.gold.withAlpha(40), width: 1),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withAlpha(30),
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
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    story['subtitle']!,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white70,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}