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
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final topic = filtered[index];
                            final completed = widget.store.isTopicCompleted(topic.id);
                            final bookmarked = widget.store.isTopicBookmarked(topic.id);

                            return Card(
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
                            );
                          },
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
