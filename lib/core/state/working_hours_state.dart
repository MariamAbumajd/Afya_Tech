import 'package:flutter/foundation.dart';

class WorkingSession {
  String startTime;
  String endTime;

  WorkingSession({this.startTime = '09:00 AM', this.endTime = '01:00 PM'});
}

class WorkingDay {
  final String name;
  bool isEnabled;
  List<WorkingSession> sessions;

  WorkingDay({
    required this.name,
    this.isEnabled = false,
    List<WorkingSession>? sessions,
  }) : sessions = sessions ?? [];
}

class WorkingHoursState extends ChangeNotifier {
  static final WorkingHoursState _instance = WorkingHoursState._internal();
  factory WorkingHoursState() => _instance;

  WorkingHoursState._internal() {
    _initializeDefault();
  }

  List<WorkingDay> _days = [];

  List<WorkingDay> get days => _days;

  void _initializeDefault() {
    _days = [
      WorkingDay(name: 'Saturday', isEnabled: true, sessions: [WorkingSession(startTime: '09:00 AM', endTime: '02:00 PM')]),
      WorkingDay(name: 'Sunday', isEnabled: true, sessions: [WorkingSession(startTime: '09:00 AM', endTime: '02:00 PM')]),
      WorkingDay(name: 'Monday', isEnabled: true, sessions: [WorkingSession(startTime: '09:00 AM', endTime: '02:00 PM')]),
      WorkingDay(name: 'Tuesday'),
      WorkingDay(name: 'Wednesday'),
      WorkingDay(name: 'Thursday'),
      WorkingDay(name: 'Friday'),
    ];
  }

  void updateDays(List<WorkingDay> newDays) {
    // Deep copy to prevent reference issues
    _days = newDays.map((d) => WorkingDay(
      name: d.name,
      isEnabled: d.isEnabled,
      sessions: d.sessions.map((s) => WorkingSession(startTime: s.startTime, endTime: s.endTime)).toList(),
    )).toList();
    notifyListeners();
  }
}
