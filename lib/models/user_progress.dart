class UserProgress {
  final DateTime date;
  final double weight;
  final double bodyFat;
  final int maxPushUps;
  final int maxPullUps;
  final double maxBenchPress;
  final double maxSquat;
  final double maxDeadlift;
  final int staminaLevel; // 1-10
  final String notes;

  UserProgress({
    required this.date,
    required this.weight,
    required this.bodyFat,
    required this.maxPushUps,
    required this.maxPullUps,
    required this.maxBenchPress,
    required this.maxSquat,
    required this.maxDeadlift,
    required this.staminaLevel,
    required this.notes,
  });
}