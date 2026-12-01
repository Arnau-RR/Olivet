import 'package:material_ui/material_ui.dart';
import 'package:olivet/models/reminders/reminder_model.dart';

final today = DateTime.now();

final List<Reminder> reminderMock = [
  Reminder(
    id: '1',
    title: 'Renew Music Pro',
    category: ReminderCategory.subscriptions,
    date: today.add(const Duration(days: 1)),
  ),

  Reminder(
    id: '2',
    title: 'Return book to Laura',
    category: ReminderCategory.belongings,
    date: today,
  ),

  Reminder(
    id: '3',
    title: 'Water the plants',
    category: ReminderCategory.home,
    date: today,
  ),

  Reminder(
    id: '4',
    title: 'Pay electricity bill',
    category: ReminderCategory.finance,
    date: today.add(const Duration(days: 2)),
  ),

  Reminder(
    id: '5',
    title: 'Buy groceries',
    category: ReminderCategory.shopping,
    date: today,
  ),
];
