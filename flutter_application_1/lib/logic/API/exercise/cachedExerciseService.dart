
import 'exercise.dart';
import 'exerciseService.dart';

class CachedExerciseService implements ExerciseService {
  final ExerciseService source;

  CachedExerciseService({
    required this.source,
  });

  final Map<String, Future<List<Exercise>>> _cache = {};

  @override
  Future<List<Exercise>> getExercises({
    int limit = 10,
    int offset = 0,
  }) {
    if (limit <= 0 || offset < 0) {
      return Future.error(
        ArgumentError('Invalid limit or offset'),
      );
    }

    final key = '$limit:$offset';

    return _cache.putIfAbsent(key, () async {
      try {
        return await source.getExercises(
          limit: limit,
          offset: offset,
        );
      } catch (error) {
        _cache.remove(key);
        rethrow;
      }
    });
  }

  void clearCache() {
    _cache.clear();
  }
}
