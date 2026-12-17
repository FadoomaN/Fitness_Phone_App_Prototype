
import 'dart:io';

class TrainingController {
 
  String weightMeasurementSystem = '';
  double weight = 0;
  int age = 0;

  double height = 0;
  String heightMeasurementSystem = '';
  String gender = '';
  DateTime? lastUpdated;
  bool firstTime = true;
  int commitedNumber = 0;




  String fitnessGoal = '';
  String trainingLocation = '';
  int trainingDaysPerWeek = 0;
  int sessionDuration = 0;
  String experienceLevel = '';
  List<String> availableEquipment = [];
  List<String> favoriteExercises = [];



  void enterUserData() {

    // change animation, to get input from user for weight, height, age, gender, and measurement system
    print('Please enter your weight:');
    weight = double.parse(stdin.readLineSync() ?? '0');
    print('Please enter your height:');
    height = double.parse(stdin.readLineSync() ?? '0');
    print('Please enter your age:');
    age = int.parse(stdin.readLineSync() ?? '0');
    print('Please enter your gender (male/female):');
    gender = stdin.readLineSync() ?? 'unknown';
    print('Please enter your weight measurement system (kg/lbs):');
    weightMeasurementSystem = stdin.readLineSync() ?? 'unknown';
    print('Please enter your height measurement system (cm/inches):');
    heightMeasurementSystem = stdin.readLineSync() ?? 'unknown';

  }



  void enterworkoutAndGoalData() {
    // change animation, to get input from user for workout data
    print('Please enter your workout data:');
    // Add logic to handle workout data input
  }


void workoutPlanner() {
  DateTime today = DateTime.now();

  if (firstTime) {
    print("Welcome to your personal pocket coach!");

    enterUserData();

    firstTime = false;
    lastUpdated = today;
  }

  else if (lastUpdated != null && today.difference(lastUpdated!).inDays >= 7) {

    print("It's a new week! Let's review your progress.");

    enterUserData();

    lastUpdated = today;
  }

  else {
    print("Welcome back! Let's continue your workout plan.");
  }

  commitedNumber++;
}











}