import 'package:chessmate/application/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';
import 'package:chessmate/main.dart';
import 'package:chessmate/application/sync_providers.dart';
import 'package:chessmate/data/database.dart';
import 'package:chessmate/data/game_store.dart';
import 'package:chessmate/domain/replay.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('ImFIXAR : import réel, actualisation, relecture et accès local', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    router.go('/games');
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const ChessMateApp(),
      ),
    );
    for (
      var i = 0;
      i < 30 && find.byKey(const Key('username')).evaluate().isEmpty;
      i++
    ) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.enterText(find.byKey(const Key('username')), 'ImFIXAR');
    await tester.ensureVisible(find.byKey(const Key('sync')));
    await tester.tap(find.byKey(const Key('sync')));
    await tester.pump();
    final watch = Stopwatch()..start();
    while (container.read(syncProvider).running &&
        watch.elapsed < const Duration(minutes: 4)) {
      await tester.pump(const Duration(milliseconds: 300));
    }
    final status = container.read(syncProvider);
    expect(status.running, isFalse, reason: 'Délai dépassé');
    expect(status.failed, isFalse, reason: status.message);
    expect(status.completed, greaterThan(0));
    final store = container.read(gameStoreProvider);
    final before = await store.watchSummary('imfixar').first;
    expect(before.total, greaterThan(0));
    final first = (await store.page(const GameFilter('imfixar'), 0)).first;
    expect(Replay.parse(first.pgn).moves, isNotEmpty);
    await container.read(syncProvider.notifier).start('imfixar');
    expect(container.read(syncProvider).failed, isFalse);
    final after = await store.watchSummary('imfixar').first;
    expect(after.total, before.total);
    await tester.pump();
    await tester.scrollUntilVisible(
      find.byKey(ValueKey('game-${first.id}')),
      450,
      scrollable: find.byType(Scrollable).first,
      maxScrolls: 20,
    );
    await tester.tap(find.byKey(ValueKey('game-${first.id}')));
    await tester.pumpAndSettle();
    expect(find.text('${first.white} — ${first.black}'), findsOneWidget);
    expect(find.byTooltip('Coup suivant'), findsOneWidget);
    await tester.ensureVisible(find.byTooltip('Coup suivant'));
    await tester.tap(find.byTooltip('Coup suivant'));
    await tester.pump();
    expect(find.text('1 / ${first.plyCount}'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await container.read(databaseProvider).close();
    final reopened = AppDatabase();
    expect(
      (await GameStore(
        reopened,
      ).page(const GameFilter('imfixar'), 0)).first.url,
      first.url,
    );
    await reopened.close();
    // ignore: avoid_print
    print(
      'SYNC_DEVICE_PROOF account=imfixar archives=${status.completed} games=${after.total} wins=${after.wins} draws=${after.draws} losses=${after.losses} skipped=${status.skipped} elapsed=${watch.elapsedMilliseconds}ms replay=${first.plyCount}plies',
    );
  });
}
