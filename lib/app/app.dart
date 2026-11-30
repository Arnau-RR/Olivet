
import 'package:material_ui/material_ui.dart';
import 'theme/app_theme.dart';
import '../features/dashboard/dashboard_screen.dart';

class OlivetApp extends StatelessWidget {
  const OlivetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Olivet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const DashboardScreen(),
    );
  }
}
