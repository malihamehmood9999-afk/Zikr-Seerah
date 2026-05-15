import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ZikrCounterCard extends StatefulWidget {
  final String arabic;
  final String transliteration;
  final String translation;
  final int targetCount;
  final bool isLightTheme;

  const ZikrCounterCard({
    super.key,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.targetCount,
    this.isLightTheme = false,
  });

  @override
  State<ZikrCounterCard> createState() => _ZikrCounterCardState();
}

class _ZikrCounterCardState extends State<ZikrCounterCard> {
  int _count = 0;

  void _increment() => setState(() { if (_count < widget.targetCount) _count++; });
  void _reset() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
    final isLight = widget.isLightTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: isLight
                ? Colors.black.withAlpha(13)
                : AppColors.gold.withAlpha(13),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: isLight
              ? Colors.white.withAlpha(250)
              : const Color(0xFF1E1E1E),
          child: InkWell(
            onTap: _increment,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Arabic Text Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: isLight
                            ? [AppColors.goldLight.withAlpha(30), AppColors.gold.withAlpha(10)]
                            : [AppColors.gold.withAlpha(20), AppColors.gold.withAlpha(5)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      widget.arabic,
                      style: TextStyle(
                        fontSize: 32,
                        fontFamily: 'serif',
                        color: isLight ? AppColors.goldDark : AppColors.gold,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Translation Section
                  Text(
                    widget.transliteration,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: isLight ? Colors.grey.shade700 : Colors.white70,
                      letterSpacing: 0.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.translation,
                    style: TextStyle(
                      fontSize: 14,
                      color: isLight ? Colors.grey.shade600 : Colors.white54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  // Progress Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: 16,
                            color: isLight ? AppColors.goldDark : AppColors.gold,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Progress',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: isLight ? Colors.grey.shade600 : Colors.white54,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: isLight
                              ? AppColors.goldDark.withAlpha(20)
                              : AppColors.gold.withAlpha(20),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '$_count / ${widget.targetCount}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isLight ? AppColors.goldDark : AppColors.gold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: _count / widget.targetCount,
                      backgroundColor: isLight
                          ? AppColors.goldDark.withAlpha(30)
                          : AppColors.gold.withAlpha(30),
                      valueColor: AlwaysStoppedAnimation(
                        isLight ? AppColors.goldDark : AppColors.gold,
                      ),
                      minHeight: 8,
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
                            backgroundColor: isLight ? AppColors.goldDark : AppColors.gold,
                            foregroundColor: isLight ? Colors.white : Colors.black87,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            '+1',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _reset,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: isLight ? AppColors.goldDark : AppColors.gold, width: 1.5),
                            foregroundColor: isLight ? AppColors.goldDark : AppColors.gold,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Reset',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}