import 'package:flutter/material.dart';
import '../models/cyber_models.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TopicDetailScreen extends StatelessWidget {
  final CyberTopic topic;
  final ProgressStore store;
  final VoidCallback onTestTopic;

  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.store,
    required this.onTestTopic,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final completed = store.isTopicCompleted(topic.id);
        final bookmarked = store.isTopicBookmarked(topic.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(topic.category),
            actions: [
              IconButton(
                tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark topic',
                onPressed: () => store.toggleTopicBookmark(topic.id),
                icon: Icon(
                  bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: bookmarked ? AppColors.primaryBlue : null,
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                  children: [
                    // Topic Header Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(topic.icon, color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topic.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${topic.category} • ${topic.readTime}',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.85),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Explanation
                    const SectionHeader(title: 'Understanding the Issue'),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          topic.explanation,
                          style: const TextStyle(fontSize: 14.5, height: 1.55),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Key Points
                    const SectionHeader(title: 'Key Safety Points'),
                    const SizedBox(height: 8),
                    _BulletCard(
                      items: topic.keyPoints,
                      icon: Icons.check_circle_outline_rounded,
                      iconColor: AppColors.secondaryBlue,
                    ),

                    const SizedBox(height: 18),

                    // Real-World Examples
                    const SectionHeader(title: 'Real-World Examples'),
                    const SizedBox(height: 8),
                    ...topic.examples.map(
                      (example) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.cases_outlined,
                                      size: 18,
                                      color: AppColors.primaryBlue,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        example.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  example.scenario,
                                  style: const TextStyle(fontSize: 13.5, height: 1.45),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.warningBg,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    'Warning signs: ${example.warningSigns}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.deepNavy,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.successBg,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    'Lawful next step: ${example.lawfulStep}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.deepNavy,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Lawful Next Steps
                    const SectionHeader(title: 'Possible Lawful Next Steps'),
                    const SizedBox(height: 8),
                    _BulletCard(
                      items: topic.lawfulNextSteps,
                      icon: Icons.gavel_rounded,
                      iconColor: AppColors.successGreen,
                      numbered: true,
                    ),

                    const SizedBox(height: 18),

                    // What to Avoid
                    const SectionHeader(title: 'What to Avoid'),
                    const SizedBox(height: 8),
                    _BulletCard(
                      items: topic.avoidList,
                      icon: Icons.block_rounded,
                      iconColor: AppColors.dangerRed,
                    ),

                    const SizedBox(height: 18),

                    InfoCallout(
                      icon: Icons.balance_rounded,
                      title: 'Legal Awareness Note',
                      body: topic.legalNote,
                      backgroundColor: AppColors.skyTint,
                      accentColor: AppColors.primaryBlue,
                    ),

                    const SizedBox(height: 22),

                    // Action Buttons
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => store.toggleTopicCompleted(topic.id),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                completed ? AppColors.successGreen : AppColors.primaryBlue,
                          ),
                          icon: Icon(
                            completed ? Icons.check_circle_rounded : Icons.done_all_rounded,
                          ),
                          label: Text(completed ? 'Marked as Read' : 'Mark as Read'),
                        ),
                        OutlinedButton.icon(
                          onPressed: onTestTopic,
                          icon: const Icon(Icons.quiz_outlined),
                          label: const Text('Test This Topic'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BulletCard extends StatelessWidget {
  final List<String> items;
  final IconData icon;
  final Color iconColor;
  final bool numbered;

  const _BulletCard({
    required this.items,
    required this.icon,
    required this.iconColor,
    this.numbered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(items.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (numbered)
                    Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: iconColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    )
                  else
                    Icon(icon, color: iconColor, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      items[index],
                      style: const TextStyle(fontSize: 14, height: 1.45),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
