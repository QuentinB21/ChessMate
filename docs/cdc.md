# Projet : Application mobile d'analyse et de progression aux échecs

## 1. Contexte et objectif

Tu es un ingénieur logiciel senior spécialisé dans le développement mobile multiplateforme, les architectures logicielles performantes et les moteurs d'échecs.

Ta mission est de concevoir et développer une application mobile moderne, performante et entièrement gratuite, permettant aux utilisateurs de récupérer leurs parties Chess.com, de les analyser avec Stockfish, de consulter des statistiques avancées et de progresser grâce à des exercices générés à partir de leurs propres erreurs.

L'application devra fonctionner sur **Android et iOS**, avec un maximum de fonctionnalités disponibles hors ligne.

Elle doit constituer une véritable alternative personnelle aux fonctionnalités d'analyse et de statistiques payantes de Chess.com, sans chercher à reproduire à l'identique ses algorithmes propriétaires ou son identité visuelle.

L'application ne doit nécessiter aucun abonnement, aucun backend, aucun VPS et aucune API d'intelligence artificielle payante.

Le projet doit être conçu comme un produit sérieux, avec une architecture durable, des performances optimisées et une expérience utilisateur de grande qualité.

## 2. Stack technique

La stack retenue est :

| Composant | Technologie |
|---|---|
| Framework mobile | Flutter |
| Langage applicatif | Dart |
| Plateformes | Android et iOS |
| Moteur d'analyse | Stockfish 18 natif (C++) |
| Intégration moteur | FFI / UCI |
| Gestion des règles d'échecs | dartchess |
| Base de données | SQLite |
| Couche de persistance | Drift |
| Gestion d'état | Riverpod |
| Navigation | go_router |
| API externe | Chess.com Published Data API |

Utilise les versions stables compatibles les plus récentes.

Avant d'installer une dépendance, vérifie sa maintenance, sa compatibilité et sa pertinence. Les bibliothèques mentionnées constituent la direction technique souhaitée, mais tu peux proposer une alternative si une incompatibilité ou une limitation importante est démontrée.

Ne rajoute pas de technologies sans bénéfice concret.

En particulier, Rust n'est pas retenu pour la première version. Les calculs d'échecs intensifs sont réalisés par Stockfish, déjà optimisé en C++.

### Intégration Stockfish

Privilégie une intégration native, et non WebAssembly.

Étudie en priorité les packages Flutter existants tels que `stockfish` et `multistockfish`.

Sélectionne la solution offrant le meilleur équilibre entre performances, compatibilité Android/iOS, stabilité, maintenance et facilité d'intégration.

Stockfish doit pouvoir fonctionner intégralement hors ligne, y compris avec ses réseaux NNUE.

Vérifie et documente les conséquences de sa licence GPLv3 pour le projet.

## 3. Contraintes fondamentales

### 3.1. Architecture 100 % locale

Aucun serveur applicatif ne doit être nécessaire.

Toutes les données sont conservées localement, notamment :

- Les comptes Chess.com suivis.
- L'historique des parties.
- Les coups et positions.
- Les analyses Stockfish.
- Les statistiques.
- Les erreurs détectées.
- Les exercices générés.
- L'historique d'entraînement.
- Les paramètres utilisateur.

SQLite constituera la source de vérité locale.

L'unique service réseau nécessaire au fonctionnement initial est l'API publique de Chess.com pour récupérer les données des joueurs.

L'application doit rester pleinement exploitable hors ligne pour les données déjà importées.

### 3.2. Performance

Les performances sont une priorité.

- L'interface ne doit jamais être bloquée par une analyse Stockfish.
- Les traitements lourds doivent être réalisés en dehors de l'isolate UI.
- Les calculs déjà réalisés doivent être mis en cache.
- Les analyses doivent être interruptibles et reprendre lorsque cela est possible.
- Le nombre de threads et la mémoire consommée par Stockfish doivent être configurables.
- La consommation énergétique doit être maîtrisée.
- Les listes et graphiques doivent rester fluides avec plusieurs milliers de parties.
- Les données ne doivent pas être rechargées ou recalculées inutilement.
- Les tâches d'analyse doivent respecter les restrictions Android/iOS concernant l'exécution en arrière-plan.

Évite toute optimisation prématurée : mesure les performances, identifie les véritables problèmes et optimise les composants concernés.

### 3.3. Qualité logicielle

Je veux une architecture modulaire, claire, testable et maintenable.

Applique les principes de Clean Architecture lorsque cela apporte une réelle valeur, sans générer des couches d'abstraction inutiles.

Sépare explicitement :

- Présentation et interface.
- Gestion d'état.
- Domaine métier.
- Cas d'utilisation et services.
- Accès aux données.
- Intégrations externes.
- Gestion du moteur Stockfish.

Évite les services monolithiques et le couplage direct des widgets aux bases de données ou aux API.

Le moteur Stockfish devra être accessible à travers une interface abstraite, indépendante de son implémentation.

## 4. Fonctionnalités attendues

### 4.1. Importation Chess.com

Au premier démarrage, l'utilisateur doit pouvoir renseigner son pseudonyme Chess.com.

Il ne faut pas demander son mot de passe.

Utilise la Published Data API officielle de Chess.com.

Fonctionnalités attendues :

- Vérification de l'existence du joueur.
- Récupération des informations de profil.
- Récupération des statistiques disponibles.
- Récupération de la liste des archives mensuelles.
- Téléchargement et importation des parties.
- Parsing des PGN.
- Stockage SQLite.
- Déduplication.
- Synchronisation incrémentale.
- Actualisation manuelle.
- Indicateur de progression.
- Gestion des erreurs réseau.
- Gestion des limitations de débit.
- Exploitation du cache HTTP si disponible.

Les importations doivent être résilientes et pouvoir reprendre après une interruption.

Respecte les limites et conditions d'utilisation de l'API Chess.com.

### 4.2. Historique des parties

Créer un écran permettant de consulter toutes les parties importées.

Chaque partie doit afficher notamment :

- Date.
- Adversaire.
- Couleur jouée.
- Résultat.
- Cadence.
- Classement Elo.
- Ouverture identifiée, si disponible.
- État de l'analyse.
- Précision calculée, lorsqu'elle est disponible.

Prévoir des filtres par date, cadence, résultat, couleur, adversaire et ouverture.

L'utilisateur doit pouvoir ouvrir une partie et rejouer ses coups sur un échiquier interactif.

### 4.3. Analyse des parties avec Stockfish

L'utilisateur doit pouvoir lancer l'analyse d'une partie terminée.

Le système doit :

1. Reconstituer les positions à partir du PGN.
2. Identifier les positions successives.
3. Envoyer les positions au moteur Stockfish.
4. Récupérer les évaluations.
5. Identifier les meilleurs coups.
6. Comparer les coups réellement joués aux meilleurs coups.
7. Calculer la dégradation de l'évaluation.
8. Classifier les coups.
9. Enregistrer les analyses.
10. Afficher les résultats dans l'interface.

Prévoir notamment :

- Une barre d'évaluation.
- Un graphique de l'évolution de la partie.
- La navigation coup par coup.
- Les meilleurs coups proposés.
- Les principales variantes.
- Le nombre d'erreurs et de gaffes.
- Une estimation de la précision.
- Les moments critiques de la partie.

Les classifications devront s'appuyer sur une méthodologie explicite et documentée.

Étudie les méthodes open source de Lichess pour calculer la précision, en particulier la conversion des évaluations en probabilités de gain.

Ne cherche pas à reproduire artificiellement les valeurs propriétaires de Chess.com.

Il faudra correctement gérer les évaluations depuis la perspective du joueur, les positions de mat et les cas particuliers.

### 4.4. Modes d'analyse

Prévoir trois modes :

**Rapide**

Analyse légère pour obtenir rapidement un aperçu de la partie.

**Standard**

Analyse complète avec un compromis entre temps de calcul et qualité.

**Approfondi**

Analyse plus poussée des positions critiques, avec plusieurs variantes lorsque cela est pertinent.

Les paramètres exacts devront pouvoir être ajustés en fonction des benchmarks.

Une même position ne doit pas être recalculée inutilement si une analyse équivalente ou de meilleure qualité existe déjà dans le cache.

Les résultats doivent conserver les métadonnées nécessaires : version du moteur, paramètres, profondeur atteinte et autres informations pertinentes.

### 4.5. Statistiques globales

Créer un tableau de bord comprenant notamment :

- Nombre total de parties.
- Répartition victoires / défaites / nulles.
- Pourcentage de victoires.
- Évolution du classement Elo.
- Évolution de la précision.
- Comparaison blanc / noir.
- Performances selon la cadence.
- Performances selon l'ouverture.
- Adversaires les plus rencontrés.
- Nombre moyen d'erreurs par partie.
- Évolution des erreurs dans le temps.
- Comparaison des différentes périodes.

Distingue clairement les statistiques calculables directement à partir des PGN et celles nécessitant une analyse Stockfish.

Les graphiques doivent être interactifs et permettre de sélectionner différentes périodes.

### 4.6. Analyse des ouvertures

Identifier les ouvertures pratiquées et permettre de consulter :

- Les ouvertures les plus utilisées.
- Le nombre de parties par ouverture.
- Le taux de victoire.
- La précision moyenne.
- Les variantes fréquemment rencontrées.
- Les variantes dans lesquelles le joueur rencontre des difficultés.

Prévoir une identification fiable des ouvertures, reposant sur les informations PGN et éventuellement une base ECO locale.

### 4.7. Entraînement à partir des erreurs

C'est une fonctionnalité majeure du projet.

Lorsqu'une erreur intéressante est identifiée pendant une analyse, l'application doit pouvoir en faire un exercice.

Le fonctionnement attendu est le suivant :

1. Identifier une position précédant une erreur.
2. Vérifier qu'elle constitue un exercice pertinent.
3. L'enregistrer dans la base locale.
4. Afficher l'échiquier dans cette position.
5. Demander à l'utilisateur de trouver un meilleur coup.
6. Vérifier sa réponse.
7. Afficher éventuellement un indice.
8. Expliquer le meilleur coup à partir des variantes calculées.
9. Enregistrer sa réussite ou son échec.

Ne considère pas automatiquement toutes les erreurs comme des puzzles valides. Une position doit présenter une solution suffisamment claire et stable.

Prévoir ensuite un système de répétition espacée pour revoir les erreurs régulièrement.

### 4.8. Progression personnelle

Créer un espace permettant de mesurer la progression du joueur indépendamment de son seul Elo.

Les indicateurs pourront inclure :

- Précision moyenne dans le temps.
- Fréquence des gaffes.
- Erreurs récurrentes.
- Performances selon les phases de jeu.
- Maîtrise des ouvertures.
- Réussite aux exercices.
- Évolution de la correction des erreurs déjà rencontrées.

Les interprétations devront rester fondées sur les données réellement disponibles. Ne pas inventer de conclusions pédagogiques insuffisamment étayées.

## 5. Interface et expérience utilisateur

Je veux une application particulièrement soignée visuellement.

L'objectif n'est pas de produire une application technique avec une interface basique, mais une expérience mobile moderne et agréable à utiliser quotidiennement.

### Direction artistique

- Design moderne, sobre et premium.
- Mode sombre et mode clair.
- Typographie lisible et hiérarchie visuelle claire.
- Animations fluides.
- Transitions soignées.
- Interactions tactiles naturelles.
- Composants cohérents.
- Graphiques élégants.
- Échiquier personnalisable.
- Interface adaptative aux différentes tailles d'écran.
- Respect des bonnes pratiques d'accessibilité.

Utilise les capacités graphiques de Flutter pour proposer une expérience de grande qualité, mais évite les effets visuels inutilement gourmands.

Ne copie pas le design de Chess.com ou de Lichess.

La langue initiale sera le français, avec une architecture permettant d'ajouter l'anglais ultérieurement.

Prévoir les écrans suivants :

1. Onboarding et ajout du compte Chess.com.
2. Tableau de bord.
3. Historique des parties.
4. Visualisation et analyse d'une partie.
5. Statistiques.
6. Ouvertures.
7. Entraînement.
8. Paramètres.

## 6. Architecture de données

Utilise SQLite et Drift.

Propose un schéma cohérent comprenant au minimum les entités suivantes :

- Player
- Game
- Move
- AnalysisJob
- PositionEvaluation
- MoveAssessment
- TrainingPuzzle
- TrainingReview
- SyncState
- Settings

Adapte et enrichis ce modèle si nécessaire.

Le PGN brut d'une partie doit être conservé pour pouvoir recalculer les informations après une mise à jour des algorithmes.

Prévois les index, contraintes d'unicité et migrations nécessaires.

Évite de stocker inutilement plusieurs copies volumineuses des mêmes informations.

## 7. Tests et validation

Le projet doit être accompagné de tests automatisés pertinents.

Prévoir au minimum :

- Tests de parsing PGN.
- Tests de validation des positions.
- Tests des règles d'échecs.
- Tests de déduplication.
- Tests de synchronisation.
- Tests des calculs statistiques.
- Tests de classification des coups.
- Tests des migrations SQLite.
- Tests de communication UCI.
- Tests du cycle de vie Stockfish.
- Tests des interruptions et annulations d'analyse.
- Tests des principaux écrans.

Pour l'analyse, utiliser des positions FEN de référence et des cas connus afin de vérifier le comportement du moteur.

Prévoir des benchmarks pour mesurer les performances de l'importation et des analyses sur des appareils réels.

## 8. Organisation du développement

Ne cherche pas à implémenter toutes les fonctionnalités simultanément.

Développe le projet progressivement, en conservant une application exécutable et fonctionnelle à chaque étape.

### Phase 0 — Validation technique

Avant de construire les fonctionnalités, réaliser un prototype technique permettant de vérifier :

- La compilation Flutter Android.
- La compatibilité prévue avec iOS.
- L'intégration de Stockfish natif.
- Le chargement des réseaux NNUE.
- La communication UCI.
- L'analyse d'une position FEN.
- L'exécution sans blocage de l'interface.
- La persistance d'un résultat dans SQLite.

C'est une étape fondamentale : les choix d'intégration native doivent être validés avant de construire tout le projet dessus.

Si la compilation iOS n'est pas possible dans l'environnement courant, préparer sa configuration et documenter précisément les vérifications restant à faire sur macOS. Ne pas prétendre avoir testé iOS sans l'avoir fait.

### Phase 1 — Fondations applicatives

- Initialiser le projet Flutter.
- Installer les dépendances pertinentes.
- Créer l'architecture modulaire.
- Mettre en place Riverpod.
- Configurer Drift et SQLite.
- Développer les composants UI fondamentaux.
- Créer la navigation.
- Intégrer un échiquier interactif.
- Permettre de rejouer une partie PGN locale.

### Phase 2 — Chess.com

- Implémenter le client API.
- Ajouter un joueur par pseudonyme.
- Importer les archives et parties.
- Stocker les parties.
- Implémenter la synchronisation incrémentale.
- Créer l'historique consultable.
- Afficher les statistiques de base.

### Phase 3 — Analyse

- Finaliser l'intégration Stockfish.
- Implémenter la file d'analyse.
- Ajouter les modes d'analyse.
- Mettre en place le cache.
- Calculer la précision.
- Classifier les coups.
- Créer l'interface d'analyse complète.

### Phase 4 — Statistiques avancées

- Développer les tableaux de bord.
- Analyser les ouvertures.
- Ajouter les filtres temporels.
- Calculer les tendances de progression.
- Optimiser les performances avec un grand historique.

### Phase 5 — Entraînement

- Identifier les positions intéressantes.
- Générer les exercices.
- Créer l'interface de résolution.
- Ajouter les indices.
- Implémenter les révisions espacées.
- Suivre la progression de l'utilisateur.

### Phase 6 — Finalisation

- Optimiser les performances.
- Tester la consommation énergétique.
- Améliorer les animations.
- Finaliser les thèmes.
- Renforcer l'accessibilité.
- Tester Android et iOS.
- Documenter les limitations.
- Préparer des builds distribuables.

## 9. Documentation

Créer et maintenir :

- `README.md` : présentation et installation.
- `docs/architecture.md` : architecture et décisions techniques.
- `docs/stockfish.md` : intégration, fonctionnement et configuration du moteur.
- `docs/database.md` : modèle de données.
- `docs/chesscom-api.md` : fonctionnement de la synchronisation.
- `docs/analysis.md` : méthodologie d'analyse et de classification des coups.
- `docs/roadmap.md` : phases et avancement du projet.

Documente également les exigences de licence des dépendances.

Les choix techniques structurants doivent être justifiés, mais la documentation doit rester concise et utile.

## 10. Règles de travail

Tu disposes d'une autonomie importante pour faire avancer le développement.

- Examine le dépôt avant toute modification.
- Prends les décisions techniques raisonnables sans demander une validation à chaque étape.
- Vérifie les API et dépendances plutôt que d'inventer des interfaces.
- Privilégie les implémentations simples, robustes et performantes.
- Ne génère pas de code fictif ou de fonctionnalités annoncées comme terminées alors qu'elles ne fonctionnent pas.
- Ne remplace pas silencieusement Stockfish natif par une simulation.
- Ne rajoute pas de serveur ou de service cloud.
- N'implémente aucune assistance utilisable pendant une partie en cours. Les analyses des parties Chess.com concernent exclusivement les parties terminées.
- Exécute les tests et analyses statiques disponibles après les changements.
- Corrige les problèmes détectés avant de poursuivre.
- Explique clairement les limitations de l'environnement de développement.

Tu peux proposer une amélioration de l'architecture si elle apporte un bénéfice vérifiable en performances, fiabilité ou maintenabilité.

## 11. Ta première mission

**Commence immédiatement par la Phase 0, puis avance jusqu'à disposer d'une première version fonctionnelle des fondations de la Phase 1.**

Dans cet ordre :

1. Inspecte l'environnement de développement et le dépôt existant.
2. Vérifie les outils disponibles pour Flutter, Android et iOS.
3. Étudie les intégrations Stockfish compatibles.
4. Choisis et justifie l'architecture concrète.
5. Initialise le projet Flutter et sa structure.
6. Intègre Stockfish natif ou réalise le prototype d'intégration nécessaire.
7. Prouve qu'une position FEN peut être analysée localement et que son évaluation est récupérée correctement.
8. Implémente la persistance SQLite du résultat.
9. Crée une première interface soignée comportant un échiquier et permettant de lancer une analyse.
10. Exécute les validations et tests disponibles.
11. Mets à jour la documentation et la feuille de route.

**Critère de réussite initial :** disposer d'une application Android exécutable présentant un échiquier, capable d'analyser une position réelle avec Stockfish natif et d'enregistrer localement le résultat, sans backend et sans bloquer l'interface.

Prépare également la structure iOS, sans revendiquer de compatibilité non vérifiée.

À l'issue de cette première implémentation, présente un bilan concret : fichiers créés, fonctionnalités opérationnelles, tests réalisés, difficultés rencontrées et prochaine étape.

L'objectif final n'est pas une démonstration technique, mais une véritable application mobile de qualité, utilisable quotidiennement pour analyser ses parties Chess.com et progresser aux échecs.

Commence le développement.
