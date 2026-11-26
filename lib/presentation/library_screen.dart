import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartchess/dartchess.dart';
import 'package:go_router/go_router.dart';

import '../application/providers.dart';
import '../domain/evaluation.dart';
import '../domain/move_comparison.dart';
import '../main.dart';
import 'app_navigation.dart';
import 'chess_board.dart';
import 'games_screen.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Analyses enregistrées')),
    bottomNavigationBar: const AppNavigation(index: 1),
    body: ref
        .watch(historyProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) =>
              const Center(child: Text('Impossible de lire les analyses.')),
          data: (rows) => rows.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Aucune position analysée',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Ouvrez une partie, sélectionnez un coup et touchez Analyser.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: () => context.go('/games'),
                          child: const Text('Choisir une partie'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: rows.length + 1,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      return const Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: Text(
                          'Vos 30 dernières positions. Touchez une position pour retrouver son évaluation et la variante calculée.',
                        ),
                      );
                    }
                    final row = rows[i - 1];
                    final e = Evaluation(
                      fen: row.fen,
                      bestMove: row.bestMove,
                      depth: row.depth,
                      cp: row.cp,
                      mate: row.mate,
                      pv: row.pv,
                      elapsedMs: row.elapsedMs,
                    );
                    final position = Chess.fromSetup(Setup.parseFen(row.fen));
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      leading: SizedBox(
                        width: 56,
                        child: ChessBoard(fen: row.fen),
                      ),
                      title: Text(
                        '${sanOf(position, row.bestMove)} · ${e.label}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${dateLabel(row.createdAt)} · profondeur ${row.depth}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        showDragHandle: true,
                        builder: (context) => SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Position enregistrée',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                EvaluationBar(
                                  evaluation: e,
                                  whiteToMove: position.turn == Side.white,
                                ),
                                ChessBoard(fen: row.fen),
                                const SizedBox(height: 12),
                                Text(
                                  'Stockfish propose ${sanOf(position, row.bestMove)}',
                                ),
                                Text(variationSan(position, row.pv)),
                                const SizedBox(height: 12),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
  );
}

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      bottomNavigationBar: const AppNavigation(index: 2),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Affichage',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          for (final entry in const {
            ThemeMode.dark: 'Sombre',
            ThemeMode.light: 'Clair',
            ThemeMode.system: 'Selon le téléphone',
          }.entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(entry.value),
              leading: Icon(
                mode == entry.key
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
              ),
              onTap: () => ref.read(themeProvider.notifier).setMode(entry.key),
            ),
          const Divider(),
          const SizedBox(height: 20),
          const Text(
            'Comment analyser une partie',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ouvrez une partie dans Parties. Touchez un coup dans la liste : le plateau affiche la position avant ce coup. Lancez Analyser, puis avancez avec les flèches.\n\nLa flèche ambre indique un meilleur coup estimé par Stockfish. Les cases bleues montrent le coup joué. Le score de la barre reste toujours du point de vue des blancs.',
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => context.push('/'),
            child: const Text('Ouvrir la partie exemple'),
          ),
          const SizedBox(height: 24),
          const Text(
            'Données et confidentialité',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          const Text(
            'Vos parties et analyses sont conservées sur cet appareil. Seul l’import des parties utilise Internet. Aucun mot de passe Chess.com n’est demandé. ChessMate est indépendant de Chess.com.',
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () =>
                showLicensePage(context: context, applicationName: 'ChessMate'),
            child: const Text('Licences open source'),
          ),
          const Text(
            'Pièces : Colin M. L. Burnett, GPLv2+. Police Barlow : OFL. Moteur Stockfish : GPLv3.',
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
