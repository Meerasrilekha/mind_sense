class WellnessEntry {
  final DateTime date;
  final int alcoholUse; // 0: None, 1: Occasional, 2: Frequent
  final double sleepQuality; // 0-10
  final double sleepHours;
  final double hydration; // 0-10 liters
  final int physicalActivitySteps;
  final String activityLevel; // Low, Moderate, High
  final int moodIndex; // 1-10
  final int stressIndex; // 1-10
  final List<String> copingBehaviors; // Smoking, Alcohol, Caffeine, Social Support
  final List<String> symptoms; // Fatigue, Headache, Dizziness, Insomnia, Appetite loss

  WellnessEntry({
    required this.date,
    required this.alcoholUse,
    required this.sleepQuality,
    required this.sleepHours,
    required this.hydration,
    required this.physicalActivitySteps,
    required this.activityLevel,
    required this.moodIndex,
    required this.stressIndex,
    required this.copingBehaviors,
    required this.symptoms,
  });

  // Calculate risk score based on factors
  int get riskScore {
    int score = 0;
    // High stress or low mood increases risk
    if (stressIndex > 7) score += 20;
    if (moodIndex < 4) score += 20;
    // Poor sleep
    if (sleepQuality < 5 || sleepHours < 6) score += 15;
    // Frequent alcohol or smoking
    if (alcoholUse == 2 || copingBehaviors.contains('Smoking')) score += 15;
    // Symptoms
    score += symptoms.length * 5;
    // Low hydration or activity
    if (hydration < 5) score += 10;
    if (physicalActivitySteps < 5000) score += 10;
    return score.clamp(0, 100);
  }

  String get riskSummary {
    if (riskScore < 30) return 'Low risk — keep up the good habits';
    if (riskScore < 60) return 'Moderate risk — increased stress and poor sleep';
    return 'High risk — consider professional help';
  }

  // Mock data generator
  static List<WellnessEntry> generateMockData() {
    final now = DateTime.now();
    return List.generate(14, (index) {
      final date = now.subtract(Duration(days: 13 - index));
      return WellnessEntry(
        date: date,
        alcoholUse: index % 3,
        sleepQuality: (5 + (index % 5)).toDouble(),
        sleepHours: 6.0 + (index % 3),
        hydration: 1.0 + (index % 2),
        physicalActivitySteps: 4000 + (index * 200),
        activityLevel: ['Low', 'Moderate', 'High'][index % 3],
        moodIndex: 5 + (index % 5),
        stressIndex: 3 + (index % 7),
        copingBehaviors: index % 2 == 0 ? ['Social Support'] : ['Caffeine'],
        symptoms: index % 4 == 0 ? ['Fatigue'] : [],
      );
    });
  }
}
