# Base locale

## Schéma v2 implémenté

- PositionEvaluations : FEN, moteur, budget, profondeur, score cp/mat, meilleur coup, PV, durée, date. Unique (fen, engine, budgetMs).
- Players : pseudonyme normalisé (clé primaire), nom public, JSON profil/statistiques API, dernière synchronisation complète.
- Games : identifiant local, URL unique, PGN brut, joueurs, Elo, résultat, date de fin UTC, cadence, contrôle du temps, ouverture issue des en-têtes PGN, nombre de demi-coups.
- SyncStates : clé (username, archiveUrl), ETag, Last-Modified, nombre de parties ignorées et date de vérification. Référence vers Players.

Les parties sont partagées entre comptes suivis via les noms blanc/noir, sans copie du PGN. Index (white,endTime) et (black,endTime). Historique paginé par 50, ordonné par date puis identifiant. Agrégation SQL pour victoires/nulles/défaites. Les résultats d’analyse v1 sont conservés pendant la migration additive vers v2, testée automatiquement. Clés étrangères activées à l’ouverture.

L’écriture des parties d’un mois et du checkpoint est atomique. Les ouvertures sont des libellés fournis via ECOUrl/ECO, pas une reconnaissance ECO locale. Le PGN conserve les coups et commentaires ; les positions sont reconstruites à la relecture.

SQLite s’exécute dans un isolate de fond via Drift. Schéma généré : dart run build_runner build. Le PGN brut permet un retraitement ultérieur.

## À venir

Move normalisé si nécessaire, AnalysisJob, MoveAssessment, TrainingPuzzle, TrainingReview, Settings. Le cache empêchant une nouvelle recherche moteur et les paramètres d’analyse détaillés seront ajoutés avec la file d’analyse de parties. Chaque migration future devra conserver et tester les données existantes.
