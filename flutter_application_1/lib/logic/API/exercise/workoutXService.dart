
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'exercise.dart';
import 'exerciseService.dart';

class WorkoutXService implements ExerciseService {
  final String apiKey;

  WorkoutXService({required this.apiKey});

  static const String baseUrl =
      'https://api.workoutxapp.com/v2';

  // Memory cache: stores fetched exercise pages
  final Map<String, Future<List<Exercise>>> _cache = {};

  @override
  Future<List<Exercise>> getExercises({
    int limit = 10,
    int offset = 0,
  }) {
    final cacheKey = '$limit:$offset';

    // Return cached data if already fetched
    return _cache.putIfAbsent(
      cacheKey,
      () async {
        try {
          return await _fetchExercises(
            limit: limit,
            offset: offset,
          );
        } catch (_) {
          // Remove failed requests from cache
          _cache.remove(cacheKey);
          rethrow;
        }
      },
    );
  }

  // Fetch exercises from WorkoutX API
  Future<List<Exercise>> _fetchExercises({
    required int limit,
    required int offset,
  }) async {
    final url = Uri.parse(
      '$baseUrl/exercises?limit=$limit&offset=$offset',
    );

    final response = await http.get(
      url,
      headers: {
        'X-WorkoutX-Key': apiKey,
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
        'WorkoutX error: ${response.statusCode}',
      );
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body);

    final List<dynamic> results = json['results'];

    return results.map((item) {
      final data = item as Map<String, dynamic>;

      final media =
          data['media'] as Map<String, dynamic>?;

      final instructions =
          data['instructions'] as List?;

      return Exercise(
        id: data['id'].toString(),
        name: data['name'] as String,
        description: instructions?.join('\n'),
        imageUrl: media?['poster'] as String?,
        videoUrl: media?['mp4'] as String?,
        equipment: data['equipment'] as String?,
        muscleGroup: data['bodyPart'] as String?,
        difficulty: data['difficulty'] as String?,
      );
    }).toList();
  }

  // Manually clear cached exercises
  void clearCache() {
    _cache.clear();
  }
}
