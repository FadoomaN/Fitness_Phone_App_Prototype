enum ExerciseApi { workoutX, ownApi }

enum NutritionApi { mealDB, ownApi }

const selectedExerciseApi = ExerciseApi.workoutX;
const selectedNutritionApi = NutritionApi.mealDB;

const workoutXKey = String.fromEnvironment('WORKOUTX_KEY');

// TheMealDB public developer key; override via --dart-define if needed.
const mealDBKey = String.fromEnvironment('MEALDB_KEY', defaultValue: '1');
