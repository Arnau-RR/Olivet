import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:olivet/features/components/title_and_subtitle_text_component.dart';

class OlivetLoading extends StatelessWidget {
  const OlivetLoading({
    super.key,
    this.width = 180,
    this.height = 180,
    this.repeat = true,
    this.fit = BoxFit.contain,
  });

  static const String asset = 'assets/animations/olivet_loading.json';

  final double? width;
  final double? height;
  final bool repeat;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RepaintBoundary(
          child: Lottie.asset(
            asset,
            width: width,
            height: height,
            fit: fit,
            repeat: repeat,
            animate: true,
            frameRate: FrameRate.composition,
            options: LottieOptions(enableMergePaths: false),
          ),
        ),

        TitleSubtitleComponent(
          title: 'Getting everything ready...',
          subtitle: 'Just a moment while we organize things for you.',
          fontTitleSize: 20,
          fontSubtitleSize: 11,
          fontTitleFamily: 'Cormorant Garamond',
          fontSubtitleFamily: 'Manrope',
          fontTitleWeight: 500,
          fontSubtitleWeight: 400,
          letterSpacingTitle: -0.5,
          letterSpacingSubtitle: 0,
          spacingTitleSubtitle: 7,
          crossAlignment: CrossAxisAlignment.center,
        ),
      ],
    );
  }
}
