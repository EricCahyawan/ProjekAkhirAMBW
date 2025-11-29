import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/schedule.dart';
import '../models/habit.dart';

class LocalStorageService {
  static const String userBox = 'users';
  static const String tasksBox = 'tasks';
  static const String scheduleBox = 'schedule';
  static const String habitsBox = 'habits';
  
  static Future<void> initialize() async {
    await Hive.initFlutter();
    await Hive.openBox(userBox);
    await Hive.openBox(tasksBox);
    await Hive.openBox(scheduleBox);
    await Hive.openBox(habitsBox);
  }
  
  static Box get users => Hive.box(userBox);
  static Box get tasks => Hive.box(tasksBox);
  static Box get schedule => Hive.box(scheduleBox);
  static Box get habits => Hive.box(habitsBox);
}