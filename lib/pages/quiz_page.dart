// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:kjv/widgets/quiz_question_card.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';
import 'package:provider/provider.dart';
import 'package:kjv/providers/quiz_provider.dart';
import 'package:kjv/pages/quiz_page_widgets.dart';
import 'package:kjv/services/highlight_service.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  bool _isHighlighted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadHighlight();
  }

  Future<void> _loadHighlight() async {
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    final reference = quizProvider.bibleReference;
    if (reference.isNotEmpty) {
      final highlighted = await HighlightService.isHighlighted(reference);
      if (mounted) {
        setState(() {
          _isHighlighted = highlighted;
        });
      }
    }
  }

  Future<void> _toggleHighlight(String reference) async {
    if (_isHighlighted) {
      await HighlightService.removeHighlight(reference);
    } else {
      await HighlightService.saveHighlight(reference);
    }
    setState(() {
      _isHighlighted = !_isHighlighted;
    });
  }

  late AnimationController _progressController;
  late AnimationController _fadeController;
  late Animation<double> _progressAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizProvider>(
      builder: (context, quizProvider, child) {
        final quiz = quizProvider.currentQuiz;
        final progress = (quizProvider.currentQuestionIndex + 1) /
            quizProvider.quizzes.length;

        // Update progress animation
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _progressController.animateTo(progress);
        });

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  Container(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          style: IconButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.surface,
                            foregroundColor:
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                'Bible Quiz Challenge',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                              ),
                              Text(
                                'Test Your Biblical Knowledge',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.7),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              _showRestartDialog(context, quizProvider),
                          icon: const Icon(Icons.refresh),
                          style: IconButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.surface,
                            foregroundColor:
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Progress Section
                  QuizProgressSection(
                    progressAnimation: _progressAnimation,
                    progress: progress,
                    currentQuestionIndex: quizProvider.currentQuestionIndex,
                    totalQuestions: quizProvider.quizzes.length,
                  ),

                  const SizedBox(height: 20),

                  // Main Content
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Question Card
                            QuizQuestionCard(question: quiz.question),

                            const SizedBox(height: 24),

                            // Options
                            ...quiz.options.asMap().entries.map((entry) {
                              final index = entry.key;
                              final option = entry.value;
                              final isSelected =
                                  quizProvider.selectedAnswerIndex == index;
                              final isCorrect =
                                  index == quiz.correctAnswerIndex;
                              final hasAnswered =
                                  quizProvider.selectedAnswerIndex != null;

                              Color? cardColor;
                              Color? borderColor;
                              IconData? icon;

                              if (hasAnswered) {
                                if (isSelected && isCorrect) {
                                  cardColor = Colors.green.withOpacity(0.1);
                                  borderColor = Colors.green;
                                  icon = Icons.check_circle;
                                } else if (isSelected && !isCorrect) {
                                  cardColor = Theme.of(context)
                                      .colorScheme
                                      .error
                                      .withOpacity(0.1);
                                  borderColor =
                                      Theme.of(context).colorScheme.error;
                                  icon = Icons.cancel;
                                } else if (!isSelected && isCorrect) {
                                  cardColor = Colors.green.withOpacity(0.05);
                                  borderColor = Colors.green.withOpacity(0.7);
                                  icon = Icons.check_circle_outline;
                                }
                              }

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: Material(
                                  borderRadius: BorderRadius.circular(16),
                                  color: cardColor ??
                                      Theme.of(context).colorScheme.surface,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(16),
                                    onTap: hasAnswered
                                        ? null
                                        : () {
                                            quizProvider.checkAnswer(index);
                                            _animateToNext();
                                          },
                                    child: Container(
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: borderColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .outline
                                                  .withOpacity(0.2),
                                          width: borderColor != null ? 2 : 1,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              color: borderColor
                                                      ?.withOpacity(0.2) ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary
                                                      .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Center(
                                              child: Text(
                                                String.fromCharCode(
                                                    65 + index), // A, B, C, D
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: borderColor ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Text(
                                              option,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onSurface,
                                                  ),
                                            ),
                                          ),
                                          if (icon != null) ...[
                                            const SizedBox(width: 12),
                                            Icon(
                                              icon,
                                              color: borderColor,
                                              size: 24,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),

                            const SizedBox(height: 24),

                            // Feedback Section
                            if (quizProvider.feedback.isNotEmpty) ...[
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color:
                                      quizProvider.feedback == 'Correct Answer!'
                                          ? Colors.green.withOpacity(0.1)
                                          : Theme.of(context)
                                              .colorScheme
                                              .error
                                              .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: quizProvider.feedback ==
                                            'Correct Answer!'
                                        ? Colors.green
                                        : Theme.of(context).colorScheme.error,
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          quizProvider.feedback ==
                                                  'Correct Answer!'
                                              ? Icons.check_circle
                                              : Icons.info_outline,
                                          color: quizProvider.feedback ==
                                                  'Correct Answer!'
                                              ? Colors.green
                                              : Theme.of(context)
                                                  .colorScheme
                                                  .error,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            quizProvider.feedback,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: quizProvider.feedback ==
                                                      'Correct Answer!'
                                                  ? Colors.green
                                                  : Theme.of(context)
                                                      .colorScheme
                                                      .error,
                                            ),
                                            overflow: TextOverflow.visible,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (quizProvider
                                        .explanation.isNotEmpty) ...[
                                      const SizedBox(height: 12),
                                      Text(
                                        quizProvider.explanation,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                        overflow: TextOverflow.visible,
                                        softWrap: true,
                                      ),
                                    ],
                                    if (quizProvider
                                        .bibleReference.isNotEmpty) ...[
                                      const SizedBox(height: 8),
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .surface,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: GestureDetector(
                                          onTap: () async {
                                            await _toggleHighlight(
                                                quizProvider.bibleReference);
                                          },
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  quizProvider.bibleReference,
                                                  style: TextStyle(
                                                    fontStyle: FontStyle.italic,
                                                    fontSize: 14,
                                                    color: _isHighlighted
                                                        ? Theme.of(context)
                                                            .colorScheme
                                                            .secondary
                                                        : Theme.of(context)
                                                            .colorScheme
                                                            .primary,
                                                    fontWeight: _isHighlighted
                                                        ? FontWeight.bold
                                                        : FontWeight.normal,
                                                    decoration: _isHighlighted
                                                        ? TextDecoration
                                                            .underline
                                                        : null,
                                                  ),
                                                  overflow:
                                                      TextOverflow.visible,
                                                  softWrap: true,
                                                ),
                                              ),
                                              Icon(
                                                _isHighlighted
                                                    ? Icons.star
                                                    : Icons.star_border,
                                                color: _isHighlighted
                                                    ? Theme.of(context)
                                                        .colorScheme
                                                        .secondary
                                                    : Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],

                            // Navigation Button
                            if (quizProvider.selectedAnswerIndex != null) ...[
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (quizProvider.currentQuestionIndex <
                                        quizProvider.quizzes.length - 1) {
                                      quizProvider.nextQuestion();
                                      _animateToNext();
                                    } else {
                                      _showCompletionDialog(
                                          context, quizProvider);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Theme.of(context).colorScheme.primary,
                                    foregroundColor:
                                        Theme.of(context).colorScheme.onPrimary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        quizProvider.currentQuestionIndex <
                                                quizProvider.quizzes.length - 1
                                            ? 'Next Question'
                                            : 'Complete Quiz',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        quizProvider.currentQuestionIndex <
                                                quizProvider.quizzes.length - 1
                                            ? Icons.arrow_forward
                                            : Icons.check,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Banner Ad at the bottom
                  const SafeArea(
                    child: BannerAdWidget(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _animateToNext() {
    _fadeController.reset();
    _fadeController.forward();
  }

  void _showRestartDialog(BuildContext context, QuizProvider quizProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Restart Quiz?'),
          content: const Text(
              'Are you sure you want to restart the quiz? Your current progress will be lost.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                quizProvider.resetQuiz();
                _animateToNext();
              },
              child: const Text('Restart'),
            ),
          ],
        );
      },
    );
  }

  void _showCompletionDialog(BuildContext context, QuizProvider quizProvider) {
    final score = quizProvider.score;
    final total = quizProvider.quizzes.length;
    final percentage = (score / total * 100).round();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                percentage >= 80 ? Icons.celebration : Icons.lightbulb_outline,
                color: percentage >= 80
                    ? Theme.of(context).colorScheme.secondary
                    : Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 12),
              const Text('Quiz Complete!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Your Score: $score/$total',
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: percentage >= 80
                      ? Theme.of(context).colorScheme.primary
                      : percentage >= 60
                          ? Theme.of(context).colorScheme.tertiary
                          : Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                percentage >= 80
                    ? 'Excellent! You know your Bible well!'
                    : percentage >= 60
                        ? 'Good job! Keep studying!'
                        : 'Keep reading and learning!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('Exit'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                quizProvider.resetQuiz();
                _animateToNext();
              },
              child: const Text('Try Again'),
            ),
          ],
        );
      },
    );
  }
}
