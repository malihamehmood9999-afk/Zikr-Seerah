import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SeerahDetailScreen extends StatefulWidget {
  final String storyId;
  const SeerahDetailScreen({super.key, required this.storyId});

  @override
  State<SeerahDetailScreen> createState() => _SeerahDetailScreenState();
}

class _SeerahDetailScreenState extends State<SeerahDetailScreen> {
  String _getStoryTitle() {
    switch (widget.storyId) {
      case 'birth': return 'Birth of Prophet Muhammad ﷺ';
      case 'revelation': return 'The First Revelation';
      case 'hijrah': return 'The Hijrah';
      default: return 'Seerah Story';
    }
  }

  String _getDetailedStory() {
    switch (widget.storyId) {
      case 'birth':
        return '''✨ The Blessed Birth of Prophet Muhammad ﷺ ✨

📅 Date & Place: 12th Rabi-ul-Awwal, 571 CE, Mecca

🌟 Miraculous Events:
• Light lit up the palaces of Syria
• Persian palace of Kisra shook
• Sacred fire of Persia extinguished

💚 The Prophet ﷺ was sent as mercy to all mankind.''';

      case 'revelation':
        return '''📖 The First Revelation

🕋 At age 40, in Cave Hira on Mount Noor

👼 Angel Jibreel appeared and commanded "Iqra!" (Read!)

📜 First Revelation: "Read! In the Name of your Lord Who has created..."

💚 This marked the beginning of 23 years of revelation.''';

      case 'hijrah':
        return '''🕋 The Hijrah - Migration to Medina

📌 Migration from Mecca to Medina in 622 CE
This marks Year 1 of the Islamic Calendar.

🏃‍♂️ The Journey:
• Ali (RA) slept in Prophet's bed
• Hid in Cave Thawr for 3 days
• Spider web and pigeon nest protected them

💚 When you leave something for Allah, Allah gives you something better.''';

      default: return 'Story content';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: Text(_getStoryTitle())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            _getDetailedStory(),
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
        ),
      ),
    );
  }
}