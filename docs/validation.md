# Validation du 14 novembre 2026

## Environnement

Windows, Flutter 3.50.0, Dart 3.14.0, Android Studio JBR 21, Gradle 9.5, NDK 28.2.13676358 et CMake 3.22.1. Téléphone USB Samsung SM-S942B, Android 17, ARM64. Aucun test iOS.

## Résultats

- `flutter analyze` : aucune anomalie.
- `flutter test` : 5 tests réussis (PGN, règles/mat, UCI, SQLite/déduplication, navigation UI).
- `flutter build apk --debug --target-platform android-arm64` : réussi. Première compilation ~613 s, incluant installation des composants Android.
- `flutter test integration_test/native_test.dart -d RFGL21VBF1E` : réussi sur le téléphone, 9 s hors compilation/installation.

Preuve moteur obtenue sur l’appareil : identité UCI Stockfish 18, position initiale, profondeur 13, score +47 centipions côté blancs, meilleur coup e2e4, 4002 ms incluant première copie/initialisation des NNUE pour un budget de recherche de 1000 ms. Le test valide la légalité du meilleur coup et le mat en un sur une FEN de référence.

Le timer de l’isolate UI a continué de tourner (150 ticks sur le scénario complet). Le bouton de retournement de l’échiquier a répondu pendant une recherche de 15 s ensuite annulée. Sauvegarde et relecture après fermeture/réouverture de SQLite vérifiées. Annulation puis quit/start et nouvelle analyse validées.

Le test n’a besoin d’aucun réseau ; les réseaux sont embarqués. Les radios du téléphone n’ont pas été modifiées. Ceci est une validation fonctionnelle en debug, pas un benchmark release ni une mesure de batterie ou de fluidité à 60/120 fps.

## Limites

APK debug ARM64 initial ~316 Mo : NNUE et moteurs supplémentaires transitifs. Réduire les bibliothèques inutilisées et mesurer le build release avant distribution. Pas de signature de production. L’outil Android cmdline-tools n’est pas installé ; Gradle a pu installer NDK/CMake grâce aux licences SDK déjà présentes. Flutter est disponible par chemin absolu, pas ajouté au PATH global.

Vérification visuelle sur le Samsung : pièces blanches/noires corrigées via police Noto embarquée (les pions Unicode étaient initialement rendus comme emojis), barre système lisible et contrôles adaptés à la largeur mobile. Version normale réinstallée après les tests instrumentés.

## Phase 2 — synchronisation Chess.com

Validation réelle avec le compte public ImFIXAR autorisé par l’utilisateur :
- 25 archives mensuelles traitées.
- 1 755 parties standards importées ; 12 Chess960 ignorées (vérifié dans les réponses API, aucun PGN standard rejeté).
- 837 victoires, 79 nulles, 839 défaites.
- Deux synchronisations consécutives sans doublons, total inchangé.
- Partie importée de 78 demi-coups ouverte et rejouée dans l’atelier.
- Lecture de la base persistante depuis une nouvelle connexion, sans accès réseau.
- Scénario instrumenté réussi en 25 s hors compilation et installation ; 23 657 ms mesurées pour le parcours import/actualisation/relecture.

`flutter test` : 12 tests réussis. Nouveaux tests : validation du pseudonyme/domaine, exclusion des variantes et parties en cours, parsing illégal, déduplication, cache 304, filtres et agrégats, panne réseau/reprise, annulation/checkpoint, HTTP 429/Retry-After, migration v1 vers v2 préservant une analyse.

Le premier test instrumenté a signalé l’avertissement Drift pour deux connexions de base simultanées ; le test est ajusté pour fermer la première avant réouverture. Le code applicatif utilise une seule base via Riverpod. Pas de mesure de batterie ni de benchmark release dans cette phase.

Validation finale dans la version normale 0.2 : import déclenché depuis le formulaire, écran affichant 1 755 parties, puis fermeture forcée et relance du processus Android. Les 1 755 parties sont toujours présentes sans synchronisation automatique. Analyse statique finale : aucune anomalie.
