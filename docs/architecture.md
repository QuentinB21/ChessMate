# Architecture

Phase 0 / fondations Phase 1. Flutter 3.50 et Dart 3.14 stables.

- `domain/` : relecture PGN immuable (dartchess), résultats et parsing UCI.
- `engine/` : contrat ChessEngine et adaptateur natif multistockfish.
- `data/` : SQLite, tables Drift et ouverture dans un isolate de fond.
- `application/` : injection et état asynchrone Riverpod, orchestration analyse/sauvegarde.
- `presentation/` : écran d’étude et bibliothèque. go_router gère les deux destinations.

Le moteur C++ et sa lecture stdout utilisent les isolates du plugin. L’UI attend des futures, sans calcul de moteur sur son isolate. Une seule analyse à la fois. Le passage en arrière-plan demande stop ; aucun service de fond. La base constitue la source persistante des résultats. Pas de serveur, de compte ou de télémétrie applicative.

Material UI est désormais fourni par le paquet officiel `material_ui` avec Flutter 3.50. Pas de couche de repository générique : les providers coordonnent directement les interfaces spécialisées. Le parsing des très gros PGN devra passer dans un isolate avant l’import de masse.

Phase 2 : sync/ gère HTTP, parsing hors isolate UI et transactions d’archives ; GameStore expose persistance, pagination et agrégats. Les providers orchestrent une seule synchronisation à la fois. GamesScreen est désormais l’accueil ; la route /games/:id ouvre le PGN enregistré sans accès réseau.
