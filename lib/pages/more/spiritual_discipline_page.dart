import 'package:flutter/material.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';

class SpiritualDisciplinePage extends StatelessWidget {
  const SpiritualDisciplinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spiritual Disciplines'),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.spa, size: 80, color: Colors.green),
                  const SizedBox(height: 24),
                  Text('Spiritual Disciplines',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  Text(
                      'Deepen your faith through spiritual practices like fasting, meditation, and prayer.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 32),
                  _buildDisciplineCard(context, 'Fasting',
                      Icons.restaurant_menu, 'Spiritual cleansing and focus'),
                  _buildDisciplineCard(
                      context,
                      'Meditation',
                      Icons.self_improvement,
                      'Quiet reflection on God\'s Word'),
                  _buildDisciplineCard(context, 'Prayer', Icons.favorite,
                      'Daily communication with God'),
                  const SizedBox(height: 16),
                  Text('More features coming soon!',
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
          const SafeArea(child: BannerAdWidget()),
        ],
      ),
    );
  }

  Widget _buildDisciplineCard(
      BuildContext context, String title, IconData icon, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
        color: Colors.green.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.green, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(description,
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
