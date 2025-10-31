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
                  // Welcome Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          Theme.of(context).colorScheme.secondary.withOpacity(0.05),
                        ],
                      ),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.explore,
                          size: 48,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Discover More',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Explore additional features to deepen your faith journey',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Spiritual Growth Section
                  _buildSectionHeader(context, 'Spiritual Growth', Icons.self_improvement),
                  const SizedBox(height: 12),
                  _buildFeatureGrid(context, [
                    _FeatureItem(
                      title: 'AI Priest',
                      subtitle: 'Coming Soon',
                      icon: Icons.psychology,
                      color: Colors.deepPurple,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AIPriestPage())),
                    ),
                    _FeatureItem(
                      title: 'Learning Plan',
                      subtitle: 'Track Progress',
                      icon: Icons.school,
                      color: Colors.blue,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LearningPlanPage())),
                    ),
                    _FeatureItem(
                      title: 'Spiritual Discipline',
                      subtitle: 'Fasting & More',
                      icon: Icons.spa,
                      color: Colors.green,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SpiritualDisciplinePage())),
                    ),
                    _FeatureItem(
                      title: 'Accept Jesus',
                      subtitle: 'New Life',
                      icon: Icons.favorite,
                      color: Colors.red,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AcceptJesusPage())),
                    ),
                  ]),

                  const SizedBox(height: 24),

                  // Community Section
                  _buildSectionHeader(context, 'Community & Support', Icons.people),
                  const SizedBox(height: 12),
                  _buildFeatureGrid(context, [
                    _FeatureItem(
                      title: 'Prayer Requests',
                      subtitle: 'Share & Pray',
                      icon: Icons.church,
                      color: Colors.orange,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PrayerRequestPage())),
                    ),
                    _FeatureItem(
                      title: 'Join Community',
                      subtitle: 'Connect',
                      icon: Icons.group,
                      color: Colors.teal,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CommunityPage())),
                    ),
                    _FeatureItem(
                      title: 'Create Account',
                      subtitle: 'Let\'s Know You',
                      icon: Icons.person_add,
                      color: Colors.indigo,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateAccountPage())),
                    ),
                    _FeatureItem(
                      title: 'Help & Support',
                      subtitle: 'Talk to Developer',
                      icon: Icons.help_outline,
                      color: Colors.blueGrey,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HelpPage())),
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

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
      ],
    );
  }

  Widget _buildFeatureGrid(BuildContext context, List<_FeatureItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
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
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.icon,
                  size: 32,
                  color: item.color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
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