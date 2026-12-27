enum ExerciseApi { workoutX, ownApi }

enum NutritionApi { mealDB, ownApi }

const selectedExerciseApi = ExerciseApi.workoutX;
const selectedNutritionApi = NutritionApi.mealDB;

const workoutXKey = String.fromEnvironment('WORKOUTX_KEY');
// TheMealDB's public key '1' is for development/testing only.
const mealDBKey = String.fromEnvironment('MEALDB_KEY', defaultValue: '1');
