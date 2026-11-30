import 'package:material_ui/material_ui.dart';
import 'package:olivet/mock/reminder_model_mock.dart';

import '../title_and_subtitle_text_component.dart';

import '../../../app/theme/app_colors.dart';
import 'rectangle_list_item_component.dart';

class RectangleListComponent extends StatelessWidget {
  final int totalThings;

  final reminders = [
    'Water the plants',
    'Return book to Laura',
    'Renew Music Pro',
    'Clean the kitchen',
    'Change bedsheets',
  ];

  RectangleListComponent({super.key, required this.totalThings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.popupBackground.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              TitleSubtitleComponent(
                title: 'Today',
                subtitle: '$totalThings things to do',
                fontTitleSize: 20,
                fontSubtitleSize: 11,
                fontTitleFamily: 'Cormorant Garamond',
                fontSubtitleFamily: 'Manrope',
                fontTitleWeight: 700,
                fontSubtitleWeight: 400,
                letterSpacingTitle: 0,
                letterSpacingSubtitle: 0,
                spacingTitleSubtitle: 7,
              ),

              const Spacer(),

              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: AppColors.greenForest,
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Divider(height: 1, thickness: 0.7, color: Color(0x1A354B3B)),

          const SizedBox(height: 12),

          ListView.separated(
            itemCount: reminderMock.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),

            itemBuilder: (context, index) {
              final reminder = reminderMock[index];

              return RectangleListItemComponent(
                icon: reminder.icon,
                title: reminder.title,
                date: reminder.date,
                //isDone: reminder.isDone,
              );
            },

            separatorBuilder: (context, index) {
              return Divider(
                height: 1,
                thickness: 0.7,
                color: AppColors.border.withValues(alpha: 0.5),
                indent: 50,
              );
            },
          ),

          // ListView.builder(
          //   itemCount: reminders.length,
          //   shrinkWrap: true,
          //   physics: const NeverScrollableScrollPhysics(),
          //   itemBuilder: (context, index) {
          //     final reminder = reminders[index];

          //     return Padding(
          //       padding: const EdgeInsets.only(bottom: 8),
          //       child: RectangleListItemComponent(
          //         isDone: index % 2 == 0,
          //         title: reminder,
          //       ),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
