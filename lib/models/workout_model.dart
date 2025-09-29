class WorkoutRoutine {
  final String id;
  final String title;
  final String focus;
  final String type;
  final String muscleGroup;
  final String difficulty;
  final List<Exercise> exercises;
  final String techniqueDescription;
  final String physicalImpact;
  final String neurologicalImpact;
  final int estimatedDuration;
  final int caloriesBurned;

  WorkoutRoutine({
    required this.id,
    required this.title,
    required this.focus,
    required this.type,
    required this.muscleGroup,
    required this.difficulty,
    required this.exercises,
    required this.techniqueDescription,
    required this.physicalImpact,
    required this.neurologicalImpact,
    required this.estimatedDuration,
    required this.caloriesBurned,
  });
}

class Exercise {
  final String name;
  final String description;
  final String technique;
  final int sets;
  final int reps;
  final String restTime;
  final String videoUrl;
  final String musclesInvolved;
  final String commonMistakes;

  Exercise({
    required this.name,
    required this.description,
    required this.technique,
    required this.sets,
    required this.reps,
    required this.restTime,
    required this.videoUrl,
    required this.musclesInvolved,
    required this.commonMistakes,
  });
}