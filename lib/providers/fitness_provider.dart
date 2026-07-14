import 'package:flutter/material.dart';
import '../data/models/activity.dart';
import '../data/local/db_helper.dart';

class FitnessProvider with ChangeNotifier {
  List<Activity> _activities = [];
  bool _isLoading = false;

  List<Activity> get activities => _activities;
  bool get isLoading => _isLoading;

  FitnessProvider() {
    loadActivities();
  }

  Future<void> loadActivities() async {
    _isLoading = true;
    notifyListeners();

    _activities = await DBHelper.instance.getActivities();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addActivity(Activity activity) async {
    await DBHelper.instance.insertActivity(activity);
    await loadActivities();
  }

  Future<void> deleteActivity(int id) async {
    await DBHelper.instance.deleteActivity(id);
    await loadActivities();
  }

  int get todayCaloriesBurned {
    final today = DateTime.now();
    int total = 0;
    for (var activity in _activities) {
      if (activity.date.year == today.year &&
          activity.date.month == today.month &&
          activity.date.day == today.day) {
        total += activity.caloriesBurned;
      }
    }
    return total;
  }

  int get todayWorkoutMinutes {
    final today = DateTime.now();
    int total = 0;
    for (var activity in _activities) {
      if (activity.date.year == today.year &&
          activity.date.month == today.month &&
          activity.date.day == today.day) {
        total += activity.durationMinutes;
      }
    }
    return total;
  }

  List<int> getWeeklyCalories() {
    List<int> weekly = List.filled(7, 0);
    final today = DateTime.now();
    
    for (var activity in _activities) {
      final difference = today.difference(activity.date).inDays;
      if (difference >= 0 && difference < 7) {
        weekly[difference] += activity.caloriesBurned;
      }
    }
    return weekly;
  }
}
