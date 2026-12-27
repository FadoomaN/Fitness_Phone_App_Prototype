import '../apiConfig.dart';
import '../shared/cachedService.dart';

import 'exercise.dart';
import 'exerciseService.dart';
import 'workoutXService.dart';

class ExerciseServiceFactory {

  static final CachedService<List<Exercise>> _cache =
      CachedService<List<Exercise>>();

  static final ExerciseService instance = _createService();

  static ExerciseService _createService() {
    switch (selectedExerciseApi) {

      case ExerciseApi.workoutX:
        return WorkoutXService(
          apiKey: workoutXKey,
        );

      case ExerciseApi.ownApi:
        throw UnimplementedError(
          'Own API is not implemented yet.',
        );
    }
  }

  static Future<List<Exercise>> getExercises({
    int limit = 10,
    int offset = 0,
  }) {
    return _cache.get(
      '$limit:$offset',
      () => instance.getExercises(
        limit: limit,
        offset: offset,
      ),
    );
  }

  static void clearCache() {
    _cache.clearCache();
  }
}