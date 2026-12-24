import 'package:flutter/material.dart';
import '../services/progress_store.dart';
import '../screens/home_screen.dart';
import '../screens/topics_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/reference_screen.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class ResponsiveShell extends StatefulWidget {
  final ProgressStore store;

  const ResponsiveShell({super.key, required this.store});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  int _selectedIndex = 0;
  String? _pendingQuizTopicId;

  void _navigateToTab(int index, {String? quizTopicId}) {
    setState(() {
      _selectedIndex = index;
      _pendingQuizTopicId = quizTopicId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    final screens = [
      HomeScreen(
        store: widget.store,
        onNavigateTab: (index) => _navigateToTab(index),
      ),
      TopicsScreen(
        store: widget.store,
        onStartTopicQuiz: (topicId) => _navigateToTab(2, quizTopicId: topicId),
      ),
      QuizScreen(
        store: widget.store,
        initialTopicId: _pendingQuizTopicId,
        onTopicFilterConsumed: () {
          _pendingQuizTopicId = null;
        },
      ),
      ReferenceScreen(store: widget.store),
    ];

    const destinations = [
      (label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
      (label: 'Topics', icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book_rounded),
      (label: 'Quiz', icon: Icons.quiz_outlined, selectedIcon: Icons.quiz_rounded),
      (label: 'Reference', icon: Icons.shield_outlined, selectedIcon: Icons.shield_rounded),
    ];

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (idx) => _navigateToTab(idx),
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 20),
                child: Column(
                  children: [
                    const ShieldaLogo(size: 40),
                    const SizedBox(height: 6),
                    Text(
                      'SHIELDA',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: IconButton(
                      tooltip: widget.store.isDarkMode ? 'Light theme' : 'Dark theme',
                      onPressed: widget.store.toggleDarkMode,
                      icon: Icon(
                        widget.store.isDarkMode
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_outlined,
                      ),
                    ),
                  ),
                ),
              ),
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
            const VerticalDivider(width: 1, thickness: 1, color: AppColors.borderBlue),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: screens,
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.borderBlue, width: 0.8)),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (idx) => _navigateToTab(idx),
          destinations: destinations
              .map(
                (d) => NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: d.label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
