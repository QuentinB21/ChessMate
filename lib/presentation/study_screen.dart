import 'dart:math' as math;

import 'package:dartchess/dartchess.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/review_controller.dart';
import '../domain/move_comparison.dart';
import '../domain/replay.dart';
import 'chess_board.dart';
import 'design.dart';

class StudyScreen extends ConsumerStatefulWidget {
  const StudyScreen({super.key, this.pgn, this.title, this.player});
  final String? pgn, title, player;
  @override
  ConsumerState<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen>
    with WidgetsBindingObserver {
  late Replay replay;
  late ReviewController controller;
  late Map<String, String> headers;
  final movesScroll = ScrollController();
  int index = 0;
  bool flipped = false;
  @override
  void initState() {
    super.initState();
    final pgn = widget.pgn ?? samplePgn;
    replay = Replay.parse(pgn);
    headers = PgnGame.parsePgn(pgn).headers;
    flipped =
        widget.player != null &&
        headers['Black']?.toLowerCase() == widget.player!.toLowerCase();
    controller = ref.read(reviewProvider.notifier);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) controller.reset();
    });
  }

  @override
  void dispose() {
    controller.cancelWork();
    movesScroll.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) controller.stop();
  }

  String? get played => index < replay.moves.length
      ? standardUci(replay.positions[index], replay.moves[index])
      : null;
  void seek(int next) {
    setState(() => index = next.clamp(0, replay.moves.length));
    controller.select(replay.positions[index].fen, played);
    if (movesScroll.hasClients) {
      movesScroll.jumpTo(
        (index ~/ 2 * 44.0).clamp(0, movesScroll.position.maxScrollExtent),
      );
    }
  }

  void options() => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Réglages de l’analyse',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            for (final entry in const {
              1200: 'Rapide · 1,2 s par recherche',
              4000: 'Standard · 4 s par recherche',
              10000: 'Approfondie · 10 s par recherche',
            }.entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(entry.value),
                leading: Icon(
                  ref.read(reviewProvider).budget == entry.key
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                ),
                onTap: () {
                  controller.setBudget(entry.key);
                  Navigator.pop(context);
                },
              ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'Le moteur compare le meilleur coup au coup joué. La flèche indique une amélioration estimée. Les scores sont toujours du point de vue des blancs.',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reviewProvider);
    final position = replay.positions[index];
    final valid = state.fen == position.fen;
    final best = valid ? state.best : null,
        comparison = valid ? state.comparison : null;
    final better = comparison?.isBetter ?? false;
    final colors = Theme.of(context).colorScheme;
    final turn = position.turn == Side.white ? 'Blancs' : 'Noirs';
    final selected = index < replay.moves.length
        ? '${position.fullmoves}${position.turn == Side.white ? '.' : '…'} ${frenchSan(replay.moves[index])}'
        : 'Position finale';
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Retour aux parties',
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            controller.stop();
            context.canPop() ? context.pop() : context.go('/games');
          },
        ),
        title: const Text('Analyse'),
        actions: [
          IconButton(
            tooltip: 'Retourner l’échiquier',
            onPressed: () => setState(() => flipped = !flipped),
            icon: const Icon(Icons.flip_camera_android_outlined),
          ),
          IconButton(
            tooltip: 'Réglages de l’analyse',
            onPressed: options,
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          color: colors.surface,
          child: Row(
            children: [
              IconButton(
                tooltip: 'Début de la partie',
                onPressed: index == 0 ? null : () => seek(0),
                icon: const Icon(Icons.first_page),
              ),
              IconButton(
                tooltip: 'Coup précédent',
                onPressed: index == 0 ? null : () => seek(index - 1),
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: FilledButton.icon(
                  key: const Key('analyze'),
                  onPressed: position.isGameOver
                      ? null
                      : () {
                          state.enabled
                              ? controller.stop()
                              : controller.select(
                                  position.fen,
                                  played,
                                  start: true,
                                );
                        },
                  icon: Icon(state.enabled ? Icons.pause : Icons.play_arrow),
                  label: Text(state.enabled ? 'Pause' : 'Analyser'),
                ),
              ),
              IconButton(
                tooltip: 'Coup suivant',
                onPressed: index == replay.moves.length
                    ? null
                    : () => seek(index + 1),
                icon: const Icon(Icons.chevron_right),
              ),
              IconButton(
                tooltip: 'Fin de la partie',
                onPressed: index == replay.moves.length
                    ? null
                    : () => seek(replay.moves.length),
                icon: const Icon(Icons.last_page),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: LayoutBuilder(
          builder: (context, box) {
            final boardSize = math.min(
              box.maxWidth,
              math.max(160.0, box.maxHeight - 218),
            );
            final board = ChessBoard(
              fen: position.fen,
              flipped: flipped,
              playedMove: played,
              arrow: better ? best?.bestMove : null,
            );
            final header = Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title ??
                          '${headers['White'] ?? 'Blancs'} — ${headers['Black'] ?? 'Noirs'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    headers['Result'] ?? '',
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
            final info = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EvaluationBar(
                  evaluation: best,
                  whiteToMove: position.turn == Side.white,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          index < replay.moves.length
                              ? 'Avant $selected · $turn jouent'
                              : selected,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '$index / ${replay.moves.length}',
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'COUP JOUÉ',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: colors.onSurfaceVariant,
                                  letterSpacing: 1,
                                ),
                              ),
                              Text(
                                index < replay.moves.length
                                    ? frenchSan(replay.moves[index])
                                    : '—',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.busy && valid
                                    ? 'CALCUL EN COURS…'
                                    : better
                                    ? 'MEILLEUR COUP'
                                    : best == null
                                    ? 'STOCKFISH 18'
                                    : comparison?.best.bestMove == played
                                    ? 'MEILLEUR COUP JOUÉ'
                                    : 'PROPOSITION DU MOTEUR',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: better
                                      ? Design.arrow
                                      : colors.onSurfaceVariant,
                                  letterSpacing: .5,
                                ),
                              ),
                              Text(
                                state.error ??
                                    (best == null
                                        ? 'Touchez Analyser'
                                        : sanOf(position, best.bestMove)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: best == null ? 14 : 18,
                                  fontWeight: FontWeight.w600,
                                  color: better
                                      ? Design.arrow
                                      : colors.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 24,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          best == null
                              ? 'Sélectionnez un coup pour le comprendre.'
                              : best.bestMove.isEmpty
                              ? 'Partie terminée'
                              : variationSan(position, best.pv),
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 2,
                  child: state.busy && valid
                      ? const LinearProgressIndicator()
                      : const SizedBox(),
                ),
              ],
            );
            final moveList = Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'Coups de la partie',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        best == null
                            ? 'Avant le coup sélectionné'
                            : 'Profondeur ${best.depth}',
                        style: TextStyle(
                          fontSize: 11,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: movesScroll,
                    itemExtent: 44,
                    itemCount: (replay.moves.length / 2).ceil(),
                    itemBuilder: (context, row) => Row(
                      children: [
                        SizedBox(
                          width: 44,
                          child: Center(
                            child: Text(
                              '${row + 1}.',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                          ),
                        ),
                        for (final ply in [row * 2, row * 2 + 1])
                          Expanded(
                            child: ply >= replay.moves.length
                                ? const SizedBox()
                                : Semantics(
                                    selected: index == ply,
                                    child: InkWell(
                                      key: ValueKey('ply-$ply'),
                                      onTap: () => seek(ply),
                                      child: Container(
                                        height: 44,
                                        alignment: Alignment.centerLeft,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        color: index == ply
                                            ? colors.primary.withValues(
                                                alpha: .2,
                                              )
                                            : null,
                                        child: Text(
                                          frenchSan(replay.moves[ply]),
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w600,
                                            color: index == ply
                                                ? colors.primary
                                                : colors.onSurface,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
            if (box.maxWidth > box.maxHeight * 1.25) {
              return Row(
                children: [
                  SizedBox(width: box.maxHeight, child: board),
                  Expanded(
                    child: Column(
                      children: [
                        header,
                        info,
                        Expanded(child: moveList),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: [
                header,
                info,
                Center(
                  child: SizedBox(width: boardSize, child: board),
                ),
                Expanded(child: moveList),
              ],
            );
          },
        ),
      ),
    );
  }
}
