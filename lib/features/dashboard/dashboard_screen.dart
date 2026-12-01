import 'package:material_ui/material_ui.dart';
import 'package:olivet/app/loading/olivet_loading_controller.dart';
import 'package:olivet/features/components/feature_card_component.dart';
import 'package:olivet/features/dashboard/dashboard_screen_view_model.dart';

import '../../app/theme/app_colors.dart';
import '../../features/components/title_and_subtitle_text_component.dart';
import '../components/rectangle_list_component/rectangle_with_list_component.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final DashboardViewModel viewModel;

  final List<FeatureCardModel> featureCards = [
    const FeatureCardModel(
      icon: Icons.credit_card_outlined,
      title: 'Subscriptions',
      value: '€28.90 / month',
    ),
    const FeatureCardModel(
      icon: Icons.account_balance_wallet_outlined,
      title: 'Money',
      value: '€75 to receive',
      isHighlighted: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    viewModel = DashboardViewModel();
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/olivet_background.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleSubtitleComponent(
                        title: 'olivet',
                        subtitle: 'Keep life flowing.',
                        fontTitleSize: 42,
                        fontSubtitleSize: 13,
                        fontTitleFamily: 'Cormorant Garamond',
                        fontSubtitleFamily: 'Manrope',
                        fontTitleWeight: 800,
                        fontSubtitleWeight: 400,
                        letterSpacingTitle: -2.5,
                        spacingTitleSubtitle: 2,
                      ),

                      CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: const Icon(
                          Icons.eco_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  TitleSubtitleComponent(
                    title: 'Good morning.',
                    subtitle: 'Everything is in flow.',
                    fontTitleSize: 40,
                    fontSubtitleSize: 14,
                  ),

                  const SizedBox(height: 25),

                  RectangleListComponent(reminders: viewModel.reminders),

                  const SizedBox(height: 25),

                  SizedBox(
                    height: 110,
                    child: Row(
                      children: [
                        for (int i = 0; i < featureCards.length; i++) ...[
                          Expanded(child: FeatureCard(model: featureCards[i])),
                          if (i != featureCards.length - 1)
                            const SizedBox(width: 12),
                        ],
                      ],
                    ),
                  ),

                  // Row(
                  //   crossAxisAlignment: CrossAxisAlignment.stretch,
                  //   children: [
                  //     for (int i = 0; i < featureCards.length; i++) ...[
                  //       Expanded(
                  //         child: FeatureCard(
                  //           model: featureCards[i],
                  //           onTap: () {
                  //             // Navigate to the corresponding feature.
                  //           },
                  //         ),
                  //       ),
                  //       if (i != featureCards.length - 1)
                  //         const SizedBox(width: 12),
                  //     ],
                  //   ],
                  // ),

                  // ElevatedButton(
                  //   onPressed: () async {
                  //     OlivetLoadingController.setLoading(true);

                  //     await Future.delayed(const Duration(seconds: 4));

                  //     OlivetLoadingController.setLoading(false);
                  //   },
                  //   child: const Text('Test Olivet Loading'),
                  // ),
                  const SizedBox(height: 410),

                  // const Text(
                  //   'Your life, organized.',
                  //   style: TextStyle(
                  //     fontSize: 18,
                  //     fontWeight: FontWeight.w600,
                  //     color: AppColors.text,
                  //   ),
                  // ),

                  // const SizedBox(height: 16),

                  // GridView.count(
                  //   crossAxisCount: 2,
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   crossAxisSpacing: 12,
                  //   mainAxisSpacing: 12,
                  //   childAspectRatio: 1.15,
                  //   children: const [
                  //     FeatureCard(
                  //       icon: Icons.repeat,
                  //       title: 'Routines',
                  //       subtitle: 'Everyday activities',
                  //     ),
                  //     FeatureCard(
                  //       icon: Icons.inventory_2_outlined,
                  //       title: 'Belongings',
                  //       subtitle: 'Lent and borrowed',
                  //     ),
                  //     FeatureCard(
                  //       icon: Icons.credit_card,
                  //       title: 'Subscriptions',
                  //       subtitle: 'Recurring payments',
                  //     ),
                  //     FeatureCard(
                  //       icon: Icons.notifications_none,
                  //       title: 'Reminders',
                  //       subtitle: 'Things to remember',
                  //     ),
                  //   ],
                  // ),

                  // const SizedBox(height: 32),

                  // const Text(
                  //   'Coming up',
                  //   style: TextStyle(
                  //     fontSize: 18,
                  //     fontWeight: FontWeight.w600,
                  //     color: AppColors.text,
                  //   ),
                  // ),

                  // const SizedBox(height: 12),

                  // Container(
                  //   width: double.infinity,
                  //   padding: const EdgeInsets.all(20),
                  //   decoration: BoxDecoration(
                  //     color: AppColors.surface,
                  //     borderRadius: BorderRadius.circular(20),
                  //     border: Border.all(color: AppColors.border),
                  //   ),
                  //   child: const Text(
                  //     'Your upcoming activities and reminders '
                  //     'will appear here.',
                  //     style: TextStyle(
                  //       color: AppColors.secondaryText,
                  //       fontSize: 14,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
