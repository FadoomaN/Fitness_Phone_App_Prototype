
import 'package:material_ui/material_ui.dart';
import '../../logic/API/exercise/exercise.dart';

class ExerciseDetails extends StatelessWidget {
  final Exercise exercise;

  const ExerciseDetails({
    super.key,
    required this.exercise,
  });

  static const Color background = Color(0xFFF7F5F2);
  static const Color accent = Color(0xFF52685D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text('Exercise Details'),
        backgroundColor: background,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),

          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              // Exercise image from WorkoutX
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  height: 300,
                  color: Colors.white,
                  child: exercise.imageUrl != null &&
                          exercise.imageUrl!.isNotEmpty
                      ? Image.network(
                          exercise.imageUrl!,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              _placeholder(),
                        )
                      : _placeholder(),
                ),
              ),

              const SizedBox(height: 24),

              // Exercise name
              Text(
                exercise.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263B32),
                ),
              ),

              const SizedBox(height: 20),

              // Exercise information
              _infoRow('Muscle group', exercise.muscleGroup),
              _infoRow('Equipment', exercise.equipment),
              _infoRow('Difficulty', exercise.difficulty),

              const Divider(height: 40),

              const Text(
                'How to Perform',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                exercise.description?.trim().isNotEmpty == true
                    ? exercise.description!
                    : 'No instructions available.',
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String title, String? value) {
    if (value == null || value.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
          ),

          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return const Center(
      child: Icon(
        Icons.fitness_center,
        size: 70,
        color: accent,
      ),
    );
  }
}
