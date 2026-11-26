import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart' hide Evaluation;
import 'package:dartchess/dartchess.dart';
import 'package:chessmate/domain/evaluation.dart';
import 'package:chessmate/domain/move_comparison.dart';
import 'package:chessmate/presentation/chess_board.dart';
Evaluation score(String move,{int? cp,int? mate})=>Evaluation(fen:'',bestMove:move,depth:16,cp:cp,mate:mate,pv:move,elapsedMs:100);
void main(){
  test('Flèche seulement si amélioration, du point de vue du joueur au trait',(){
    expect(MoveComparison(score('e2e4',cp:60),score('f2f3',cp:-90),'f2f3',true).isBetter,isTrue);
    expect(MoveComparison(score('d8h4',cp:-300),score('b8c6',cp:-70),'b8c6',false).isBetter,isTrue);
    expect(MoveComparison(score('d8h4',cp:-30),score('b8c6',cp:-70),'b8c6',false).isBetter,isFalse);
    expect(MoveComparison(score('e2e4',cp:30),score('d2d4',cp:24),'d2d4',true).isBetter,isFalse);
    expect(MoveComparison(score('e2e4',cp:90),score('e2e4',cp:20),'e2e4',true).isBetter,isFalse);
  });
  test('Mats gagnants et mats retardés correctement classés',(){
    expect(MoveComparison(score('d8h4',mate:-1),score('b8c6',cp:-300),'b8c6',false).isBetter,isTrue);
    expect(MoveComparison(score('a1b1',mate:-8),score('a1a2',mate:-2),'a1a2',true).isBetter,isTrue);
    expect(MoveComparison(score('a1b1',mate:5),score('a1a2',mate:2),'a1a2',true).isBetter,isFalse);
  });
  test('Géométrie de flèche dans les deux orientations',(){
    expect(squareCenter('a1',400,false),const Offset(25,375));
    expect(squareCenter('h8',400,false),const Offset(375,25));
    expect(squareCenter('a1',400,true),const Offset(375,25));
    expect(squareCenter('h8',400,true),const Offset(25,375));
  });
  test('Roque standard et variante lisible',(){
    final p=Chess.fromSetup(Setup.parseFen('r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1'));
    expect(standardUci(p,'O-O'),'e1g1');
    expect(standardUci(p,'O-O-O'),'e1c1');
    expect(variationSan(Chess.initial,'e2e4 e7e5 g1f3'),'1. e4 e5 2. Cf3');
  });
}
