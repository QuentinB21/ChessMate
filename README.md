# ChessMate

Application Flutter française d’étude de parties terminées, sans backend.

## Démarrer

Flutter stable 3.50.0 / Dart 3.14.0. Android SDK et NDK requis.
Sur ce poste, Flutter est installé dans `C:\Users\bquen\.local\share\flutter\bin` (à ajouter au PATH de votre terminal).

```powershell
./scripts/prepare-nnue.ps1
flutter pub get
dart run build_runner build
flutter test
flutter run -d RFGL21VBF1E
```

Les deux réseaux NNUE (112 Mo au total) sont embarqués dans l’APK mais exclus de Git. Le script les télécharge et vérifie leur SHA-256. L’application ne les télécharge jamais. Seule la synchronisation Chess.com nécessite une connexion réseau.

## Périmètre

- Relecture d’une partie exemple et import par collage d’un PGN terminé.
- Échiquier retournable, navigation par demi-coup, thèmes clair/sombre.
- Stockfish 18 natif, trois budgets de calcul, interruption.
- Score côté blancs, meilleur coup et variante UCI.
- Sauvegarde SQLite via Drift et consultation des 30 dernières positions.

La synchronisation Chess.com et les compteurs de résultats sont disponibles. Les statistiques avancées et exercices restent à venir. Les modes actuels sont des budgets par position, pas encore une analyse complète de partie. Le thème ne persiste pas encore.

```powershell
flutter analyze
flutter test
flutter test integration_test/native_test.dart -d RFGL21VBF1E
flutter build apk --debug --target-platform android-arm64
```

Voir [la feuille de route](docs/roadmap.md) et [l’intégration moteur](docs/stockfish.md).

## Licence

GPL-3.0, voir LICENSE et docs/licenses.md. Aucun build de distribution signé n’est préparé. iOS est généré mais non testé : macOS/Xcode sont nécessaires.

Résultats détaillés des essais sur appareil : [validation](docs/validation.md).

## Synchronisation Chess.com — version 0.2

Import par pseudonyme public, reprise, cache HTTP et déduplication. Historique local paginé, filtres cadence/adversaire, résultats et taux de victoire. Les parties importées s’ouvrent dans l’atelier. Seule la synchronisation nécessite un accès réseau ; analyse et relecture restent locales.

Test sur appareil : `flutter test integration_test/sync_test.dart -d RFGL21VBF1E` (importe le compte public ImFIXAR autorisé pour la validation).
