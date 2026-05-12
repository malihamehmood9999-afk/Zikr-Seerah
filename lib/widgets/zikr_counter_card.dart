import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
<<<<<<< HEAD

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
=======
import '../models/zikr_item.dart';

class ZikrCounterCard extends StatefulWidget {
  final ZikrItem item;
  const ZikrCounterCard({required this.item});
>>>>>>> origin/main

  @override
  State<ZikrCounterCard> createState() => _ZikrCounterCardState();
}

class _ZikrCounterCardState extends State<ZikrCounterCard> {
  int _count = 0;

<<<<<<< HEAD
  void _increment() => setState(() { if (_count < widget.targetCount) _count++; });
=======
  void _increment() => setState(() {
    if (_count < widget.item.count) _count++;
  });

>>>>>>> origin/main
  void _reset() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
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
=======
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.gold.withOpacity(0.25), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.item.arabic,
              style: TextStyle(fontSize: 24, fontFamily: 'serif', color: AppColors.primary)),
          const SizedBox(height: 6),
          Text(widget.item.transliteration,
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: AppColors.textLight)),
          Text(widget.item.translation,
              style: TextStyle(fontSize: 12, color: AppColors.textLight)),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progress', style: TextStyle(fontSize: 13, color: AppColors.textLight)),
              Text('$_count / ${widget.item.count}',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.gold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: _count / widget.item.count,
              backgroundColor: AppColors.gold.withOpacity(0.15),
              valueColor: const AlwaysStoppedAnimation(AppColors.gold),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _increment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('+1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: _reset,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.primary, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text('Reset', style: TextStyle(fontSize: 16, color: AppColors.primary)),
                ),
              ),
            ],
          ),
        ],
>>>>>>> origin/main
      ),
    );
  }
}