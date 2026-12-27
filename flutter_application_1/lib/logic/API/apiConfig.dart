
enum ExerciseApi { workoutX, ownApi }
enum NutritionApi { fatSecret, ownApi }

const selectedExerciseApi = ExerciseApi.workoutX;
const selectedNutritionApi = NutritionApi.fatSecret;

const workoutXKey =
    String.fromEnvironment('WORKOUTX_KEY');

const fatSecretConsumerKey =
    String.fromEnvironment('FATSECRET_CONSUMER_KEY');

const fatSecretConsumerSecret =
    String.fromEnvironment('FATSECRET_CONSUMER_SECRET');
