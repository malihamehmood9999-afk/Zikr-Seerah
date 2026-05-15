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
          image: AssetImage('assets/images/auth.jpg'),
          fit: BoxFit.cover,
          opacity: 0.2,
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ========== HEADER (Text Thora Neeche - 2 steps down) ==========
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withAlpha(20),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.mosque, color: AppColors.gold, size: 32),
                  ),
                  const SizedBox(height: 20),  // 🔥 12 se 20 (2 steps down)
                  Text(
                    'Zikr & Seerah',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.gold,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),  // 🔥 6 se 10 (1 step down)
                  Text(
                    'ٱلسَّلَامُ عَلَيْكُمْ',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'serif',
                      color: AppColors.gold.withAlpha(204),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),  // 🔥 2 se 6 (1 step down)
                  Text(
                    'Assalamualaikum',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ========== TODAY'S ZIKR CARD ==========
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(20),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.gold.withAlpha(40), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row: Left (Title) + Right (Prayer Image)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left Side - Title
                        Row(
                          children: [
                            Icon(Icons.star, color: AppColors.gold, size: 22),
                            const SizedBox(width: 8),
                            Text(
                              'Today\'s Zikr',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                              ),
                            ),
                          ],
                        ),
                        // Right Side - Prayer Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/prayer.jpg',
                            height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 50,
                                width: 50,
                                color: AppColors.gold.withAlpha(30),
                                child: Icon(Icons.image_not_supported, color: AppColors.gold, size: 25),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    Text(
                      'Tasbeeh Counter',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Counter
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withAlpha(30),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: AppColors.gold.withAlpha(80), width: 1),
                        ),
                        child: Text(
                          '$_counter',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _increment,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gold.withAlpha(30),
                              foregroundColor: AppColors.gold,
                              side: BorderSide(color: AppColors.gold.withAlpha(80)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('+1', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _addTen,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gold.withAlpha(20),
                              foregroundColor: AppColors.gold,
                              side: BorderSide(color: AppColors.gold.withAlpha(80)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('+10', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _decrement,
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppColors.gold),
                              foregroundColor: AppColors.gold,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('-1', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _reset,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColors.gold),
                          foregroundColor: AppColors.gold,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: const Text('Reset Count', style: TextStyle(fontSize: 14)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ========== SEERAH HIGHLIGHTS ==========
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 50,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Seerah Highlights',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.gold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Container(
                      width: 35,
                      height: 2,
                      decoration: BoxDecoration(
                        color: AppColors.gold.withAlpha(102),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ],
                ),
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