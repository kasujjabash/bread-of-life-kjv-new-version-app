import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:kjv/widgets/banner_ad_widget.dart';
import 'package:kjv/services/reading_progress_service.dart';
import 'package:google_fonts/google_fonts.dart';

class LearningPlanPage extends StatefulWidget {
  const LearningPlanPage({super.key});

  @override
  State<LearningPlanPage> createState() => _LearningPlanPageState();
}

class _LearningPlanPageState extends State<LearningPlanPage>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  Map<String, dynamic>? progressData;
  bool isLoading = true;
  
  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _loadProgressData();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProgressData() async {
    final data = await ReadingProgressService.getReadingStats();
    setState(() {
      progressData = data;
      isLoading = false;
    });
    _progressController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learning Plan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Search Section
                        _buildSearchSection(context),
                        const SizedBox(height: 24),

                        // Search Results or Main Content
                        if (_isSearching) ...[
                          _buildSearchResults(context),
                        ] else ...[
                          // Main Progress Circle
                          _buildMainProgress(context),
                          const SizedBox(height: 32),

                          // Learning Path Cards
                          _buildLearningPaths(context),
                          const SizedBox(height: 32),

                          // Quick Stats
                          _buildQuickStats(context),
                          const SizedBox(height: 20),
                        ],
                      ],
                    ),
                  ),
          ),

          // Banner Ad
          const SafeArea(
            child: BannerAdWidget(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainProgress(BuildContext context) {
    if (progressData == null) return const SizedBox.shrink();

    final bookProgress = progressData!['bookProgress'] as double;
    final booksRead = progressData!['booksRead'] as int;
    final totalBooks = progressData!['totalBooks'] as int;
    final achievement =
        ReadingProgressService.getAchievementLevel(bookProgress);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.withOpacity(0.1),
            Colors.indigo.withOpacity(0.05),
          ],
        ),
        border: Border.all(
          color: Colors.blue.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Text(
            'Your Bible Journey',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
          ),
          const SizedBox(height: 24),

          // Animated Progress Circle
          SizedBox(
            width: 200,
            height: 200,
            child: AnimatedBuilder(
              animation: _progressController,
              builder: (context, child) {
                return CustomPaint(
                  painter: ProgressCirclePainter(
                    progress: (bookProgress / 100) * _progressController.value,
                    strokeWidth: 12,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    progressColor: Colors.blue,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${(bookProgress * _progressController.value).toInt()}%',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                        ),
                        Text(
                          'Complete',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              achievement,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$booksRead of $totalBooks books read',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningPaths(BuildContext context) {
    final paths = [
      {
        'title': 'New Testament Journey',
        'description': 'Start with the Gospels and Paul\'s letters',
        'books': ['Matthew', 'Mark', 'Luke', 'John', 'Romans'],
        'icon': Icons.auto_stories,
      },
      {
        'title': 'Old Testament Wisdom',
        'description': 'Explore Psalms, Proverbs, and Ecclesiastes',
        'books': ['Psalms', 'Proverbs', 'Ecclesiastes', 'Job'],
        'icon': Icons.lightbulb,
      },
      {
        'title': 'Biblical History',
        'description': 'From Genesis through the Kings',
        'books': ['Genesis', 'Exodus', '1 Samuel', '2 Samuel'],
        'icon': Icons.history_edu,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended Learning Paths',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        ...paths.map((path) => _buildPathCard(context, path)),
      ],
    );
  }

  Widget _buildPathCard(BuildContext context, Map<String, dynamic> path) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  path['icon'] as IconData,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      path['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      path['description'] as String,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const SizedBox(height: 16),

          // Books list
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: (path['books'] as List<String>)
                .map((book) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceVariant
                            .withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        book,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    if (progressData == null) return const SizedBox.shrink();

    final stats = [
      {
        'title': 'Verses Read',
        'value': progressData!['versesRead'].toString(),
        'total': progressData!['totalVerses'].toString(),
        'icon': Icons.format_quote,
      },
      {
        'title': 'Chapters',
        'value': progressData!['chaptersRead'].toString(),
        'total': progressData!['totalChapters'].toString(),
        'icon': Icons.article,
      },
      {
        'title': 'Reading Time',
        'value': progressData!['totalReadingTimeHours'],
        'total': 'hours',
        'icon': Icons.access_time,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Statistics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: stats
              .map((stat) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceVariant
                            .withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Theme.of(context)
                              .colorScheme
                              .outline
                              .withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            stat['icon'] as IconData,
                            color: Theme.of(context).colorScheme.primary,
                            size: 24,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            stat['value'] as String,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          Text(
                            stat['total'] as String,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stat['title'] as String,
                            textAlign: TextAlign.center,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

// Custom painter for animated progress circle
class ProgressCirclePainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;

  ProgressCirclePainter({
    required this.progress,
    required this.strokeWidth,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
