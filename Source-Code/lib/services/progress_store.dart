import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressStore extends ChangeNotifier {
  static const _completedTopicsKey = 'completed_topics';
  static const _bookmarkedTopicsKey = 'bookmarked_topics';
  static const _checkedStepsKey = 'checked_emergency_steps';
  static const _bestQuizScoreKey = 'best_quiz_score';
  static const _bestQuizTotalKey = 'best_quiz_total';
  static const _darkModeKey = 'dark_mode_enabled';

  SharedPreferences? _prefs;

  Set<String> _completedTopics = {};
  Set<String> _bookmarkedTopics = {};
  Set<String> _checkedSteps = {};
  int _bestQuizScore = 0;
  int _bestQuizTotal = 0;
  bool _isDarkMode = false;

  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  Set<String> get bookmarkedTopics => Set.unmodifiable(_bookmarkedTopics);
  Set<String> get checkedSteps => Set.unmodifiable(_checkedSteps);
  int get bestQuizScore => _bestQuizScore;
  int get bestQuizTotal => _bestQuizTotal;
  bool get isDarkMode => _isDarkMode;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    _completedTopics = (_prefs?.getStringList(_completedTopicsKey) ?? []).toSet();
    _bookmarkedTopics = (_prefs?.getStringList(_bookmarkedTopicsKey) ?? []).toSet();
    _checkedSteps = (_prefs?.getStringList(_checkedStepsKey) ?? []).toSet();
    _bestQuizScore = _prefs?.getInt(_bestQuizScoreKey) ?? 0;
    _bestQuizTotal = _prefs?.getInt(_bestQuizTotalKey) ?? 0;
    _isDarkMode = _prefs?.getBool(_darkModeKey) ?? false;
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

  Future<void> recordQuizScore(int score, int total) async {
    final currentRatio = _bestQuizTotal == 0 ? 0.0 : _bestQuizScore / _bestQuizTotal;
    final newRatio = total == 0 ? 0.0 : score / total;
    if (newRatio >= currentRatio || _bestQuizTotal == 0) {
      _bestQuizScore = score;
      _bestQuizTotal = total;
      notifyListeners();
      await _prefs?.setInt(_bestQuizScoreKey, score);
      await _prefs?.setInt(_bestQuizTotalKey, total);
    }
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await _prefs?.setBool(_darkModeKey, _isDarkMode);
  }
}
