import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class AppNavigation extends StatelessWidget {
  const AppNavigation({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: index,
    onDestinationSelected: (i) =>
        context.go(['/games', '/library', '/settings'][i]),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.view_list_outlined),
        selectedIcon: Icon(Icons.view_list),
        label: 'Parties',
      ),
      NavigationDestination(
        icon: Icon(Icons.analytics_outlined),
        selectedIcon: Icon(Icons.analytics),
        label: 'Analyses',
      ),
      NavigationDestination(icon: Icon(Icons.tune), label: 'Réglages'),
    ],
  );
}
