import 'package:material_ui/material_ui.dart';
import 'package:olivet/models/reminders/reminder_model.dart';

final DateTime today = DateTime.now();

final List<Reminder> reminderMock = [
  Reminder(
    id: '1',
    title: 'Renew Music Pro',
    icon: Icons.notifications_none_rounded,
    date: DateTime(today.year, today.month, today.day + 1),
  ),

  Reminder(
    id: '2',
    title: 'Return book to Laura',
    icon: Icons.inventory_2_outlined,
    date: DateTime.now(),
  ),

  Reminder(
    id: '3',
    title: 'Water the plants',
    icon: Icons.sync_rounded,
    date: DateTime.now(),
  ),

  Reminder(
    id: '4',
    title: 'Pay electricity bill',
    icon: Icons.receipt_long_outlined,
    date: DateTime(today.year, today.month, today.day + 2),
  ),

  Reminder(
    id: '5',
    title: 'Buy groceries',
    icon: Icons.shopping_bag_outlined,
    date: DateTime.now(),
    isDone: true,
  ),
];
