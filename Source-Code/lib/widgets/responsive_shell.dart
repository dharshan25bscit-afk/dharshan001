import 'package:flutter/material.dart';
import '../services/progress_store.dart';
import '../screens/home_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/topics_screen.dart';
import '../screens/cyber_threats_screen.dart';
import '../screens/safety_tips_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/reference_screen.dart';
import '../screens/about_us_screen.dart';
import '../screens/auth_screen.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class _NavDestination {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const _NavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}

class ResponsiveShell extends StatefulWidget {
  final ProgressStore store;

  const ResponsiveShell({super.key, required this.store});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  String? _pendingQuizTopicId;

  static const List<_NavDestination> _destinations = [
    _NavDestination(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    _NavDestination(
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    _NavDestination(
      label: 'Learn',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book_rounded,
    ),
    _NavDestination(
      label: 'Cyber Threats',
      icon: Icons.warning_amber_outlined,
      selectedIcon: Icons.warning_amber_rounded,
    ),
    _NavDestination(
      label: 'Safety Tips',
      icon: Icons.tips_and_updates_outlined,
      selectedIcon: Icons.tips_and_updates_rounded,
    ),
    _NavDestination(
      label: 'Quiz',
      icon: Icons.quiz_outlined,
      selectedIcon: Icons.quiz_rounded,
    ),
    _NavDestination(
      label: 'Resources',
      icon: Icons.shield_outlined,
      selectedIcon: Icons.shield_rounded,
    ),
    _NavDestination(
      label: 'About Us',
      icon: Icons.info_outline_rounded,
      selectedIcon: Icons.info_rounded,
    ),
  ];

  // Quick-access mobile bottom bar mapped to main section indices
  static const List<int> _bottomBarIndices = [0, 1, 2, 5];

  void _navigateToTab(int index, {String? quizTopicId}) {
    setState(() {
      _selectedIndex = index;
      _pendingQuizTopicId = quizTopicId;
    });
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void _openAuth() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AuthScreen(store: widget.store),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 760;
    final menuCallback = isWide ? null : _openDrawer;

    final screens = [
      HomeScreen(
        store: widget.store,
        onNavigateTab: (index) => _navigateToTab(index),
        onOpenMenu: menuCallback,
      ),
      DashboardScreen(
        store: widget.store,
        onOpenMenu: menuCallback,
        onNavigateTab: (index) => _navigateToTab(index),
        onStartTopicQuiz: (topicId) => _navigateToTab(5, quizTopicId: topicId),
      ),
      TopicsScreen(
        store: widget.store,
        onStartTopicQuiz: (topicId) => _navigateToTab(5, quizTopicId: topicId),
        onOpenMenu: menuCallback,
      ),
      CyberThreatsScreen(
        onOpenMenu: menuCallback,
        onExploreLearn: () => _navigateToTab(2),
      ),
      SafetyTipsScreen(onOpenMenu: menuCallback),
      QuizScreen(
        store: widget.store,
        initialTopicId: _pendingQuizTopicId,
        onTopicFilterConsumed: () {
          _pendingQuizTopicId = null;
        },
        onOpenMenu: menuCallback,
      ),
      ReferenceScreen(
        store: widget.store,
        onOpenMenu: menuCallback,
      ),
      AboutUsScreen(onOpenMenu: menuCallback),
    ];

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: NavigationRail(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: (idx) => _navigateToTab(idx),
                        labelType: NavigationRailLabelType.all,
                        minWidth: 88,
                        leading: Padding(
                          padding: const EdgeInsets.only(top: 16, bottom: 16),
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
                              padding: const EdgeInsets.only(bottom: 16, top: 8),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: widget.store.isSignedIn
                                        ? 'Signed in as ${widget.store.userName}'
                                        : 'Login / Register',
                                    onPressed: _openAuth,
                                    icon: Icon(
                                      widget.store.isSignedIn
                                          ? Icons.account_circle_rounded
                                          : Icons.account_circle_outlined,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: widget.store.isDarkMode ? 'Light theme' : 'Dark theme',
                                    onPressed: widget.store.toggleDarkMode,
                                    icon: Icon(
                                      widget.store.isDarkMode
                                          ? Icons.light_mode_rounded
                                          : Icons.dark_mode_outlined,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        destinations: _destinations
                            .map(
                              (d) => NavigationRailDestination(
                                icon: Icon(d.icon),
                                selectedIcon: Icon(d.selectedIcon),
                                label: Text(
                                  d.label,
                                  style: const TextStyle(fontSize: 11.5),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                );
              },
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

    final bottomSelectedPos = _bottomBarIndices.indexOf(_selectedIndex);

    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Row(
                  children: [
                    ShieldaLogo(size: 46, light: true),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SHIELDA',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Cyber Safety Awareness',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  children: List.generate(_destinations.length, (idx) {
                    final dest = _destinations[idx];
                    final selected = _selectedIndex == idx;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: ListTile(
                        selected: selected,
                        selectedTileColor: AppColors.skyTint,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        leading: Icon(
                          selected ? dest.selectedIcon : dest.icon,
                          color: selected ? AppColors.primaryBlue : AppColors.slateText,
                        ),
                        title: Text(
                          dest.label,
                          style: TextStyle(
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected ? AppColors.primaryBlue : null,
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          _navigateToTab(idx);
                        },
                      ),
                    );
                  }),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(
                  widget.store.isSignedIn
                      ? Icons.logout_rounded
                      : Icons.login_rounded,
                ),
                title: Text(
                  widget.store.isSignedIn
                      ? 'Sign Out (${widget.store.userName})'
                      : 'Login / Register',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  if (widget.store.isSignedIn) {
                    widget.store.signOut();
                  } else {
                    _openAuth();
                  }
                },
              ),
              ListTile(
                leading: Icon(
                  widget.store.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_outlined,
                ),
                title: Text(widget.store.isDarkMode ? 'Light Theme' : 'Dark Theme'),
                onTap: () {
                  widget.store.toggleDarkMode();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.borderBlue, width: 0.8)),
        ),
        child: NavigationBar(
          selectedIndex: bottomSelectedPos == -1 ? 0 : bottomSelectedPos,
          onDestinationSelected: (pos) => _navigateToTab(_bottomBarIndices[pos]),
          destinations: _bottomBarIndices
              .map(
                (idx) => NavigationDestination(
                  icon: Icon(_destinations[idx].icon),
                  selectedIcon: Icon(_destinations[idx].selectedIcon),
                  label: _destinations[idx].label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
