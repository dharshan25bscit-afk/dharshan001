import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../models/cyber_models.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class QuizScreen extends StatefulWidget {
  final ProgressStore store;
  final String? initialTopicId;
  final VoidCallback? onTopicFilterConsumed;
  final VoidCallback? onOpenMenu;

  const QuizScreen({
    super.key,
    required this.store,
    this.initialTopicId,
    this.onTopicFilterConsumed,
    this.onOpenMenu,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String _selectedTopicId = 'all';
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;
  final Map<String, int> _answers = {};

  @override
  void didUpdateWidget(covariant QuizScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTopicId != null &&
        widget.initialTopicId != oldWidget.initialTopicId) {
      setState(() {
        _selectedTopicId = widget.initialTopicId!;
        _resetQuizState();
      });
      widget.onTopicFilterConsumed?.call();
    }
  }

  List<QuizQuestion> get _activeQuestions {
    if (_selectedTopicId == 'all') return ShieldaData.quizQuestions;
    final filtered = ShieldaData.quizQuestions
        .where((q) => q.topicId == _selectedTopicId)
        .toList();
    return filtered.isEmpty ? ShieldaData.quizQuestions : filtered;
  }

  void _resetQuizState() {
    _currentIndex = 0;
    _selectedOption = null;
    _score = 0;
    _finished = false;
    _answers.clear();
  }

  void _selectAnswer(int index, QuizQuestion question) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _answers[question.id] = index;
      if (index == question.correctIndex) {
        _score += 1;
      }
    });
  }

  Future<void> _nextQuestion(List<QuizQuestion> questions) async {
    if (_currentIndex + 1 >= questions.length) {
      final topicLabel = _selectedTopicId == 'all'
          ? 'All Topics'
          : ShieldaData.topics
              .firstWhere(
                (t) => t.id == _selectedTopicId,
                orElse: () => ShieldaData.topics.first,
              )
              .category;
      await widget.store.recordQuizScore(
        _score,
        questions.length,
        label: topicLabel,
        updateBest: _selectedTopicId == 'all',
      );
      setState(() => _finished = true);
    } else {
      setState(() {
        _currentIndex += 1;
        _selectedOption = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final questions = _activeQuestions;
    final currentQuestion = questions[_currentIndex.clamp(0, questions.length - 1)];
    final progress = (_currentIndex + (_selectedOption != null ? 1 : 0)) / questions.length;

    return Scaffold(
      appBar: AppBar(
        leading: widget.onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: widget.onOpenMenu,
              )
            : null,
        title: const Text('Quiz'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                // Topic filter chips
                SizedBox(
                  height: 42,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChoiceChip(
                        label: const Text('All Topics'),
                        selected: _selectedTopicId == 'all',
                        onSelected: (_) {
                          setState(() {
                            _selectedTopicId = 'all';
                            _resetQuizState();
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      ...ShieldaData.topics
                          .where((t) =>
                              ShieldaData.quizQuestions.any((q) => q.topicId == t.id))
                          .map(
                            (topic) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(topic.category),
                                selected: _selectedTopicId == topic.id,
                                onSelected: (_) {
                                  setState(() {
                                    _selectedTopicId = topic.id;
                                    _resetQuizState();
                                  });
                                },
                              ),
                            ),
                          ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                if (_finished) ...[
                  _ResultCard(
                    score: _score,
                    total: questions.length,
                    bestScore: widget.store.bestQuizScore,
                    bestTotal: widget.store.bestQuizTotal,
                    onRetry: () => setState(_resetQuizState),
                    onAllTopics: () {
                      setState(() {
                        _selectedTopicId = 'all';
                        _resetQuizState();
                      });
                    },
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Assessment Review & Explanations',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(questions.length, (i) {
                    final q = questions[i];
                    final chosen = _answers[q.id];
                    final isRight = chosen == q.correctIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    isRight ? Icons.check_circle_rounded : Icons.cancel_rounded,
                                    color: isRight ? AppColors.successGreen : AppColors.dangerRed,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Q${i + 1}. ${q.question}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13.5,
                                        height: 1.35,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (!isRight && chosen != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    'Your answer: ${q.options[chosen]}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.dangerRed,
                                    ),
                                  ),
                                ),
                              Text(
                                'Correct answer: ${q.options[q.correctIndex]}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.successGreen,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                q.explanation,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  height: 1.4,
                                  color: AppColors.slateText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ]
                else ...[
                  // Progress Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_currentIndex + 1} of ${questions.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      Text(
                        'Score: $_score',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.skyTint,
                      color: AppColors.secondaryBlue,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Question Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        currentQuestion.question,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Options
                  ...List.generate(currentQuestion.options.length, (idx) {
                    final isAnswered = _selectedOption != null;
                    final isSelected = _selectedOption == idx;
                    final isCorrect = idx == currentQuestion.correctIndex;

                    Color bgColor = Theme.of(context).cardTheme.color ?? Colors.white;
                    Color borderColor = AppColors.borderBlue;
                    IconData? trailingIcon;
                    Color? iconColor;

                    if (isAnswered) {
                      if (isCorrect) {
                        bgColor = AppColors.successBg;
                        borderColor = AppColors.successGreen;
                        trailingIcon = Icons.check_circle_rounded;
                        iconColor = AppColors.successGreen;
                      } else if (isSelected && !isCorrect) {
                        bgColor = AppColors.dangerBg;
                        borderColor = AppColors.dangerRed;
                        trailingIcon = Icons.cancel_rounded;
                        iconColor = AppColors.dangerRed;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: isAnswered ? null : () => _selectAnswer(idx, currentQuestion),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: borderColor, width: isAnswered && (isCorrect || isSelected) ? 1.6 : 1),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: isAnswered && isCorrect
                                        ? AppColors.successGreen
                                        : isAnswered && isSelected
                                            ? AppColors.dangerRed
                                            : AppColors.skyTint,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    String.fromCharCode(65 + idx),
                                    style: TextStyle(
                                      color: isAnswered && (isCorrect || isSelected)
                                          ? Colors.white
                                          : AppColors.primaryBlue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    currentQuestion.options[idx],
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      height: 1.35,
                                      color: isAnswered && (isCorrect || isSelected)
                                          ? AppColors.deepNavy
                                          : null,
                                    ),
                                  ),
                                ),
                                if (trailingIcon != null) ...[
                                  const SizedBox(width: 8),
                                  Icon(trailingIcon, color: iconColor, size: 22),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),

                  if (_selectedOption != null) ...[
                    const SizedBox(height: 8),
                    InfoCallout(
                      icon: _selectedOption == currentQuestion.correctIndex
                          ? Icons.verified_rounded
                          : Icons.lightbulb_outline_rounded,
                      title: _selectedOption == currentQuestion.correctIndex
                          ? 'Correct!'
                          : 'Good to know',
                      body: currentQuestion.explanation,
                      backgroundColor: _selectedOption == currentQuestion.correctIndex
                          ? AppColors.successBg
                          : AppColors.skyTint,
                      accentColor: _selectedOption == currentQuestion.correctIndex
                          ? AppColors.successGreen
                          : AppColors.primaryBlue,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _nextQuestion(questions),
                        icon: Icon(
                          _currentIndex + 1 >= questions.length
                              ? Icons.flag_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(
                          _currentIndex + 1 >= questions.length
                              ? 'View Results'
                              : 'Next Question',
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final int score;
  final int total;
  final int bestScore;
  final int bestTotal;
  final VoidCallback onRetry;
  final VoidCallback onAllTopics;

  const _ResultCard({
    required this.score,
    required this.total,
    required this.bestScore,
    required this.bestTotal,
    required this.onRetry,
    required this.onAllTopics,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : ((score / total) * 100).round();
    final message = percent >= 80
        ? 'Great awareness! You are making calm, lawful cyber safety decisions.'
        : percent >= 50
            ? 'Solid start! Review the highlighted topics to strengthen your response.'
            : 'Keep learning! Revisiting the topic examples will help build confidence.';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: AppColors.skyTint,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                color: AppColors.primaryBlue,
                size: 38,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'You scored $score / $total',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              '$percent% accuracy',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryBlue,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, height: 1.45, color: AppColors.slateText),
            ),
            if (bestTotal > 0) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.skyTint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Best overall score: $bestScore / $bestTotal',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 22),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry Quiz'),
                ),
                OutlinedButton.icon(
                  onPressed: onAllTopics,
                  icon: const Icon(Icons.layers_rounded),
                  label: const Text('All Topics Quiz'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
