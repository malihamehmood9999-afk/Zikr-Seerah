import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AhleBaytScreen extends StatelessWidget {
  const AhleBaytScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Ahle-Bayt (AS)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCard(
            context,
            '🟢 Imam Ali (AS)',
            'Commander of the Faithful',
            'Cousin and son-in-law of Prophet ﷺ. First male to accept Islam at age 10.',
          ),
          _buildCard(
            context,
            '⭐ Bibi Fatima (AS)',
            'Leader of the Women of Paradise',
            'Beloved daughter of Prophet ﷺ. Called "Az-Zahra" (The Radiant One).',
          ),
          _buildCard(
            context,
            '🌟 Imam Hassan (AS)',
            'Grandson of Prophet ﷺ',
            'Known for his generosity and patience. Made peace to save Muslim lives.',
          ),
          _buildCard(
            context,
            '💚 Imam Hussain (AS)',
            'The Prince of Martyrs',
            'Made the ultimate stand against tyranny at Karbala.',
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, String name, String title, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.gold.withAlpha(51),
          child: const Icon(Icons.person, color: AppColors.gold),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(name),
              content: Text(description),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}