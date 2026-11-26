# Feuille de route

## Phase 0 — validation technique

- [x] Environnement Flutter stable 3.50.0 / Dart 3.14.0 installé.
- [x] Samsung SM-S942B détecté par ADB (Android 17, ARM64).
- [x] Comparaison des intégrations et choix Stockfish 18 natif.
- [x] Réseaux NNUE officiels embarqués et SHA-256 vérifiés.
- [x] Adaptateur UCI, annulation et persistance Drift implémentés.
- [x] Tests locaux et analyse statique.
- [x] Compilation Android et validation moteur sur appareil : tests natifs réussis, voir validation.md.
- [ ] Validation iOS sur macOS (environnement indisponible).

## Phase 1 — premières fondations

- [x] Structure modulaire, Riverpod, go_router, SQLite.
- [x] Écran français, thèmes clair/sombre, échiquier retournable.
- [x] Relecture PGN locale, sélection des coups, import par collage.
- [x] Analyse de position et bibliothèque locale.
- [ ] Échiquier avec déplacement des pièces, choix de promotion et thèmes de cases.
- [ ] Paramètres persistants et internationalisation complète.

## Phases suivantes

3. File d’analyse de parties, cache, précision et classification documentées.
4. Statistiques avancées et ouvertures.
5. Exercices validés et répétition espacée.
6. Benchmarks en release, batterie, accessibilité, iOS et distribution signée.

Les tests de synchronisation et de migration v1 vers v2 sont réalisés. Les tests de classification, exercices et migrations ultérieures accompagneront leur implémentation.


## Phase 2 — synchronisation réalisée

- [x] Profil public et statistiques API conservés localement.
- [x] Synchronisation séquentielle des archives, reprise et cache HTTP.
- [x] Déduplication et migration SQLite v1 vers v2.
- [x] Historique paginé, filtres cadence/adversaire et relecture.
- [x] Compteurs locaux de résultats et taux de victoire.
- [x] Tests de synchronisation, migration et import réel ImFIXAR sur Samsung.
- [ ] Filtres date, résultat, couleur et ouverture.
