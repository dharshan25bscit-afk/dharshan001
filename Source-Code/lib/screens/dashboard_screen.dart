import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  final ProgressStore store;
  final VoidCallback? onOpenMenu;
  final void Function(int index) onNavigateTab;
  final void Function(String topicId) onStartTopicQuiz;

  const DashboardScreen({
    super.key,
    required this.store,
    this.onOpenMenu,
    required this.onNavigateTab,
    required this.onStartTopicQuiz,
  });

  @override
  Widget build(BuildContext context) {
    final allTopics = ShieldaData.topics;
    final completedList = allTopics.where((t) => store.isTopicCompleted(t.id)).toList();
    final recommendedList = allTopics.where((t) => !store.isTopicCompleted(t.id)).toList();
    final totalTopics = allTopics.length;
    final progress = totalTopics == 0 ? 0.0 : completedList.length / totalTopics;
    final bestPercent = store.bestQuizTotal == 0
        ? 0
        : ((store.bestQuizScore / store.bestQuizTotal) * 100).round();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: onOpenMenu,
              )
            : null,
        title: const Text('Dashboard'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                // 1. Learning Progress Overview Banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.insights_rounded, color: Colors.white, size: 22),
                          SizedBox(width: 8),
                          Text(
                            'LEARNING PROGRESS',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${(progress * 100).round()}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                              height: 1,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                '${completedList.length} of $totalTopics awareness topics completed',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          backgroundColor: Colors.white.withValues(alpha: 0.24),
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          _HeroPill(
                            icon: Icons.check_circle_rounded,
                            label: '${completedList.length} Completed',
                          ),
                          _HeroPill(
                            icon: Icons.bookmark_rounded,
                            label: '${store.bookmarkedTopics.length} Saved',
                          ),
                          _HeroPill(
                            icon: Icons.quiz_rounded,
                            label: '${store.quizAttemptsCount} Quizzes',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Overall Learning Achievements
                const SectionHeader(title: 'Learning Achievements'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _AchievementBadge(
                      icon: Icons.flag_rounded,
                      title: 'First Step',
                      unlocked: completedList.isNotEmpty,
                    ),
                    _AchievementBadge(
                      icon: Icons.explore_rounded,
                      title: 'Safety Explorer',
                      unlocked: completedList.length >= 3,
                    ),
                    _AchievementBadge(
                      icon: Icons.workspace_premium_rounded,
                      title: 'Cyber Guardian',
                      unlocked: totalTopics > 0 && completedList.length >= totalTopics,
                    ),
                    _AchievementBadge(
                      icon: Icons.quiz_rounded,
                      title: 'Quiz Starter',
                      unlocked: store.quizAttemptsCount >= 1,
                    ),
                    _AchievementBadge(
                      icon: Icons.verified_rounded,
                      title: 'Sharp Defender',
                      unlocked: bestPercent >= 80 && store.bestQuizTotal > 0,
                    ),
                    _AchievementBadge(
                      icon: Icons.checklist_rounded,
                      title: 'Prepared Citizen',
                      unlocked: store.checkedSteps.length >= ShieldaData.emergencyChecklist.length,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 2. Quiz Scores Summary
                SectionHeader(
                  title: 'Quiz Scores',
                  actionLabel: 'Take Quiz',
                  onAction: () => onNavigateTab(5),
                ),
                const SizedBox(height: 8),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 560;
                    final bestCard = _StatCard(
                      icon: Icons.emoji_events_rounded,
                      label: 'Best Overall Score',
                      value: store.bestQuizTotal == 0
                          ? '--'
                          : '${store.bestQuizScore} / ${store.bestQuizTotal}',
                      subtitle: store.bestQuizTotal == 0
                          ? 'Complete an All Topics quiz'
                          : '$bestPercent% accuracy',
                      accentColor: AppColors.primaryBlue,
                    );
                    final attemptsCard = _StatCard(
                      icon: Icons.history_rounded,
                      label: 'Quizzes Taken',
                      value: '${store.quizAttemptsCount}',
                      subtitle: store.quizHistory.isEmpty
                          ? 'No attempts recorded yet'
                          : 'Latest: ${store.quizHistory.first.score}/${store.quizHistory.first.total} (${store.quizHistory.first.percentage}%)',
                      accentColor: AppColors.secondaryBlue,
                    );

                    if (isCompact) {
                      return Column(
                        children: [
                          bestCard,
                          const SizedBox(height: 10),
                          attemptsCard,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: bestCard),
                        const SizedBox(width: 12),
                        Expanded(child: attemptsCard),
                      ],
                    );
                  },
                ),

                if (store.quizHistory.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recent Attempts',
                            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                          ),
                          const SizedBox(height: 10),
                          ...store.quizHistory.map(
                            (attempt) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: attempt.percentage >= 70
                                          ? AppColors.successBg
                                          : AppColors.skyTint,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${attempt.percentage}%',
                                      style: TextStyle(
                                        color: attempt.percentage >= 70
                                            ? AppColors.successGreen
                                            : AppColors.primaryBlue,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      attempt.label,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${attempt.score} / ${attempt.total}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.mutedText,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 22),

                // 3. Completed Topics
                SectionHeader(
                  title: 'Completed Topics (${completedList.length})',
                  actionLabel: 'Browse Learn',
                  onAction: () => onNavigateTab(2),
                ),
                const SizedBox(height: 8),
                if (completedList.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.skyTint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.menu_book_rounded, color: AppColors.primaryBlue),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'No topics completed yet. Open any guide in Learn and tap "Mark as Read" to track your progress here.',
                              style: TextStyle(fontSize: 13.5, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: completedList
                        .map(
                          (topic) => ActionChip(
                            avatar: const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.successGreen,
                              size: 18,
                            ),
                            backgroundColor: AppColors.successBg,
                            label: Text(
                              topic.title,
                              style: const TextStyle(
                                color: AppColors.deepNavy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => TopicDetailScreen(
                                    topic: topic,
                                    store: store,
                                    onTestTopic: () {
                                      Navigator.of(context).pop();
                                      onStartTopicQuiz(topic.id);
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),

                const SizedBox(height: 22),

                // 4. Recommended Topics
                const SectionHeader(title: 'Recommended Topics'),
                const SizedBox(height: 8),
                if (recommendedList.isEmpty)
                  const InfoCallout(
                    icon: Icons.celebration_rounded,
                    title: 'All Topics Completed!',
                    body:
                        'You have read every cyber safety guide in SHIELDA. Revisit any topic or retake the quiz to stay sharp.',
                    backgroundColor: AppColors.successBg,
                    accentColor: AppColors.successGreen,
                  )
                else
                  ...recommendedList.take(3).map(
                    (topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.skyTint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(topic.icon, color: AppColors.primaryBlue),
                          ),
                          title: Text(
                            topic.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '${topic.category} • ${topic.readTime} — ${topic.shortSummary}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.35,
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.78)
                                    : AppColors.slateText,
                              ),
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => TopicDetailScreen(
                                  topic: topic,
                                  store: store,
                                  onTestTopic: () {
                                    Navigator.of(context).pop();
                                    onStartTopicQuiz(topic.id);
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 18),

                // 5. Safety Awareness Tips
                SectionHeader(
                  title: 'Safety Awareness Tips',
                  actionLabel: 'All tips',
                  onAction: () => onNavigateTab(4),
                ),
                const SizedBox(height: 8),
                ...ShieldaData.dailyTips.take(3).map(
                  (tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InfoCallout(
                      icon: Icons.lightbulb_rounded,
                      title: 'Stay Alert',
                      body: tip,
                      backgroundColor: isDark ? const Color(0xFF193552) : AppColors.skyTint,
                      accentColor: isDark ? const Color(0xFF63B3ED) : AppColors.primaryBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String subtitle;
  final Color accentColor;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accentColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mutedText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool unlocked;

  const _AchievementBadge({
    required this.icon,
    required this.title,
    required this.unlocked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: unlocked ? AppColors.successBg : AppColors.skyTint.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: unlocked ? AppColors.successGreen.withValues(alpha: 0.45) : AppColors.borderBlue,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            unlocked ? icon : Icons.lock_outline_rounded,
            size: 16,
            color: unlocked ? AppColors.successGreen : AppColors.mutedText,
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: unlocked ? AppColors.deepNavy : AppColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}
