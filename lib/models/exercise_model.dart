class Exercise {
  final String id;
  final String name;
  final String targetMuscle;
  final List<String> secondaryMuscles;
  final String equipment;
  final String gifUrl;
  final String instructions;
  final String technique;
  final String physicalImpact;
  final String neurologicalImpact;
  final String difficulty;
  final String forceType; // Push, Pull, Static

  Exercise({
    required this.id,
    required this.name,
    required this.targetMuscle,
    required this.secondaryMuscles,
    required this.equipment,
    required this.gifUrl,
    required this.instructions,
    required this.technique,
    required this.physicalImpact,
    required this.neurologicalImpact,
    required this.difficulty,
    required this.forceType,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      targetMuscle: json['target'] ?? '',
      secondaryMuscles: List<String>.from(json['secondaryMuscles'] ?? []),
      equipment: json['equipment'] ?? '',
      gifUrl: json['gifUrl'] ?? '',
      instructions: json['instructions'] ?? '',
      technique: json['technique'] ?? 'Técnica estándar',
      physicalImpact: json['physicalImpact'] ?? 'Impacto físico general',
      neurologicalImpact: json['neurologicalImpact'] ?? 'Coordinación neuromuscular',
      difficulty: json['difficulty'] ?? 'Intermedio',
      forceType: json['forceType'] ?? 'Push',
    );
  }
}