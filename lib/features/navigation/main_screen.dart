import 'package:material_ui/material_ui.dart';

import '../dashboard/dashboard_screen.dart';
import '../components/glass_nav_item_component.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    Center(child: Text('Routines')),
    Center(child: Text('Belongings')),
    Center(child: Text('Settings')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // el contenido pasa por detrás de la barra (necesario para el blur)
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: GlassNavBar(
        selectedIndex: _selectedIndex,
        onSelected: (i) => setState(() => _selectedIndex = i),
        items: const [
          GlassNavItem(Icons.home_outlined, Icons.home_rounded, 'Home'),
          GlassNavItem(
            Icons.repeat_rounded,
            Icons.repeat_on_rounded,
            'Routines',
          ),
          GlassNavItem(
            Icons.inventory_2_outlined,
            Icons.inventory_2_rounded,
            'Items',
          ),
          GlassNavItem(
            Icons.settings_outlined,
            Icons.settings_rounded,
            'Settings',
          ),
        ],
      ),
    );
  }
}
