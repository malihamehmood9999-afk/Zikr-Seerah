import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/zikr_counter_card.dart';

class ZikrScreen extends StatelessWidget {
  const ZikrScreen({super.key});

  final List<Map<String, dynamic>> morningAzkar = const [
    {'arabic': 'سُبْحَانَ اللَّهِ', 'transliteration': 'SubhanAllah', 'translation': 'Glory be to Allah', 'count': 33},
    {'arabic': 'الْحَمْدُ لِلَّهِ', 'transliteration': 'Alhamdulillah', 'translation': 'All praise be to Allah', 'count': 33},
    {'arabic': 'اللَّهُ أَكْبَرُ', 'transliteration': 'Allahu Akbar', 'translation': 'Allah is the Greatest', 'count': 34},
    {'arabic': 'لَا إِلَٰهَ إِلَّا اللَّهُ', 'transliteration': 'La ilaha illallah', 'translation': 'There is no god but Allah', 'count': 100},
  ];

  final List<Map<String, dynamic>> eveningAzkar = const [
    {'arabic': 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ', 'transliteration': 'Amsaina wa amsal mulku lillah', 'translation': 'We have entered evening', 'count': 1},
    {'arabic': 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', 'transliteration': 'SubhanAllahi wa bihamdihi', 'translation': 'Glory be to Allah and praise Him', 'count': 100},
    {'arabic': 'أَسْتَغْفِرُ اللَّهَ', 'transliteration': 'Astaghfirullah', 'translation': 'I seek forgiveness from Allah', 'count': 70},
  ];

  final List<Map<String, dynamic>> nightAzkar = const [
    {'arabic': 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا', 'transliteration': 'Bismikallahumma amutu wa ahya', 'translation': 'In Your name, O Allah, I die and I live', 'count': 1},
    {'arabic': 'اللَّهُمَّ قِنِي عَذَابَكَ', 'transliteration': 'Allahumma qini adhabaka', 'translation': 'O Allah, protect me from Your punishment', 'count': 3},
    {'arabic': 'آمَنْتُ بِاللَّهِ', 'transliteration': 'Aamantu billah', 'translation': 'I believe in Allah', 'count': 1},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text(
            '📿 Daily Azkar',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
          centerTitle: true,
          backgroundColor: Colors.black87,
          elevation: 0,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.wb_sunny, size: 22), text: 'Morning'),
              Tab(icon: Icon(Icons.nightlight_round, size: 22), text: 'Evening'),
              Tab(icon: Icon(Icons.bedtime, size: 22), text: 'Night'),
            ],
            indicatorColor: AppColors.gold,
            labelColor: AppColors.gold,
            unselectedLabelColor: Colors.white54,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: TabBarView(
          children: [
            // Morning - Soft Gold Theme
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFF5E6),
                    Color(0xFFFFE8C8),
                  ],
                ),
              ),
              child: _buildAzkarList(morningAzkar, isLightTheme: true),
            ),
            // Evening - Warm Gold Theme
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF2A1B0A),
                    Color(0xFF1A0F05),
                  ],
                ),
              ),
              child: _buildAzkarList(eveningAzkar, isLightTheme: false),
            ),
            // Night - Deep Black Gold Theme
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF0D0D0D),
                    Color(0xFF000000),
                  ],
                ),
              ),
              child: _buildAzkarList(nightAzkar, isLightTheme: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAzkarList(List<Map<String, dynamic>> azkar, {required bool isLightTheme}) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: azkar.length,
      itemBuilder: (context, index) {
        final item = azkar[index];
        return ZikrCounterCard(
          arabic: item['arabic'] as String,
          transliteration: item['transliteration'] as String,
          translation: item['translation'] as String,
          targetCount: item['count'] as int,
          isLightTheme: isLightTheme,
        );
      },
    );
  }
}