
import '../apiConfig.dart';

import 'exerciseService.dart';
import 'cachedExerciseService.dart';
import 'workoutXService.dart';

class ExerciseServiceFactory {

  static final ExerciseService instance =
      CachedExerciseService(
        source: _createService(),
      );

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
}
