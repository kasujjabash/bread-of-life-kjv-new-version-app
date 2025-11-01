import 'package:flutter/material.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';
import 'package:kjv/pages/more/ai_priest_page.dart';
import 'package:kjv/pages/more/learning_plan_page.dart';
import 'package:kjv/pages/more/create_account_page.dart';
import 'package:kjv/pages/more/prayer_request_page.dart';
import 'package:kjv/pages/more/help_page.dart';
import 'package:kjv/pages/more/community_page.dart';
import 'package:kjv/pages/more/spiritual_discipline_page.dart';
import 'package:kjv/pages/more/accept_jesus_page.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'More Features',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Clean Feature Grid
                  _buildFeatureGrid(context, [
                    _FeatureItem(
                      title: 'AI Priest',
                      subtitle: 'Coming Soon',
                      icon: Icons.psychology,
                      color: Colors.deepPurple,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AIPriestPage())),
                    ),
                    _FeatureItem(
                      title: 'Learning Plan',
                      subtitle: 'Track Progress',
                      icon: Icons.school,
                      color: Colors.blue,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LearningPlanPage())),
                    ),
                    _FeatureItem(
                      title: 'Spiritual Growth',
                      subtitle: 'Fasting & More',
                      icon: Icons.spa,
                      color: Colors.green,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const SpiritualDisciplinePage())),
                    ),
                    _FeatureItem(
                      title: 'Accept Jesus',
                      subtitle: 'New Life',
                      icon: Icons.favorite,
                      color: Colors.red,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AcceptJesusPage())),
                    ),
                    _FeatureItem(
                      title: 'Prayer Requests',
                      subtitle: 'Share & Pray',
                      icon: Icons.church,
                      color: Colors.orange,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PrayerRequestPage())),
                    ),
                    _FeatureItem(
                      title: 'Community',
                      subtitle: 'Connect',
                      icon: Icons.group,
                      color: Colors.teal,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CommunityPage())),
                    ),
                    _FeatureItem(
                      title: 'Account',
                      subtitle: 'Profile',
                      icon: Icons.person_add,
                      color: Colors.indigo,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CreateAccountPage())),
                    ),
                    _FeatureItem(
                      title: 'Support',
                      subtitle: 'Help & Contact',
                      icon: Icons.help_outline,
                      color: Colors.blueGrey,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HelpPage())),
                    ),
                  ]),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Banner Ad at the bottom
          const SafeArea(
            child: BannerAdWidget(),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureGrid(BuildContext context, List<_FeatureItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildFeatureCard(context, item);
      },
    );
  }

  Widget _buildFeatureCard(BuildContext context, _FeatureItem item) {
    return Material(
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.08),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item.icon,
                  size: 24,
                  color: item.color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 10,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _FeatureItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
