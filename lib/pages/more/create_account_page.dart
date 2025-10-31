import 'package:flutter/material.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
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
                    Icon(Icons.person_add, size: 80, color: Colors.indigo),
                    const SizedBox(height: 24),
                    Text('Coming Soon', 
                         style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 16),
                    Text('Account creation feature is being developed.',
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