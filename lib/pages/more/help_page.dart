import 'package:flutter/material.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.help_outline, size: 80, color: Colors.blueGrey),
                  const SizedBox(height: 24),
                  Text('Need Help?', 
                       style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  Text('Contact our developer team for support.',
                       textAlign: TextAlign.center,
                       style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    onPressed: () => _showContactInfo(context),
                    icon: const Icon(Icons.email),
                    label: const Text('Contact Developer'),
                  ),
                ],
              ),
            ),
          ),
          const SafeArea(child: BannerAdWidget()),
        ],
      ),
    );
  }

  void _showContactInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Information'),
        content: const Text('Email: support@breadoflife.app\n\nWe\'ll get back to you within 24 hours!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}