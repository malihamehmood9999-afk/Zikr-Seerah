import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/zikr_item.dart';
import '../widgets/zikr_counter_card.dart';

class ZikrScreen extends StatelessWidget {
  const ZikrScreen({super.key});

  final List<ZikrItem> azkar = const [
    ZikrItem(arabic: 'سُبْحَانَ اللَّهِ', transliteration: 'SubhanAllah', translation: 'Glory be to Allah', count: 33),
    ZikrItem(arabic: 'الْحَمْدُ لِلَّهِ', transliteration: 'Alhamdulillah', translation: 'All praise be to Allah', count: 33),
    ZikrItem(arabic: 'اللَّهُ أَكْبَرُ', transliteration: 'Allahu Akbar', translation: 'Allah is the Greatest', count: 34),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Daily Azkar')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: azkar.length,
        itemBuilder: (context, index) => ZikrCounterCard(item: azkar[index]),
      ),
    );
  }
}