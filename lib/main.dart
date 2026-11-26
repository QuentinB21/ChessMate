import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'presentation/study_screen.dart';
import 'presentation/games_screen.dart';
import 'presentation/library_screen.dart';
import 'presentation/design.dart';

void main() => runApp(const ProviderScope(child: ChessMateApp()));
final themeProvider = NotifierProvider<ThemePreference, ThemeMode>(
  ThemePreference.new,
);

class ThemePreference extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.dark;
  void setMode(ThemeMode mode) => state = mode;
  void toggle() =>
      state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
}

final router = GoRouter(
  initialLocation: '/games',
  routes: [
    GoRoute(path: '/games', builder: (_, _) => const GamesScreen()),
    GoRoute(
      path: '/games/:id',
      builder: (_, state) => SavedGameScreen(
        id: int.parse(state.pathParameters['id']!),
        player: state.uri.queryParameters['player'],
      ),
    ),
    GoRoute(path: '/', builder: (_, _) => const StudyScreen()),
    GoRoute(path: '/library', builder: (_, _) => const LibraryScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
  ],
);

class ChessMateApp extends ConsumerWidget {
  const ChessMateApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'ChessMate',
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    locale: const Locale('fr'),
    supportedLocales: const [Locale('fr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    themeMode: ref.watch(themeProvider),
    theme: Design.theme(Brightness.light),
    darkTheme: Design.theme(Brightness.dark),
  );
}
