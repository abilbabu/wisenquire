import 'package:flutter/material.dart';
import 'package:wisenquire/dummy_db.dart';

class AutomationController with ChangeNotifier {

  // timezone screen
  String timezone = DummyDb.timezones.first;
  void getTimezone(String newTimezone) {
    if (DummyDb.timezones.contains(newTimezone)) {
      timezone = newTimezone;
      notifyListeners();
    }
  }

  // holiday screen
  bool isHolidayMode = false;
  void toggleHolidayMode(bool value) {
    isHolidayMode = value;
    notifyListeners();
  }

  //  auto reply enabled 
  bool isAutoEnabled = false;
  void toggleSwitch(bool value) {
    isAutoEnabled = value;
    notifyListeners();
  }
}

// working hours handling 
class Workinghourscontroller with ChangeNotifier {

  TimeOfDay selectedTime = const TimeOfDay(hour: 0, minute: 0);

  String get formattedTime {
    final hour = selectedTime.hourOfPeriod;
    final minute = selectedTime.minute.toString().padLeft(2, '0');
    final period = selectedTime.period == DayPeriod.am ? 'am' : 'pm';
    return '$hour:$minute $period';
  }

  void updateTime(TimeOfDay newTime) {
    selectedTime = newTime;
    notifyListeners();
  }
// day 
  final Map<String, bool> _daySwitchValues = {
    "Sunday": false,
    "Monday": false,
    "Tuesday": false,
    "Wednesday": false,
    "Thursday": false,
    "Friday": false,
    "Saturday": false,
  };

  bool getSwitchValue(String day) => _daySwitchValues[day] ?? false;

  void toggleSwitch(String day, bool value) {
    _daySwitchValues[day] = value;
    notifyListeners();
  }

  //
}


