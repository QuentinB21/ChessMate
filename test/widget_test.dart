import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chessmate/main.dart';
void main(){
  testWidgets('Analyse compacte : navigation visible et sélection avant le coup', (tester) async {
    router.go('/');
    tester.view.physicalSize=const Size(360,780);tester.view.devicePixelRatio=1;
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const ProviderScope(child:ChessMateApp()));
    await tester.pumpAndSettle();
    expect(find.text('Avant 1. e4 · Blancs jouent'),findsOneWidget);
    expect(find.text('0 / 15'),findsOneWidget);
    expect(find.byKey(const Key('analyze')).hitTestable(),findsOneWidget);
    await tester.tap(find.byTooltip('Coup suivant'));await tester.pump();
    expect(find.text('Avant 1… e5 · Noirs jouent'),findsOneWidget);
    expect(find.text('1 / 15'),findsOneWidget);
    await tester.tap(find.byTooltip('Retourner l’échiquier'));await tester.pump();
  });
}
