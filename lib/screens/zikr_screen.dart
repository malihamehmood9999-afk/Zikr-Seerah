import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/zikr_counter_card.dart';

class ZikrScreen extends StatelessWidget {
  const ZikrScreen({super.key});

  final List<Map<String, dynamic>> morningAzkar = const [
    {'arabic': 'سُبْحَانَ اللَّهِ', 'transliteration': 'SubhanAllah', 'translation': 'Glory be to Allah', 'count': 33},
    {'arabic': 'الْحَمْدُ لِلَّهِ', 'transliteration': 'Alhamdulillah', 'translation': 'All praise be to Allah', 'count': 33},
    {'arabic': 'اللَّهُ أَكْبَرُ', 'transliteration': 'Allahu Akbar', 'translation': 'Allah is the Greatest', 'count': 34},
  ];

  final List<Map<String, dynamic>> eveningAzkar = const [
    {'arabic': 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ', 'transliteration': 'Amsaina wa amsal mulku lillah', 'translation': 'We have entered evening', 'count': 1},
    {'arabic': 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', 'transliteration': 'SubhanAllahi wa bihamdihi', 'translation': 'Glory be to Allah and praise Him', 'count': 100},
  ];

  final List<Map<String, dynamic>> nightAzkar = const [
    {'arabic': 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا', 'transliteration': 'Bismikallahumma amutu wa ahya', 'translation': 'In Your name, O Allah, I die and I live', 'count': 1},
    {'arabic': 'اللَّهُمَّ قِنِي عَذَابَكَ', 'transliteration': 'Allahumma qini adhabaka', 'translation': 'O Allah, protect me from Your punishment', 'count': 3},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Daily Azkar'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: '🌅 Morning'),
              Tab(text: '🌙 Evening'),
              Tab(text: '😴 Night'),
            ],
            indicatorColor: AppColors.accent,
            labelColor: AppColors.accent,
            unselectedLabelColor: AppColors.textHint,
          ),
        ),
        body: TabBarView(
          children: [
            _buildAzkarList(morningAzkar),
            _buildAzkarList(eveningAzkar),
            _buildAzkarList(nightAzkar),
          ],
        ),
      ),
    );
  }

  Widget _buildAzkarList(List<Map<String, dynamic>> azkar) {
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
        );
      },
    );
  }
}