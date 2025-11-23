import 'package:flutter/material.dart';
import '../models/activity_model.dart';

class ActivityProvider extends ChangeNotifier {
  List<Activity> activities = [];

  void addActivity(String title, String time) {
    activities.add(
      Activity(
        id: DateTime.now().toString(),
        title: title,
        time: time,
      ),
    );
    notifyListeners();
  }

  void removeActivity(String id) {
    activities.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void editActivity(String id, String newTitle, String newTime) {
    final index = activities.indexWhere((e) => e.id == id);
    activities[index].title = newTitle;
    activities[index].time = newTime;
    notifyListeners();
  }
}
