import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_colors.dart';

class SeerahDetailScreen extends StatefulWidget {
  final String storyId;
  const SeerahDetailScreen({super.key, required this.storyId});

  @override
  State<SeerahDetailScreen> createState() => _SeerahDetailScreenState();
}

class _SeerahDetailScreenState extends State<SeerahDetailScreen> {
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _loadBookmark();
  }

  Future<void> _loadBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _isBookmarked = prefs.getBool('bookmark_${widget.storyId}') ?? false);
  }

  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isBookmarked = !_isBookmarked;
      prefs.setBool('bookmark_${widget.storyId}', _isBookmarked);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isBookmarked ? '✨ Added to bookmarks' : 'Removed from bookmarks'),
          backgroundColor: AppColors.primary),
    );
  }

  void _shareStory() => Share.share('📖 Check out this Seerah story on Zikr & Seerah App!');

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
      default: return 'Detailed story content';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(_getStoryTitle(), style: const TextStyle(fontSize: 16)),
        actions: [
          IconButton(onPressed: _toggleBookmark,
              icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border, color: AppColors.gold)),
          IconButton(onPressed: _shareStory, icon: Icon(Icons.share, color: AppColors.gold)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(Icons.menu_book, color: AppColors.gold, size: 22),
                const SizedBox(width: 10),
                Text('📖 Story', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ]),
              const SizedBox(height: 18),
              Text(_getDetailedStory(), style: TextStyle(fontSize: 15, height: 1.7, color: AppColors.textDark)),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton.icon(
                  onPressed: _shareStory,
                  icon: Icon(Icons.share, color: AppColors.primaryDark),
                  label: Text('Share this Story', style: TextStyle(color: AppColors.primaryDark)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: StadiumBorder(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}