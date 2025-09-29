class User {
  final String id;
  final String name;
  final String email;
  final DateTime joinDate;
  final String fitnessGoal;
  final String trainingType;
  final Map<String, dynamic> initialMetrics;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.joinDate,
    required this.fitnessGoal,
    required this.trainingType,
    required this.initialMetrics,
  });

  // Métodos fromJson y toJson para después
}