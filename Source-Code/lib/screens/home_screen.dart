import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final ProgressStore store;
  final void Function(int tabIndex) onNavigateTab;
  final VoidCallback? onOpenMenu;

  const HomeScreen({
    super.key,
    required this.store,
    required this.onNavigateTab,
    this.onOpenMenu,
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
        leading: onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: onOpenMenu,
              )
            : null,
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
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                // 1. Welcome Hero Banner with Get Started Button
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryBlue.withValues(alpha: 0.24),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -12,
                        top: -12,
                        child: Icon(
                          Icons.shield_rounded,
                          size: 132,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.verified_user_rounded, color: Colors.white, size: 14),
                                SizedBox(width: 6),
                                Text(
                                  'WELCOME TO SHIELDA',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Your trusted guide to\ncyber safety & lawful action.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              height: 1.22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 560),
                            child: Text(
                              'Lack of clear awareness can lead to confusion or costly mistakes online. '
                              'SHIELDA equips you with simple explanations, real-world examples, and practical legal steps.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.90),
                                fontSize: 14,
                                height: 1.48,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () => onNavigateTab(1),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: AppColors.primaryBlue,
                                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                                ),
                                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                                label: const Text(
                                  'Get Started',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => onNavigateTab(5),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: BorderSide(color: Colors.white.withValues(alpha: 0.7)),
                                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                ),
                                icon: const Icon(Icons.shield_outlined, size: 18),
                                label: const Text('Resources'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 2. Cyber Safety Introduction Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.skyTint,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.policy_rounded,
                                color: AppColors.primaryBlue,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                'Why Cyber Safety Matters',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Digital threats like phishing messages, payment scams, identity impersonation, '
                          'and online harassment can affect anyone. Understanding warning signs early helps '
                          'you stay calm, preserve evidence, and take the right lawful steps without panic.',
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            color: isDark ? Colors.white.withValues(alpha: 0.85) : AppColors.slateText,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _PillarChip(icon: Icons.visibility_rounded, label: 'Spot Threats Early'),
                            _PillarChip(icon: Icons.gavel_rounded, label: 'Know Lawful Steps'),
                            _PillarChip(icon: Icons.offline_pin_rounded, label: 'Offline Ready'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // 3. Learning Options
                const SectionHeader(title: 'Learning Options'),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 600;
                    final cards = [
                      _LearningOptionCard(
                        icon: Icons.menu_book_rounded,
                        title: 'Topic Guides',
                        subtitle: '$totalTopics clear lessons with real-world examples',
                        badge: 'READ',
                        onTap: () => onNavigateTab(1),
                      ),
                      _LearningOptionCard(
                        icon: Icons.quiz_rounded,
                        title: 'Knowledge Quiz',
                        subtitle: '${ShieldaData.quizQuestions.length} scenario questions with instant tips',
                        badge: 'TEST',
                        onTap: () => onNavigateTab(4),
                      ),
                      _LearningOptionCard(
                        icon: Icons.checklist_rounded,
                        title: 'Resources',
                        subtitle: 'Action checklist, glossary & helplines',
                        badge: 'GUIDE',
                        onTap: () => onNavigateTab(5),
                      ),
                    ];

                    if (isCompact) {
                      return Column(
                        children: [
                          cards[0],
                          const SizedBox(height: 10),
                          cards[1],
                          const SizedBox(height: 10),
                          cards[2],
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: cards[0]),
                        const SizedBox(width: 12),
                        Expanded(child: cards[1]),
                        const SizedBox(width: 12),
                        Expanded(child: cards[2]),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Progress & Best Score Summary
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 520;
                    final progressCard = _MetricCard(
                      icon: Icons.school_rounded,
                      label: 'Your Progress',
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
                      onTap: () => onNavigateTab(4),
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

                const SizedBox(height: 24),

                // 4. Featured Topics
                SectionHeader(
                  title: 'Featured Topics',
                  actionLabel: 'View all',
                  onAction: () => onNavigateTab(1),
                ),
                const SizedBox(height: 10),
                ...ShieldaData.topics.take(3).map(
                  (topic) {
                    final completed = store.isTopicCompleted(topic.id);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => TopicDetailScreen(
                                  topic: topic,
                                  store: store,
                                  onTestTopic: () {
                                    Navigator.of(context).pop();
                                    onNavigateTab(4);
                                  },
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: completed ? AppColors.successBg : AppColors.skyTint,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    completed ? Icons.check_circle_rounded : topic.icon,
                                    color: completed ? AppColors.successGreen : AppColors.primaryBlue,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.skyTint,
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              topic.category,
                                              style: const TextStyle(
                                                color: AppColors.primaryBlue,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            topic.readTime,
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: AppColors.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        topic.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15.5,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        topic.shortSummary,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 13,
                                          height: 1.4,
                                          color: isDark
                                              ? Colors.white.withValues(alpha: 0.8)
                                              : AppColors.slateText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Padding(
                                  padding: EdgeInsets.only(top: 12),
                                  child: Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppColors.mutedText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 10),

                // Daily Safety Tip
                InfoCallout(
                  icon: Icons.lightbulb_rounded,
                  title: 'Daily Cyber Safety Tip',
                  body: dailyTip,
                  backgroundColor: isDark ? const Color(0xFF193552) : AppColors.skyTint,
                  accentColor: isDark ? const Color(0xFF63B3ED) : AppColors.primaryBlue,
                ),

                const SizedBox(height: 12),

                // Educational Disclaimer
                const InfoCallout(
                  icon: Icons.info_outline_rounded,
                  title: 'Educational Disclaimer',
                  body:
                      'SHIELDA provides general cyber safety and legal awareness education. '
                      'It is not formal legal advice. For active incidents, contact official authorities or a qualified legal professional.',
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

class _PillarChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PillarChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.skyTint,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderBlue),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primaryBlue),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _LearningOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String badge;
  final VoidCallback onTap;

  const _LearningOptionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.skyTint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: AppColors.primaryBlue, size: 22),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: AppColors.primaryBlue,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.4,
                  color: isDark ? Colors.white.withValues(alpha: 0.78) : AppColors.slateText,
                ),
              ),
            ],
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
