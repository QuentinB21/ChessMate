import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../domain/evaluation.dart';
import 'design.dart';

Offset squareCenter(String square, double size, bool flipped) {
  final file = square.codeUnitAt(0) - 97;
  final rank = int.parse(square[1]) - 1;
  return Offset(
    ((flipped ? 7 - file : file) + .5) * size / 8,
    ((flipped ? rank : 7 - rank) + .5) * size / 8,
  );
}

class ChessBoard extends StatelessWidget {
  const ChessBoard({
    super.key,
    required this.fen,
    this.flipped = false,
    this.playedMove,
    this.arrow,
  });
  final String fen;
  final bool flipped;
  final String? playedMove, arrow;
  @override
  Widget build(BuildContext context) {
    final squares = <String>[];
    for (final c in fen.split(' ').first.split('')) {
      if (c == '/') continue;
      final count = int.tryParse(c);
      squares.addAll(count == null ? [c] : List.filled(count, ''));
    }
    const names = {
      'k': 'roi',
      'q': 'dame',
      'r': 'tour',
      'b': 'fou',
      'n': 'cavalier',
      'p': 'pion',
    };
    return RepaintBoundary(
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          children: [
            GridView.builder(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (_, i) {
                final s = flipped ? 63 - i : i;
                final piece = squares[s];
                final white = piece.isNotEmpty && piece == piece.toUpperCase();
                final coordinate =
                    '${String.fromCharCode(97 + s % 8)}${8 - s ~/ 8}';
                final light = (i ~/ 8 + i % 8).isEven;
                final selected =
                    playedMove != null &&
                    (playedMove!.startsWith(coordinate) ||
                        playedMove!.substring(2, 4) == coordinate);
                return Semantics(
                  label:
                      '$coordinate, ${piece.isEmpty ? 'vide' : '${names[piece.toLowerCase()]} ${white ? 'blanc' : 'noir'}'}',
                  child: ColoredBox(
                    color: selected
                        ? Color.alphaBlend(
                            Design.lastMove.withValues(alpha: .50),
                            light ? Design.boardLight : Design.boardDark,
                          )
                        : light
                        ? Design.boardLight
                        : Design.boardDark,
                    child: Stack(
                      children: [
                        if (piece.isNotEmpty)
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: ExcludeSemantics(
                                child: SvgPicture.asset(
                                  'assets/pieces/${white ? 'w' : 'b'}${piece.toUpperCase()}.svg',
                                ),
                              ),
                            ),
                          ),
                        if (i % 8 == 0)
                          Positioned(
                            top: 2,
                            left: 3,
                            child: Text(
                              coordinate[1],
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: light
                                    ? Design.boardDark
                                    : Design.boardLight,
                              ),
                            ),
                          ),
                        if (i ~/ 8 == 7)
                          Positioned(
                            bottom: 1,
                            right: 3,
                            child: Text(
                              coordinate[0],
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: light
                                    ? Design.boardDark
                                    : Design.boardLight,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            if (arrow != null && arrow!.length >= 4)
              Positioned.fill(
                child: IgnorePointer(
                  child: Semantics(
                    label:
                        'Meilleur coup : ${arrow!.substring(0, 2)} vers ${arrow!.substring(2, 4)}',
                    child: CustomPaint(
                      key: const Key('best-move-arrow'),
                      painter: MoveArrowPainter(arrow!, flipped),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class MoveArrowPainter extends CustomPainter {
  MoveArrowPainter(this.move, this.flipped);
  final String move;
  final bool flipped;
  @override
  void paint(Canvas canvas, Size size) {
    final from = squareCenter(move.substring(0, 2), size.width, flipped),
        to = squareCenter(move.substring(2, 4), size.width, flipped);
    final delta = to - from, distance = delta.distance;
    if (distance == 0) return;
    final unit = delta / distance,
        perpendicular = Offset(-unit.dy, unit.dx),
        cell = size.width / 8;
    final tip = to, base = tip - unit * cell * .35;
    final paint = Paint()
      ..color = Design.arrow.withValues(alpha: .90)
      ..strokeWidth = cell * .15
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(from, base, paint);
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(
          (base + perpendicular * cell * .24).dx,
          (base + perpendicular * cell * .24).dy,
        )
        ..lineTo(
          (base - perpendicular * cell * .24).dx,
          (base - perpendicular * cell * .24).dy,
        )
        ..close(),
      paint..style = PaintingStyle.fill,
    );
    canvas.drawCircle(from, cell * .09, paint);
  }

  @override
  bool shouldRepaint(covariant MoveArrowPainter old) =>
      old.move != move || old.flipped != flipped;
}

class EvaluationBar extends StatelessWidget {
  const EvaluationBar({
    super.key,
    required this.evaluation,
    required this.whiteToMove,
  });
  final Evaluation? evaluation;
  final bool whiteToMove;
  @override
  Widget build(BuildContext context) {
    final e = evaluation;
    final fraction = e == null
        ? .5
        : e.mate != null
        ? (e.mate == 0
              ? (whiteToMove ? 0.0 : 1.0)
              : e.mate! > 0
              ? 1.0
              : 0.0)
        : 1 / (1 + math.exp(-(e.cp ?? 0) / 300));
    return Semantics(
      label: e == null
          ? 'Évaluation non calculée'
          : 'Évaluation côté blancs : ${e.label}',
      child: SizedBox(
        height: 24,
        child: LayoutBuilder(
          builder: (_, constraints) => Stack(
            children: [
              const Positioned.fill(
                child: ColoredBox(color: Color(0xff42484e)),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: constraints.maxWidth * fraction,
                child: const ColoredBox(color: Color(0xffeeeee8)),
              ),
              Positioned(
                left: 8,
                top: 3,
                child: Text(
                  'BLANCS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: fraction > .2
                        ? const Color(0xff20252b)
                        : const Color(0xfff0f0eb),
                  ),
                ),
              ),
              Positioned(
                right: 6,
                top: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  color: const Color(0xffeeeee8),
                  child: Text(
                    e == null ? '—' : e.label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff20252b),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
