
import 'package:material_ui/material_ui.dart';

class ExerciseDetails extends StatelessWidget {
  final String name;
  final String? imagePath;

  const ExerciseDetails({
    super.key,
    required this.name,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),

      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color(0xFFF7F5F2),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Large exercise image
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: imagePath != null
                    ? Image.asset(
                        imagePath!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            _placeholder(),
                      )
                    : _placeholder(),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Exercise instructions will appear here.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFFE9EDE8),
      child: const Center(
        child: Icon(
          Icons.fitness_center,
          size: 90,
          color: Color(0xFF52685D),
        ),
      ),
    );
  }
}
