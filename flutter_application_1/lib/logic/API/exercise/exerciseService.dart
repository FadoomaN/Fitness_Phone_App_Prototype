import 'exercise.dart';

abstract class ExerciseService {
  Future<List<Exercise>> getExercises({
    int limit = 10,
    int offset = 0,
  });
}