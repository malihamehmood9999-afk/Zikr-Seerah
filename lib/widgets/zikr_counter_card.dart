import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ZikrCounterCard extends StatefulWidget {
  final String arabic;
  final String transliteration;
  final String translation;
  final int targetCount;

  const ZikrCounterCard({
    super.key,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.targetCount,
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
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                widget.arabic,
                style: const TextStyle(
                  fontSize: 28,
                  fontFamily: 'serif',
                  color: AppColors.accent,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.transliteration,
              style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: AppColors.textLight,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              widget.translation,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textHint,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Progress', style: const TextStyle(fontSize: 13, color: AppColors.textHint)),
                Text(
                  '$_count / ${widget.targetCount}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.accent),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                value: _count / widget.targetCount,
                backgroundColor: AppColors.accent.withAlpha(51),
                valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _increment,
                    child: const Text('+1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: const Text('Reset', style: TextStyle(fontSize: 14)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}