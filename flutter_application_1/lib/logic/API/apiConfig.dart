enum ExerciseApi { workoutX, ownApi }

enum NutritionApi { mealDB, ownApi }

const selectedExerciseApi = ExerciseApi.workoutX;
const selectedNutritionApi = NutritionApi.mealDB;

const workoutXKey = String.fromEnvironment('WORKOUTX_KEY');
const mealDBKey = String.fromEnvironment('MEALDB_KEY');
