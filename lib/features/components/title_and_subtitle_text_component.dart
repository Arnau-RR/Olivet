import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../app/theme/app_colors.dart';

class TitleSubtitleComponent extends StatelessWidget {
  //final IconData icon;
  final String title;
  final String subtitle;

  final double fontTitleSize;
  final double fontSubtitleSize;

  final String fontTitleFamily;
  final String fontSubtitleFamily;

  final int fontTitleWeight;
  final int fontSubtitleWeight;

  final Color fontTitleColor;
  final Color fontSubtitleColor;

  final double letterSpacingTitle;
  final double letterSpacingSubtitle;

  final double spacingTitleSubtitle;

  final CrossAxisAlignment crossAlignment;

  const TitleSubtitleComponent({
    super.key,
    //required this.icon,
    required this.title,
    required this.subtitle,
    this.fontTitleSize = 48,
    this.fontSubtitleSize = 14,
    this.fontTitleFamily = 'Manrope',
    this.fontSubtitleFamily = 'Manrope',
    this.fontTitleWeight = 400,
    this.fontSubtitleWeight = 400,
    this.fontTitleColor = AppColors.greenForest,
    this.fontSubtitleColor = AppColors.greenForest,
    this.letterSpacingTitle = 0,
    this.letterSpacingSubtitle = 0,
    this.spacingTitleSubtitle = 10,
    this.crossAlignment = CrossAxisAlignment.start,
  });

  FontWeight getFontWeight(int weight) {
    return FontWeight.values.firstWhere(
      (w) => w.value == weight,
      orElse: () => FontWeight.w400,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: crossAlignment,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: GoogleFonts.getFont(
              fontTitleFamily,
              fontSize: fontTitleSize,
              fontWeight: getFontWeight(fontTitleWeight),
              color: fontTitleColor,
              letterSpacing: letterSpacingTitle,
              height: 1,
            ),
          ),

          SizedBox(height: spacingTitleSubtitle),

          Text(
            subtitle,
            style: GoogleFonts.getFont(
              fontSubtitleFamily,
              fontSize: fontSubtitleSize,
              fontWeight: getFontWeight(fontSubtitleWeight),
              color: fontSubtitleColor,
              letterSpacing: letterSpacingSubtitle,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
