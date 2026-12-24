import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final ProgressStore store;
  final void Function(int tabIndex) onNavigateTab;

  const HomeScreen({
    super.key,
    required this.store,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final totalTopics = ShieldaData.topics.length;
    final completedCount = store.completedTopics.length;
    final progress = totalTopics == 0 ? 0.0 : completedCount / totalTopics;
    final tipIndex = DateTime.now().day % ShieldaData.dailyTips.length;
    final dailyTip = ShieldaData.dailyTips[tipIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            ShieldaLogo(size: 34),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SHIELDA',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                Text(
                  'Cyber Safety & Legal Awareness',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: store.isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
            onPressed: store.toggleDarkMode,
            icon: Icon(
              store.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                // Hero Banner
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryBlue.withValues(alpha: 0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'STAY INFORMED • ACT LAWFULLY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Understand cyber threats.\nTake calm, lawful next steps.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          height: 1.25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explore clear examples, test your knowledge, and keep a concise offline safety guide at hand.',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.88),
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => onNavigateTab(1),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primaryBlue,
                            ),
                            icon: const Icon(Icons.menu_book_rounded, size: 18),
                            label: const Text('Start Learning'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => onNavigateTab(3),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(color: Colors.white.withValues(alpha: 0.65)),
                            ),
                            icon: const Icon(Icons.emergency_outlined, size: 18),
                            label: const Text('Quick Reference'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Progress & Quiz Summary Row
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 520;
                    final progressCard = _MetricCard(
                      icon: Icons.school_rounded,
                      label: 'Learning Progress',
                      value: '$completedCount / $totalTopics topics',
                      subtitle: '${(progress * 100).round()}% completed',
                      progress: progress,
                      onTap: () => onNavigateTab(1),
                    );
                    final quizCard = _MetricCard(
                      icon: Icons.emoji_events_rounded,
                      label: 'Best Quiz Score',
                      value: store.bestQuizTotal == 0
                          ? 'Not tried yet'
                          : '${store.bestQuizScore} / ${store.bestQuizTotal}',
                      subtitle: store.bestQuizTotal == 0
                          ? 'Tap to test key concepts'
                          : '${((store.bestQuizScore / store.bestQuizTotal) * 100).round()}% accuracy',
                      onTap: () => onNavigateTab(2),
                    );

                    if (isCompact) {
                      return Column(
                        children: [
                          progressCard,
                          const SizedBox(height: 12),
                          quizCard,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: progressCard),
                        const SizedBox(width: 12),
                        Expanded(child: quizCard),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Quick Actions
                const SectionHeader(title: 'Quick Actions'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.quiz_rounded,
                        title: 'Take Quiz',
                        subtitle: '10 scenario Qs',
                        onTap: () => onNavigateTab(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.checklist_rounded,
                        title: 'Action Steps',
                        subtitle: 'Emergency list',
                        onTap: () => onNavigateTab(3),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.bookmark_rounded,
                        title: 'Saved',
                        subtitle: '${store.bookmarkedTopics.length} topics',
                        onTap: () => onNavigateTab(1),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Daily Safety Tip
                InfoCallout(
                  icon: Icons.lightbulb_rounded,
                  title: 'Daily Cyber Safety Tip',
                  body: dailyTip,
                  backgroundColor: isDark ? const Color(0xFF193552) : AppColors.skyTint,
                  accentColor: isDark ? const Color(0xFF63B3ED) : AppColors.primaryBlue,
                ),

                const SizedBox(height: 22),

                // Featured Topics
                SectionHeader(
                  title: 'Featured Awareness Topics',
                  actionLabel: 'View all',
                  onAction: () => onNavigateTab(1),
                ),
                const SizedBox(height: 8),
                ...ShieldaData.topics.take(3).map(
                  (topic) {
                    final completed = store.isTopicCompleted(topic.id);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: completed ? AppColors.successBg : AppColors.skyTint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              completed ? Icons.check_circle_rounded : topic.icon,
                              color: completed ? AppColors.successGreen : AppColors.primaryBlue,
                            ),
                          ),
                          title: Text(
                            topic.title,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              topic.shortSummary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13, height: 1.35),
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
                                    onNavigateTab(2);
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 8),
                const InfoCallout(
                  icon: Icons.info_outline_rounded,
                  title: 'Educational Disclaimer',
                  body:
                      'SHIELDA provides general cyber safety and legal awareness education. It is not formal legal advice. For active incidents, contact official authorities or a qualified legal professional.',
                  backgroundColor: AppColors.warningBg,
                  accentColor: AppColors.warningAmber,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String subtitle;
  final double? progress;
  final VoidCallback onTap;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
    this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: AppColors.secondaryBlue, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mutedText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
              ),
              if (progress != null) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: AppColors.skyTint,
                    color: AppColors.secondaryBlue,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.skyTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primaryBlue, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
