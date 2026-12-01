import 'package:material_ui/material_ui.dart';

enum ReminderCategory {
  health,
  finance,
  home,
  shopping,
  subscriptions,
  belongings,
  personal,
  other,
}

class Reminder {
  final String id;
  final String title;
  final ReminderCategory category;
  final DateTime date;
  final bool isDone;

  const Reminder({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    this.isDone = false,
  });
}

extension ReminderCategoryExtension on ReminderCategory {
  IconData get icon {
    switch (this) {
      case ReminderCategory.health:
        return Icons.favorite_outline;

      case ReminderCategory.finance:
        return Icons.account_balance_wallet_outlined;

      case ReminderCategory.home:
        return Icons.home_outlined;

      case ReminderCategory.shopping:
        return Icons.shopping_bag_outlined;

      case ReminderCategory.subscriptions:
        return Icons.credit_card_outlined;

      case ReminderCategory.belongings:
        return Icons.inventory_2_outlined;

      case ReminderCategory.personal:
        return Icons.person_outline;

      case ReminderCategory.other:
        return Icons.notifications_none_outlined;
    }
  }

  Color get color {
    switch (this) {
      case ReminderCategory.health:
        return const Color(0xFFB86D70);

      case ReminderCategory.finance:
        return const Color(0xFF648C78);

      case ReminderCategory.home:
        return const Color(0xFF9A865F);

      case ReminderCategory.shopping:
        return const Color(0xFFB18A65);

      case ReminderCategory.subscriptions:
        return const Color(0xFF7886A3);

      case ReminderCategory.belongings:
        return const Color(0xFF8A806F);

      case ReminderCategory.personal:
        return const Color(0xFF8B7A9C);

      case ReminderCategory.other:
        return const Color(0xFF858585);
    }
  }
}
