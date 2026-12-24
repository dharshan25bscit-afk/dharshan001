import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import 'topic_detail_screen.dart';

class TopicsScreen extends StatefulWidget {
  final ProgressStore store;
  final void Function(String topicId) onStartTopicQuiz;
  final VoidCallback? onOpenMenu;

  const TopicsScreen({
    super.key,
    required this.store,
    required this.onStartTopicQuiz,
    this.onOpenMenu,
  });

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = <String>{
      'All',
      'Saved',
      ...ShieldaData.topics.map((t) => t.category),
    }.toList();

    final filtered = ShieldaData.topics.where((topic) {
      final matchesFilter = _selectedFilter == 'All' ||
          (_selectedFilter == 'Saved' && widget.store.isTopicBookmarked(topic.id)) ||
          topic.category == _selectedFilter;

      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          topic.title.toLowerCase().contains(q) ||
          topic.shortSummary.toLowerCase().contains(q) ||
          topic.category.toLowerCase().contains(q);

      return matchesFilter && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: widget.onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: widget.onOpenMenu,
              )
            : null,
        title: const Text('Learn'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Search topics, e.g. phishing, UPI, privacy...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final selected = _selectedFilter == cat;
                      return ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) => setState(() => _selectedFilter = cat),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: filtered.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.search_off_rounded, size: 48, color: AppColors.mutedText),
                                SizedBox(height: 10),
                                Text(
                                  'No matching topics found.',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Try another keyword or clear your filter.',
                                  style: TextStyle(color: AppColors.mutedText),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          children: [
                            if (_query.trim().isEmpty && _selectedFilter == 'All') ...[
                              const _CyberSafetyOverviewSection(),
                              const SizedBox(height: 16),
                              const Text(
                                'Topic Guides',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                            ...filtered.map((topic) {
                              final completed = widget.store.isTopicCompleted(topic.id);
                              final bookmarked = widget.store.isTopicBookmarked(topic.id);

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
                                            store: widget.store,
                                            onTestTopic: () {
                                              Navigator.of(context).pop();
                                              widget.onStartTopicQuiz(topic.id);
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
                                              color: completed
                                                  ? AppColors.successBg
                                                  : AppColors.skyTint,
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                            child: Icon(
                                              completed ? Icons.check_circle_rounded : topic.icon,
                                              color: completed
                                                  ? AppColors.successGreen
                                                  : AppColors.primaryBlue,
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
                                                        vertical: 3,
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
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  topic.shortSummary,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    height: 1.4,
                                                    color: AppColors.slateText,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: bookmarked ? 'Remove bookmark' : 'Save topic',
                                            onPressed: () =>
                                                widget.store.toggleTopicBookmark(topic.id),
                                            icon: Icon(
                                              bookmarked
                                                  ? Icons.bookmark_rounded
                                                  : Icons.bookmark_border_rounded,
                                              color: bookmarked
                                                  ? AppColors.primaryBlue
                                                  : AppColors.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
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

class _CyberSafetyOverviewSection extends StatelessWidget {
  const _CyberSafetyOverviewSection();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bodyColor = isDark ? Colors.white.withValues(alpha: 0.85) : AppColors.slateText;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.skyTint,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    color: AppColors.primaryBlue,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cyber Safety Basics',
                        style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800),
                      ),
                      Text(
                        'Essential guide for safe & lawful online habits',
                        style: TextStyle(fontSize: 12, color: AppColors.mutedText),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _OverviewBlock(
              icon: Icons.info_outline_rounded,
              title: 'What is Cyber Safety?',
              body:
                  'Cyber safety is the practice of protecting your personal information, accounts, '
                  'devices, and digital well-being while using the internet, mobile apps, and online payments.',
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 10),
            _OverviewBlock(
              icon: Icons.priority_high_rounded,
              title: 'Why It Matters',
              body:
                  'Strong awareness reduces the risk of financial loss, identity theft, account takeover, '
                  'and emotional stress—and helps you respond calmly and lawfully if an incident occurs.',
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 10),
            _OverviewBlock(
              icon: Icons.warning_amber_rounded,
              title: 'Common Online Risks',
              body:
                  'Phishing links and fake KYC texts, UPI/QR payment scams, cloned social accounts, '
                  'malware downloads (.apk), cyberbullying, and social engineering calls.',
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 10),
            _OverviewBlock(
              icon: Icons.verified_user_rounded,
              title: 'Ways to Stay Safe Online',
              body:
                  'Use unique strong passwords with 2FA, never share OTPs or PINs, verify urgent requests '
                  'through official channels, keep apps updated, and preserve screenshots if scammed.',
              bodyColor: bodyColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewBlock extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Color bodyColor;

  const _OverviewBlock({
    required this.icon,
    required this.title,
    required this.body,
    required this.bodyColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.skyTint.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderBlue),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: AppColors.primaryBlue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepNavy,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: TextStyle(fontSize: 12.8, height: 1.4, color: bodyColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
