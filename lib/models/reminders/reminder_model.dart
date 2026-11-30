import 'package:material_ui/material_ui.dart';

class Reminder {
  final String id;
  final String title;
  final IconData icon;
  final DateTime date;
  final bool isDone;

  const Reminder({
    required this.id,
    required this.title,
    required this.icon,
    required this.date,
    this.isDone = false,
  });
}
