import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';
import '../features/navigation/main_screen.dart';
import 'loading/olivet_global_loading.dart';

class OlivetApp extends StatelessWidget {
  const OlivetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Olivet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainScreen(),

      // GLOBAL LOADING
      builder: (context, child) {
        return OlivetGlobalLoading(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
