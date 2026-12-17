
class Exercise {
  final String id;
  final String name;
  final String? description;
  final String? imageUrl;
  final String? videoUrl;
  final String? equipment;
  final String? muscleGroup;
  final String? difficulty;

  const Exercise({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    this.videoUrl,
    this.equipment,
    this.muscleGroup,
    this.difficulty,
  });
}
