import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:chessmate/application/providers.dart';
import 'package:chessmate/application/review_controller.dart';
import 'package:chessmate/presentation/study_screen.dart';
import 'package:chessmate/presentation/design.dart';
import 'package:chessmate/presentation/chess_board.dart';

const pgn='[White "Blancs"]\n[Black "Noirs"]\n[Result "1-0"]\n\n1. f3 e5 2. g4 Nc6 3. e4 d6 1-0';
void main(){
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Comparaison native et flèche sur un mat raté des noirs',(tester)async{
    final container=ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(container:container,child:MaterialApp(theme:Design.theme(Brightness.dark),home:const StudyScreen(pgn:pgn))));
    await tester.pumpAndSettle();
    for(var i=0;i<3;i++){await tester.tap(find.byTooltip('Coup suivant'));await tester.pump();}
    expect(find.text('Avant 2… Cc6 · Noirs jouent'),findsOneWidget);
    await tester.tap(find.byKey(const Key('analyze')));await tester.pump();
    final watch=Stopwatch()..start();
    while(container.read(reviewProvider).busy&&watch.elapsed.inSeconds<40){await tester.pump(const Duration(milliseconds:200));}
    final state=container.read(reviewProvider);
    expect(state.error,isNull);expect(state.comparison?.isBetter,isTrue);
    expect(state.best?.bestMove,'d8h4');expect(state.best?.mate,-1);
    expect(find.byKey(const Key('best-move-arrow')),findsOneWidget);
    expect(tester.widget<ChessBoard>(find.byType(ChessBoard)).arrow,'d8h4');
    await tester.tap(find.byTooltip('Retourner l’échiquier'));await tester.pump();
    expect(tester.widget<ChessBoard>(find.byType(ChessBoard)).flipped,isTrue);
    await tester.tap(find.byTooltip('Coup suivant'));await tester.pump();
    expect(find.byKey(const Key('best-move-arrow')),findsNothing);
    await tester.tap(find.byTooltip('Coup précédent'));await tester.pump();
    while(container.read(reviewProvider).busy&&watch.elapsed.inSeconds<60){await tester.pump(const Duration(milliseconds:200));}
    expect(container.read(reviewProvider).fen,state.fen);
    expect(tester.takeException(),isNull);
    container.read(reviewProvider.notifier).stop();
    await container.read(engineProvider).dispose();
    // ignore: avoid_print
    print('REVIEW_PROOF best=${state.best?.bestMove} mate=${state.best?.mate} played=${state.comparison?.playedUci} arrow=true orientation=both');
  });
}
