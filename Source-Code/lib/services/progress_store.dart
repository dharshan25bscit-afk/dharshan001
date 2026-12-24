import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizAttempt {
  final int score;
  final int total;
  final String label;

  const QuizAttempt({
    required this.score,
    required this.total,
    required this.label,
  });

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();

  String encode() => '$score|$total|$label';

  static QuizAttempt? decode(String raw) {
    final parts = raw.split('|');
    if (parts.length < 3) return null;
    final score = int.tryParse(parts[0]);
    final total = int.tryParse(parts[1]);
    if (score == null || total == null) return null;
    return QuizAttempt(
      score: score,
      total: total,
      label: parts.sublist(2).join('|'),
    );
  }
}

class ProgressStore extends ChangeNotifier {
  static const _completedTopicsKey = 'completed_topics';
  static const _bookmarkedTopicsKey = 'bookmarked_topics';
  static const _checkedStepsKey = 'checked_emergency_steps';
  static const _bestQuizScoreKey = 'best_quiz_score';
  static const _bestQuizTotalKey = 'best_quiz_total';
  static const _quizHistoryKey = 'quiz_history';
  static const _darkModeKey = 'dark_mode_enabled';
  static const _userNameKey = 'user_name';
  static const _userEmailKey = 'user_email';
  static const _isSignedInKey = 'is_signed_in';

  SharedPreferences? _prefs;

  Set<String> _completedTopics = {};
  Set<String> _bookmarkedTopics = {};
  Set<String> _checkedSteps = {};
  int _bestQuizScore = 0;
  int _bestQuizTotal = 0;
  List<QuizAttempt> _quizHistory = [];
  bool _isDarkMode = false;
  String? _userName;
  String? _userEmail;
  bool _isSignedIn = false;

  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  Set<String> get bookmarkedTopics => Set.unmodifiable(_bookmarkedTopics);
  Set<String> get checkedSteps => Set.unmodifiable(_checkedSteps);
  int get bestQuizScore => _bestQuizScore;
  int get bestQuizTotal => _bestQuizTotal;
  List<QuizAttempt> get quizHistory => List.unmodifiable(_quizHistory);
  int get quizAttemptsCount => _quizHistory.length;
  bool get isDarkMode => _isDarkMode;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  bool get isSignedIn => _isSignedIn;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    _completedTopics = (_prefs?.getStringList(_completedTopicsKey) ?? []).toSet();
    _bookmarkedTopics = (_prefs?.getStringList(_bookmarkedTopicsKey) ?? []).toSet();
    _checkedSteps = (_prefs?.getStringList(_checkedStepsKey) ?? []).toSet();
    _bestQuizScore = _prefs?.getInt(_bestQuizScoreKey) ?? 0;
    _bestQuizTotal = _prefs?.getInt(_bestQuizTotalKey) ?? 0;
    final rawHistory = _prefs?.getStringList(_quizHistoryKey) ?? [];
    _quizHistory = rawHistory
        .map(QuizAttempt.decode)
        .whereType<QuizAttempt>()
        .toList();
    _isDarkMode = _prefs?.getBool(_darkModeKey) ?? false;
    _userName = _prefs?.getString(_userNameKey);
    _userEmail = _prefs?.getString(_userEmailKey);
    _isSignedIn = _prefs?.getBool(_isSignedInKey) ?? false;
    notifyListeners();
  }

  bool isTopicCompleted(String id) => _completedTopics.contains(id);
  bool isTopicBookmarked(String id) => _bookmarkedTopics.contains(id);
  bool isStepChecked(String id) => _checkedSteps.contains(id);

  Future<void> toggleTopicCompleted(String id) async {
    if (_completedTopics.contains(id)) {
      _completedTopics.remove(id);
    } else {
      _completedTopics.add(id);
    }
    notifyListeners();
    await _prefs?.setStringList(_completedTopicsKey, _completedTopics.toList());
  }

  Future<void> toggleTopicBookmark(String id) async {
    if (_bookmarkedTopics.contains(id)) {
      _bookmarkedTopics.remove(id);
    } else {
      _bookmarkedTopics.add(id);
    }
    notifyListeners();
    await _prefs?.setStringList(_bookmarkedTopicsKey, _bookmarkedTopics.toList());
  }

  Future<void> toggleEmergencyStep(String id) async {
    if (_checkedSteps.contains(id)) {
      _checkedSteps.remove(id);
    } else {
      _checkedSteps.add(id);
    }
    notifyListeners();
    await _prefs?.setStringList(_checkedStepsKey, _checkedSteps.toList());
  }

  Future<void> clearEmergencyChecklist() async {
    _checkedSteps.clear();
    notifyListeners();
    await _prefs?.setStringList(_checkedStepsKey, []);
  }

  Future<void> recordQuizScore(
    int score,
    int total, {
    String label = 'All Topics',
    bool updateBest = true,
  }) async {
    _quizHistory.insert(0, QuizAttempt(score: score, total: total, label: label));
    if (_quizHistory.length > 5) {
      _quizHistory = _quizHistory.take(5).toList();
    }

    if (updateBest) {
      final currentRatio = _bestQuizTotal == 0 ? 0.0 : _bestQuizScore / _bestQuizTotal;
      final newRatio = total == 0 ? 0.0 : score / total;
      if (newRatio >= currentRatio || _bestQuizTotal == 0) {
        _bestQuizScore = score;
        _bestQuizTotal = total;
        await _prefs?.setInt(_bestQuizScoreKey, score);
        await _prefs?.setInt(_bestQuizTotalKey, total);
      }
    }

    notifyListeners();
    await _prefs?.setStringList(
      _quizHistoryKey,
      _quizHistory.map((a) => a.encode()).toList(),
    );
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await _prefs?.setBool(_darkModeKey, _isDarkMode);
  }

  Future<void> signIn({required String email, String? username}) async {
    _userEmail = email.trim();
    if (username != null && username.trim().isNotEmpty) {
      _userName = username.trim();
      await _prefs?.setString(_userNameKey, _userName!);
    } else if (_userName == null || _userName!.isEmpty) {
      _userName = email.trim().split('@').first;
      await _prefs?.setString(_userNameKey, _userName!);
    }
    _isSignedIn = true;
    await _prefs?.setString(_userEmailKey, _userEmail!);
    await _prefs?.setBool(_isSignedInKey, true);
    notifyListeners();
  }

  Future<void> signOut() async {
    _isSignedIn = false;
    await _prefs?.setBool(_isSignedInKey, false);
    notifyListeners();
  }
}
