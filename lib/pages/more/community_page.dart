import 'package:flutter/material.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Join Community'),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.group, size: 80, color: Colors.teal),
                    const SizedBox(height: 24),
                    Text('Community Coming Soon', 
                         style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 16),
                    Text('Connect with believers worldwide in our upcoming community features.',
                         textAlign: TextAlign.center,
                         style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ),
          ),
          const SafeArea(child: BannerAdWidget()),
        ],
      ),
    );
  }
}