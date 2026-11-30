import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app/theme/app_colors.dart';
import '../date_badge_component.dart';

class RectangleListItemComponent extends StatelessWidget {
  final IconData icon;
  final String title;
  final DateTime date;
  //final bool isDone;

  const RectangleListItemComponent({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    //this.isDone = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          // Icon container
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryDark, size: 19),
          ),

          const SizedBox(width: 14),

          // Title
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.text,
                letterSpacing: -0.3,
                // decoration: isDone
                //     ? TextDecoration.lineThrough
                //     : TextDecoration.none,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Date badge
          DateBadgeComponent(date: date),
        ],
      ),
    );
  }
}
