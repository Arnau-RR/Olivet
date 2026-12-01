import 'package:flutter/foundation.dart';
import 'package:olivet/models/reminders/reminder_model.dart';

import '../../../mock/reminder_model_mock.dart';

class DashboardViewModel extends ChangeNotifier {
  // Initial data
  final List<Reminder> _reminders = List.from(reminderMock);

  // Getters
  List<Reminder> get reminders => List.unmodifiable(_reminders);

  int get totalThings => _reminders.length;

  // Actions
  void addReminder(Reminder reminder) {
    _reminders.add(reminder);
    notifyListeners();
  }

  void removeReminder(String id) {
    _reminders.removeWhere((reminder) => reminder.id == id);
    notifyListeners();
  }
}
