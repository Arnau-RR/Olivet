import 'package:material_ui/material_ui.dart';

class DateBadgeComponent extends StatelessWidget {
  final DateTime date;

  const DateBadgeComponent({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final tomorrow = today.add(const Duration(days: 1));

    final isToday = DateUtils.isSameDay(date, today);
    final isTomorrow = DateUtils.isSameDay(date, tomorrow);

    // Colors
    final backgroundColor = isToday
        ? const Color(0xFFE9E8D7)
        : const Color(0xFFF0ECE5);

    final textColor = isToday
        ? const Color(0xFF74783F)
        : const Color(0xFF68645C);

    // Label
    final label = isToday
        ? 'Today'
        : isTomorrow
        ? 'Tomorrow'
        : '${date.day}/${date.month}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
