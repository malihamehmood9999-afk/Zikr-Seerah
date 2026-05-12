import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/zikr_item.dart';

class ZikrCounterCard extends StatefulWidget {
  final ZikrItem item;
  const ZikrCounterCard({required this.item});

  @override
  State<ZikrCounterCard> createState() => _ZikrCounterCardState();
}

class _ZikrCounterCardState extends State<ZikrCounterCard> {
  int _count = 0;

  void _increment() => setState(() {
    if (_count < widget.item.count) _count++;
  });

  void _reset() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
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
      ),
    );
  }
}