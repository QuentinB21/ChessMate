# Stockfish natif

Choix : multistockfish **0.5.0**, multistockfish_chess **0.3.0**, verrouillés dans pubspec et lockfile. Le paquet `stockfish` 1.8.1 déclare encore Dart <3 dans son manifeste, incompatible avec la stack actuelle. Les dernières versions de multistockfish changent de moteur : conservation explicite de Stockfish 18.

Sources : https://pub.dev/packages/multistockfish/versions/0.5.0 et https://github.com/lichess-org/dart-multistockfish.

FFI C++, protocole UCI, flavor latestNoNNUE. Deux réseaux officiels copiés des assets vers le support applicatif au premier démarrage :
- nn-c288c895ea92.nnue
- nn-37f18f62d772.nnue

Le script de préparation vérifie les SHA-256 complets. Aucun téléchargement à l’exécution. Premier lancement plus lent à cause de la copie (~112 Mo). Le plugin inclut également des variantes natives inutilisées : rationaliser la taille après mesure.

Handshake start/uci, configuration EvalFile/EvalFileSmall par le plugin, Threads=1, Hash=32 Mo, isready/readyok puis position/go. Interface moteur paramétrable (1–4 threads, 16–128 Mo) ; réglage utilisateur à ajouter. Budgets 1,5 / 5 / 15 s. Sortie normalisée côté blancs. Les bornes UCI ne remplacent pas un score exact. Stop interrompt ; quit permet le redémarrage. Les erreurs sont exposées dans l’UI.

## iOS : vérifications restantes

Le projet Xcode est généré. Sur macOS : installer Flutter identique, Xcode et CocoaPods ; désactiver Swift Package Manager si nécessaire pour les plugins CocoaPods (`flutter config --no-enable-swift-package-manager`), résoudre les pods, vérifier deployment target et frameworks multistockfish, compiler simulateur puis appareil ARM64. Exécuter le test natif, vérifier NNUE, SQLite, suspension/reprise et mémoire. Aucune compilation ni validation iOS effectuée sous Windows.
