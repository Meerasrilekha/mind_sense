import 'package:flutter/material.dart';
import '../models/wellness_entry.dart';

class WellnessProvider with ChangeNotifier {
  List<WellnessEntry> _entries = WellnessEntry.generateMockData();
  bool _isDarkMode = false;
  bool _largerText = false;
  bool _highContrast = false;
  bool _remindersEnabled = true;

  List<WellnessEntry> get entries => _entries;
  bool get isDarkMode => _isDarkMode;
  bool get largerText => _largerText;
  bool get highContrast => _highContrast;
  bool get remindersEnabled => _remindersEnabled;

  WellnessEntry? getTodayEntry() {
    final today = DateTime.now();
    try {
      return _entries.firstWhere(
        (entry) => entry.date.year == today.year &&
                   entry.date.month == today.month &&
                   entry.date.day == today.day,
      );
    } catch (e) {
      return null;
    }
  }

  void addOrUpdateEntry(WellnessEntry entry) {
    final index = _entries.indexWhere(
      (e) => e.date.year == entry.date.year &&
             e.date.month == entry.date.month &&
             e.date.day == entry.date.day,
    );
    if (index != -1) {
      _entries[index] = entry;
    } else {
      _entries.add(entry);
      _entries.sort((a, b) => b.date.compareTo(a.date));
    }
    notifyListeners();
  }

  void deleteEntry(DateTime date) {
    _entries.removeWhere(
      (entry) => entry.date.year == date.year &&
                 entry.date.month == date.month &&
                 entry.date.day == date.day,
    );
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleLargerText() {
    _largerText = !_largerText;
    notifyListeners();
  }

  void toggleHighContrast() {
    _highContrast = !_highContrast;
    notifyListeners();
  }

  void toggleReminders() {
    _remindersEnabled = !_remindersEnabled;
    notifyListeners();
  }

  void resetData() {
    _entries = [];
    notifyListeners();
  }

  // Mock AI insight generation
  Map<String, dynamic> generateInsight(WellnessEntry entry) {
    final recommendations = <String>[];
    if (entry.stressIndex > 7) {
      recommendations.add('Try a 10-minute breathing exercise tonight');
    }
    if (entry.sleepHours < 7) {
      recommendations.add('Aim for 7–8 hours sleep');
    }
    if (entry.alcoholUse > 0) {
      recommendations.add('Limit alcohol to 0–1 units');
    }
    if (entry.moodIndex < 5) {
      recommendations.add('Consider talking to a friend or journaling');
    }
    if (recommendations.isEmpty) {
      recommendations.add('Keep up the great work on your wellness!');
    }

    return {
      'headline': entry.riskScore < 50 ? 'You\'re doing well!' : 'Areas for improvement',
      'recommendations': recommendations,
    };
  }
}
