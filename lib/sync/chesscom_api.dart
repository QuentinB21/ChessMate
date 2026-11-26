import 'dart:async';
import 'dart:convert';
import 'dart:io';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

class SyncCancelled implements Exception {}

class SyncToken {
  bool cancelled = false;
  void check() {
    if (cancelled) throw SyncCancelled();
  }

  Future<void> delay(Duration duration) async {
    final until = DateTime.now().add(duration);
    while (DateTime.now().isBefore(until)) {
      check();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    check();
  }
}

class ApiResponse {
  const ApiResponse(this.status, this.body, this.headers);
  final int status;
  final String body;
  final Map<String, String> headers;
}

abstract interface class ApiTransport {
  Future<ApiResponse> get(Uri uri, Map<String, String> headers);
  void close();
}

class HttpApiTransport implements ApiTransport {
  final _client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
  @override
  Future<ApiResponse> get(Uri uri, Map<String, String> headers) async {
    final request = await _client
        .getUrl(uri)
        .timeout(const Duration(seconds: 25));
    request.followRedirects = false;
    headers.forEach(request.headers.set);
    try {
      final response = await request.close().timeout(
        const Duration(seconds: 25),
      );
      final body = await utf8.decoder
          .bind(response)
          .join()
          .timeout(const Duration(seconds: 30));
      return ApiResponse(response.statusCode, body, {
        for (final name in ['etag', 'last-modified', 'retry-after', 'location'])
          name: ?response.headers.value(name),
      });
    } on TimeoutException {
      request.abort();
      rethrow;
    }
  }

  @override
  void close() => _client.close(force: true);
}

class ChessComApi {
  ChessComApi(this.transport);
  final ApiTransport transport;
  static String normalizeUsername(String input) {
    final name = input.trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9_-]{2,50}$').hasMatch(name)) {
      throw ApiException(
        'Saisissez un pseudonyme Chess.com valide, sans URL ni espace.',
      );
    }
    return name;
  }

  static Uri endpoint(String name, [String suffix = '']) =>
      Uri.https('api.chess.com', '/pub/player/$name$suffix');
  static void validateUri(Uri uri) {
    if (uri.scheme != 'https' ||
        uri.host != 'api.chess.com' ||
        uri.hasPort ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        !uri.path.startsWith('/pub/player/')) {
      throw ApiException('Adresse d’archive Chess.com invalide.');
    }
  }

  Future<ApiResponse> get(
    Uri uri,
    SyncToken token, {
    String? etag,
    String? modified,
  }) async {
    validateUri(uri);
    final headers = {
      'User-Agent': 'ChessMate/0.2 (personal offline chess study)',
      'Accept': 'application/json',
      'If-None-Match': ?etag,
      'If-Modified-Since': ?modified,
    };
    for (var attempt = 0; attempt < 3; attempt++) {
      token.check();
      ApiResponse response;
      try {
        response = await transport.get(uri, headers);
      } on SocketException {
        throw ApiException(
          'Connexion indisponible. Vos parties importées restent accessibles.',
        );
      } on TimeoutException {
        throw ApiException(
          'Chess.com met trop de temps à répondre. Réessayez pour reprendre.',
        );
      }
      token.check();
      if (response.status == 200 || response.status == 304) return response;
      if (response.status == 404) {
        throw ApiException(
          'Joueur ou archive introuvable sur Chess.com. Vérifiez le pseudonyme.',
        );
      }
      if (response.status == 410) {
        throw ApiException(
          'Ces données ne sont plus disponibles sur Chess.com.',
        );
      }
      if (response.status == 429 || response.status >= 500) {
        final retry = response.headers['retry-after'];
        var wait = Duration(seconds: 2 << attempt);
        if (retry != null) {
          final seconds = int.tryParse(retry);
          if (seconds != null) {
            wait = Duration(seconds: seconds);
          } else {
            try {
              wait = HttpDate.parse(retry).difference(DateTime.now().toUtc());
            } on FormatException {
              /* Backoff standard. */
            }
          }
        }
        if (attempt == 2 || wait > const Duration(seconds: 60)) {
          throw ApiException(
            'Chess.com limite temporairement les requêtes ou est indisponible. Réessayez plus tard ; la progression est conservée.',
          );
        }
        await token.delay(wait.isNegative ? Duration.zero : wait);
        continue;
      }
      throw ApiException(
        'Chess.com a refusé la requête (HTTP ${response.status}). Réessayez ultérieurement.',
      );
    }
    throw ApiException('Synchronisation indisponible.');
  }

  static Map<String, dynamic> object(String body) {
    try {
      return jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException(
        'Réponse Chess.com illisible. Réessayez ultérieurement.',
      );
    }
  }
}
