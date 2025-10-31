import 'package:flutter/material.dart';
import 'package:kjv/pages/about_us.dart';
import 'package:kjv/pages/settings_page.dart';
import 'package:kjv/pages/devotions.dart';
import 'package:kjv/pages/more_page.dart';
import 'package:kjv/widgets/reading_progress_widget.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 240,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bread of Life',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'King James Version',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context)
                            .colorScheme
                            .onPrimary
                            .withOpacity(0.85),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const Icon(Icons.home_rounded,
                      color: Colors.indigo, size: 28),
                  title: const Text('Home',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: const Icon(Icons.menu_book_rounded,
                      color: Colors.deepPurple, size: 28),
                  title: const Text('Bible Books',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).pushNamed('/books');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.self_improvement_rounded,
                      color: Colors.orange, size: 28),
                  title: const Text('Devotions',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const Devotions(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.quiz_rounded,
                      color: Colors.green, size: 28),
                  title: const Text('Quiz',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).pushNamed('/quiz');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.explore,
                      color: Colors.deepPurple, size: 28),
                  title: const Text('More Features',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const MorePage(),
                      ),
                    );
                  },
                ),
                
                // Reading Progress Widget
                const ReadingProgressWidget(),
                
                const Divider(indent: 16, endIndent: 16, height: 24),
                ListTile(
                  leading: const Icon(Icons.settings_rounded,
                      color: Colors.blueGrey, size: 28),
                  title: const Text('Settings',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded,
                      color: Colors.teal, size: 28),
                  title: const Text('About',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const AboutUs()));
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite,
                        color: Colors.redAccent, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Made with love by bApp',
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
