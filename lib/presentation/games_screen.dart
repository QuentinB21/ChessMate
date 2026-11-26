import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/sync_providers.dart';
import '../data/database.dart';
import '../data/game_store.dart';
import '../sync/chesscom_api.dart';
import 'app_navigation.dart';
import 'design.dart';
import 'study_screen.dart';

String dateLabel(DateTime date) {
  final d = date.toLocal();
  return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

String cadenceLabel(String cadence) =>
    const {
      'rapid': 'Rapide',
      'blitz': 'Blitz',
      'bullet': 'Bullet',
      'daily': 'Correspondance',
    }[cadence] ??
    cadence;
String timeLabel(String control) {
  final parts = control.split('+');
  final seconds = int.tryParse(parts.first);
  return seconds == null
      ? control
      : '${seconds % 60 == 0 ? seconds ~/ 60 : '${seconds}s'}${parts.length > 1 ? ' + ${parts[1]}' : ''}';
}

class GamesScreen extends ConsumerStatefulWidget {
  const GamesScreen({super.key});
  @override
  ConsumerState<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends ConsumerState<GamesScreen>
    with WidgetsBindingObserver {
  String? selected, cadence;
  String search = '';
  bool searching = false;
  int offset = 0;
  final scroll = ScrollController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    scroll.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      ref.read(syncProvider.notifier).cancel();
    }
  }

  Future<void> addAccount() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: AccountForm(
            onImport: (name) {
              setState(() {
                selected = name;
                offset = 0;
              });
              Navigator.pop(context);
              ref.read(syncProvider.notifier).start(name);
            },
          ),
        ),
      ),
    ),
  );
  void page(int next) {
    setState(() => offset = next);
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(playersProvider),
        progress = ref.watch(syncProvider);
    final colors = Theme.of(context).colorScheme;
    final players = accounts.asData?.value ?? <Player>[];
    final name = selected ?? (players.isEmpty ? null : players.first.username);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parties'),
        actions: [
          TextButton.icon(
            onPressed: progress.running || name == null
                ? null
                : () => ref.read(syncProvider.notifier).start(name),
            icon: const Icon(Icons.sync, size: 20),
            label: const Text('Actualiser'),
          ),
          IconButton(
            tooltip: 'Ajouter un compte',
            onPressed: progress.running ? null : addAccount,
            icon: const Icon(Icons.person_add_alt),
          ),
        ],
      ),
      bottomNavigationBar: const AppNavigation(index: 0),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            if (progress.running || progress.message.isNotEmpty)
              Container(
                width: double.infinity,
                color: colors.surface,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            progress.message,
                            key: const Key('sync-status'),
                            style: TextStyle(
                              fontSize: 13,
                              color: progress.failed
                                  ? colors.error
                                  : colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        if (progress.running)
                          TextButton(
                            onPressed: () =>
                                ref.read(syncProvider.notifier).cancel(),
                            child: const Text('Arrêter'),
                          ),
                        if (progress.failed)
                          TextButton(
                            onPressed: () => ref
                                .read(syncProvider.notifier)
                                .start(name ?? progress.username),
                            child: const Text('Réessayer'),
                          ),
                      ],
                    ),
                    if (progress.running)
                      LinearProgressIndicator(
                        value: progress.total == 0
                            ? null
                            : progress.completed / progress.total,
                      ),
                  ],
                ),
              ),
            Expanded(
              child: accounts.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => const Center(
                  child: Text('Impossible de lire vos comptes.'),
                ),
                data: (players) {
                  if (players.isEmpty) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Vos parties, prêtes à être étudiées.',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Importez votre historique, choisissez une partie, puis touchez Analyser pour comparer vos coups.',
                          ),
                          const SizedBox(height: 28),
                          AccountForm(
                            onImport: (name) {
                              setState(() => selected = name);
                              ref.read(syncProvider.notifier).start(name);
                            },
                          ),
                          const SizedBox(height: 20),
                          TextButton(
                            onPressed: () => context.push('/'),
                            child: const Text(
                              'Essayer avec une partie exemple',
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  final active =
                      players.where((p) => p.username == name).firstOrNull ??
                      players.first;
                  final player = active.username;
                  final summary = ref
                      .watch(summaryProvider(player))
                      .asData
                      ?.value;
                  final games = ref.watch(
                    gamesPageProvider((
                      GameFilter(player, timeClass: cadence, opponent: search),
                      offset,
                    )),
                  );
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: player,
                                  items: [
                                    for (final p in players)
                                      DropdownMenuItem(
                                        value: p.username,
                                        child: Text(
                                          p.displayName,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                  ],
                                  onChanged: progress.running
                                      ? null
                                      : (value) => setState(() {
                                          selected = value;
                                          offset = 0;
                                        }),
                                ),
                              ),
                            ),
                            if (summary != null)
                              Text(
                                '${summary.total} parties',
                                key: const Key('game-count'),
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                  fontSize: 14,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (summary != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: Row(
                            children: [
                              Text(
                                '${summary.wins} G',
                                style: const TextStyle(
                                  color: Design.success,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                '${summary.draws} N',
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                '${summary.losses} P',
                                style: const TextStyle(color: Design.error),
                              ),
                              const Spacer(),
                              Text(
                                '${summary.total == 0 ? 0 : (summary.wins / summary.total * 100).round()} % gagnées',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const Divider(),
                      SizedBox(
                        height: 52,
                        child: Row(
                          children: [
                            Expanded(
                              child: ListView(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                scrollDirection: Axis.horizontal,
                                children: [
                                  for (final value in const [
                                    null,
                                    'rapid',
                                    'blitz',
                                    'bullet',
                                    'daily',
                                  ])
                                    Padding(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: TextButton(
                                        style: TextButton.styleFrom(
                                          backgroundColor: cadence == value
                                              ? colors.primary.withValues(
                                                  alpha: .14,
                                                )
                                              : null,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                        onPressed: () => setState(() {
                                          cadence = value;
                                          offset = 0;
                                        }),
                                        child: Text(
                                          value == null
                                              ? 'Toutes'
                                              : cadenceLabel(value),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Rechercher un adversaire',
                              onPressed: () =>
                                  setState(() => searching = !searching),
                              icon: const Icon(Icons.search),
                            ),
                          ],
                        ),
                      ),
                      if (searching)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: TextFormField(
                            initialValue: search,
                            decoration: InputDecoration(
                              labelText: 'Adversaire',
                              suffixIcon: IconButton(
                                tooltip: 'Effacer la recherche',
                                onPressed: () => setState(() {
                                  search = '';
                                  searching = false;
                                  offset = 0;
                                }),
                                icon: const Icon(Icons.close),
                              ),
                            ),
                            textInputAction: TextInputAction.search,
                            onFieldSubmitted: (value) => setState(() {
                              search = value.trim();
                              offset = 0;
                            }),
                          ),
                        ),
                      Expanded(
                        child: games.when(
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                          error: (e, _) => const Center(
                            child: Text('Lecture impossible. Réessayez.'),
                          ),
                          data: (rows) => rows.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Aucune partie pour ces filtres.',
                                  ),
                                )
                              : RefreshIndicator(
                                  onRefresh: () => ref
                                      .read(syncProvider.notifier)
                                      .start(player),
                                  child: ListView.separated(
                                    controller: scroll,
                                    physics:
                                        const AlwaysScrollableScrollPhysics(),
                                    itemCount: rows.length,
                                    separatorBuilder: (_, _) => const Divider(
                                      indent: 16,
                                      endIndent: 16,
                                    ),
                                    itemBuilder: (_, i) => GameRow(
                                      game: rows[i],
                                      player: player,
                                      onTap: () => context.push(
                                        '/games/${rows[i].id}?player=$player',
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: offset == 0
                                  ? null
                                  : () => page(offset - 50),
                              child: const Text('Précédentes'),
                            ),
                            const Spacer(),
                            Text(
                              '${offset ~/ 50 + 1}',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: (games.asData?.value.length ?? 0) < 50
                                  ? null
                                  : () => page(offset + 50),
                              child: const Text('Suivantes'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AccountForm extends StatefulWidget {
  const AccountForm({super.key, required this.onImport});
  final ValueChanged<String> onImport;
  @override
  State<AccountForm> createState() => _AccountFormState();
}

class _AccountFormState extends State<AccountForm> {
  final input = TextEditingController();
  String? error;
  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  void submit() {
    try {
      widget.onImport(ChessComApi.normalizeUsername(input.text));
    } on ApiException catch (e) {
      setState(() => error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text(
        'Compte Chess.com',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 16),
      TextField(
        key: const Key('username'),
        controller: input,
        autocorrect: false,
        decoration: InputDecoration(
          labelText: 'Pseudonyme public',
          errorText: error,
        ),
        textInputAction: TextInputAction.go,
        onSubmitted: (_) => submit(),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        key: const Key('sync'),
        onPressed: submit,
        icon: const Icon(Icons.download_outlined),
        label: const Text('Importer les parties'),
      ),
      const SizedBox(height: 12),
      Text(
        'Aucun mot de passe. Après import, vos parties sont accessibles hors ligne. Application indépendante de Chess.com.',
        style: TextStyle(
          fontSize: 13,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}

class GameRow extends StatelessWidget {
  const GameRow({
    super.key,
    required this.game,
    required this.player,
    required this.onTap,
  });
  final Game game;
  final String player;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final white = game.white == player, draw = game.result == '1/2-1/2';
    final won = white ? game.result == '1-0' : game.result == '0-1';
    final result = draw
        ? 'Nulle'
        : won
        ? 'Gagnée'
        : 'Perdue';
    final color = draw
        ? Theme.of(context).colorScheme.onSurfaceVariant
        : won
        ? Design.success
        : Design.error;
    return Semantics(
      label:
          '$result contre ${white ? game.black : game.white}, ${dateLabel(game.endTime)}. Ouvrir la partie',
      child: InkWell(
        key: ValueKey('game-${game.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(
                width: 52,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      draw
                          ? '½'
                          : won
                          ? '1'
                          : '0',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                    Text(result, style: TextStyle(fontSize: 11, color: color)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      white ? game.black : game.white,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${white ? 'Blancs' : 'Noirs'} · ${cadenceLabel(game.timeClass)} ${timeLabel(game.timeControl)} · ${dateLabel(game.endTime)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class SavedGameScreen extends ConsumerWidget {
  const SavedGameScreen({super.key, required this.id, this.player});
  final int id;
  final String? player;
  @override
  Widget build(BuildContext context, WidgetRef ref) => ref
      .watch(storedGameProvider(id))
      .when(
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, _) => Scaffold(
          appBar: AppBar(),
          body: const Center(child: Text('Impossible de lire cette partie.')),
        ),
        data: (game) => game == null
            ? Scaffold(
                appBar: AppBar(),
                body: const Center(child: Text('Partie introuvable.')),
              )
            : StudyScreen(
                key: ValueKey(game.id),
                pgn: game.pgn,
                title: '${game.white} — ${game.black}',
                player: player,
              ),
      );
}
