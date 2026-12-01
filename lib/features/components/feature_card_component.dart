import 'package:material_ui/material_ui.dart';
import 'package:olivet/features/components/title_and_subtitle_text_component.dart';

import '../../app/theme/app_colors.dart';

/// Data model received externally by FeatureCard.
class FeatureCardModel {
  final IconData icon;
  final String title;
  final String value;
  final bool isHighlighted;

  const FeatureCardModel({
    required this.icon,
    required this.title,
    required this.value,
    this.isHighlighted = false,
  });
}

class FeatureCard extends StatelessWidget {
  final FeatureCardModel model;
  final VoidCallback? onTap;

  const FeatureCard({super.key, required this.model, this.onTap});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = model.isHighlighted
        ? AppColors.popupBackground.withValues(alpha: 0.4)
        : AppColors.popupBackground;

    final borderColor = model.isHighlighted
        ? AppColors.border
        : AppColors.popupBackground.withValues(alpha: 0.8);

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(model.icon, size: 25, color: AppColors.primaryDark),

              const SizedBox(height: 2),

              TitleSubtitleComponent(
                title: model.title,
                subtitle: model.value,
                fontTitleSize: 20,
                fontSubtitleSize: 10,
                fontTitleFamily: 'Cormorant Garamond',
                fontSubtitleFamily: 'Manrope',
                fontTitleWeight: 800,
                fontSubtitleWeight: 400,
                letterSpacingTitle: 0,
                spacingTitleSubtitle: 7,
                fontSubtitleColor: AppColors.text.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
