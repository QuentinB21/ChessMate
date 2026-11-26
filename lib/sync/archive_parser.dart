import 'dart:convert';

import 'package:dartchess/dartchess.dart';

import '../domain/replay.dart';

class ImportedGame {
  const ImportedGame({
    required this.url,
    required this.pgn,
    required this.white,
    required this.black,
    required this.whiteRating,
    required this.blackRating,
    required this.result,
    required this.endTime,
    required this.timeClass,
    required this.timeControl,
    required this.opening,
    required this.plyCount,
  });
  final String url, pgn, white, black, result, timeClass, timeControl, opening;
  final int whiteRating, blackRating, endTime, plyCount;
}

class ParsedArchive {
  const ParsedArchive(this.games, this.skipped);
  final List<ImportedGame> games;
  final int skipped;
}

// Exécuté dans un isolate : JSON + validation PGN et légalité de la ligne principale.
ParsedArchive parseArchive((String, String) input) {
  final json = jsonDecode(input.$1) as Map<String, dynamic>;
  if (json['games'] is! List) {
    throw const FormatException('Archive sans liste de parties.');
  }
  final games = <ImportedGame>[];
  var skipped = 0;
  for (final item in json['games'] as List) {
    try {
      final g = item as Map<String, dynamic>;
      if (g['rules'] != 'chess' ||
          g['end_time'] is! int ||
          g['pgn'] is! String) {
        skipped++;
        continue;
      }
      final white = g['white'] as Map<String, dynamic>;
      final black = g['black'] as Map<String, dynamic>;
      final w = (white['username'] as String).toLowerCase();
      final b = (black['username'] as String).toLowerCase();
      if (w != input.$2 && b != input.$2) {
        skipped++;
        continue;
      }
      final pgn = g['pgn'] as String;
      final parsed = PgnGame.parsePgn(pgn);
      final result = parsed.headers['Result'];
      if (!['1-0', '0-1', '1/2-1/2'].contains(result)) {
        skipped++;
        continue;
      }
      final replay = Replay.parse(pgn);
      final url = g['url'] as String;
      if (url.isEmpty) {
        skipped++;
        continue;
      }
      final ecoUrl = parsed.headers['ECOUrl'];
      final opening = ecoUrl == null
          ? parsed.headers['ECO'] ?? ''
          : Uri.parse(ecoUrl).pathSegments.last.replaceAll('-', ' ');
      games.add(
        ImportedGame(
          url: url,
          pgn: pgn,
          white: w,
          black: b,
          whiteRating: (white['rating'] as num?)?.toInt() ?? 0,
          blackRating: (black['rating'] as num?)?.toInt() ?? 0,
          result: result!,
          endTime: g['end_time'] as int,
          timeClass: g['time_class'] as String? ?? 'unknown',
          timeControl: g['time_control'] as String? ?? '',
          opening: opening,
          plyCount: replay.moves.length,
        ),
      );
    } catch (_) {
      skipped++;
    }
  }
  return ParsedArchive(games, skipped);
}
