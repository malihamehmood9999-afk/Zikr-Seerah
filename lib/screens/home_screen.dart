import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/highlight_card.dart';
import 'seerah_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;
  void _increment() => setState(() => _counter++);
  void _decrement() => setState(() { if (_counter > 0) _counter--; });
  void _reset() => setState(() => _counter = 0);
  void _addTen() => setState(() => _counter += 10);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('🕌 Zikr & Seerah',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    const SizedBox(height: 6),
                    Text('ٱلسَّلَامُ عَلَيْكُمْ',
                        style: TextStyle(fontSize: 18, fontFamily: 'serif', color: AppColors.textLight)),
                    Text('Assalamualaikum',
                        style: TextStyle(fontSize: 14, color: AppColors.textLight)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [AppColors.gold, AppColors.gold.withOpacity(0.6)]),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(Icons.mosque, color: AppColors.primaryDark, size: 36),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Today's Zikr Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.star, color: AppColors.gold, size: 22),
                    const SizedBox(width: 10),
                    Text('Today\'s Zikr',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.gold)),
                  ]),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('📿 Tasbeeh Counter', style: TextStyle(fontSize: 16, color: Colors.white)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [AppColors.gold, AppColors.gold.withOpacity(0.85)]),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text('$_counter',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _increment,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.primaryDark,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('+1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _addTen,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold.withOpacity(0.8),
                            foregroundColor: AppColors.primaryDark,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('+10', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _decrement,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.gold, width: 1.5),
                            foregroundColor: AppColors.gold,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('-1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _reset,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.gold, width: 1.5),
                        foregroundColor: AppColors.gold,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Reset Count'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Seerah Highlights Section
            Row(
              children: [
                Container(width: 4, height: 24,
                    decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(2))),
                const SizedBox(width: 12),
                Text('✨ Seerah Highlights',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 16),

            HighlightCard(
              icon: Icons.star,
              title: 'Birth of Prophet Muhammad ﷺ',
              subtitle: '571 CE • Year of Elephant',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SeerahDetailScreen(storyId: 'birth'))),
            ),
            HighlightCard(
              icon: Icons.lightbulb,
              title: 'The First Revelation',
              subtitle: '610 CE • Cave Hira',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SeerahDetailScreen(storyId: 'revelation'))),
            ),
            HighlightCard(
              icon: Icons.location_on,
              title: 'The Hijrah',
              subtitle: '622 CE • Migration to Medina',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SeerahDetailScreen(storyId: 'hijrah'))),
            ),
          ],
        ),
      ),
    );
  }
}