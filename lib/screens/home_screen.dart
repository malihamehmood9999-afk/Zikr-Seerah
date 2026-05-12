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
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/quran.jpg'),
          fit: BoxFit.cover,
          opacity: 0.15,
        ),
      ),
      child: SafeArea(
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
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      const SizedBox(height: 6),
                      Text('ٱلسَّلَامُ عَلَيْكُمْ',
                          style: TextStyle(fontSize: 18, fontFamily: 'serif', color: AppColors.accent)),
                      Text('Assalamualaikum',
                          style: TextStyle(fontSize: 14, color: AppColors.textHint)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withAlpha(38),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.mosque, color: AppColors.accent, size: 36),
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
                      Icon(Icons.star, color: AppColors.accent, size: 22),
                      const SizedBox(width: 10),
                      Text('Today\'s Zikr',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    ]),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('📿 Tasbeeh Counter', style: TextStyle(fontSize: 16, color: AppColors.textLight)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withAlpha(204),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text('$_counter',
                              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: ElevatedButton(onPressed: _increment, child: const Text('+1'))),
                        const SizedBox(width: 12),
                        Expanded(child: ElevatedButton(onPressed: _addTen, child: const Text('+10'))),
                        const SizedBox(width: 12),
                        Expanded(child: OutlinedButton(onPressed: _decrement, child: const Text('-1'))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(onPressed: _reset, child: const Text('Reset Count')),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Seerah Highlights Section
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('✨ Seerah Highlights',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.accent)),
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
      ),
    );
  }
}