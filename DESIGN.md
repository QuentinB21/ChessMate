# ChessMate — design de l’atelier

## Contexte
Application mobile personnelle d’étude des échecs. Action principale : ouvrir une partie terminée et comprendre le coup sélectionné. Positionnement utilitaire, adapté au joueur amateur. Adjectifs : précis (alignements), lisible (pièces dessinées), direct (actions nommées), calme (surfaces unies). Essence : plateau, lecture, décision. Référence : capture fournie par l’utilisateur, disposition barre horizontale / variantes / plateau / coups / commandes.

## Direction
Atelier graphite. L’échiquier est le centre de l’analyse, pas une carte dans une page promotionnelle. Signature : une ligne horizontale relie évaluation, coup sélectionné et flèche ambre sur le plateau. Accueil immédiatement consacré aux parties ; import dans une feuille dédiée. Navigation inférieure nommée Parties / Analyses / Réglages. Aucun écran fictif pour les fonctions futures.

## Tokens (adapter Flutter : design.dart)
Barlow Regular/Medium/SemiBold/Bold, Google Fonts OFL. Une famille à contrastes de graisse pour un outil mobile dense ; pas de police display décorative. Échelle 1,25, base 16 : 10,24 / 12,8 / 16 / 20 / 25 / 31,25. Nombres tabulaires. Corps 14–16, titres 20–25.

| Rôle | OKLCH de conception | Export sRGB Flutter |
|---|---|---|
| fond sombre | 0.23 0.008 250 | #1c2025 |
| surface | 0.28 0.009 250 | #272c32 |
| texte | 0.95 0.005 90 | #f0f0eb |
| secondaire | 0.74 0.012 250 | #aab1ba |
| séparation | 0.36 0.012 250 | #3b424b |
| action | 0.74 0.08 240 | #8db7d4 |
| flèche / meilleur | 0.80 0.14 80 | #edb64f |
| succès | 0.77 0.08 155 | #91bca3 |
| erreur | 0.74 0.11 25 | #e6a098 |
| case sombre | 0.53 0.07 250 | #4e7092 |
| case claire | 0.93 0.03 100 | #eeecd5 |

Clair : fond #f3f5f7, surface blanche, texte #20252b, secondaire #56616f, action #315f84. Plateau identique dans les deux modes. Rythme 4/8/12/16/24. Rayons 4 (contrôles), 12 (feuilles). Pas d’ombre décorative, contours fins. Animation limitée aux transitions natives ; aucune animation de navigation coup par coup.

## Parcours
Premier lancement : explication en une phrase, pseudonyme, importer, progression et reprise. Compte présent : identité et actualisation, compteur compact, filtres, liste de parties. Une ligne précise résultat, adversaire, couleur, date et cadence. Ajout de compte secondaire.
Analyse : joueurs, position avant le coup sélectionné, barre d’évaluation horizontale (blancs à gauche, score côté blancs), comparaison joué/proposé, variante SAN, plateau carré, liste des coups par paires. Navigation et bouton Analyser/Pause toujours accessibles en bas. Appui sur un coup = position avant ce coup ; cette convention est explicitement affichée. La flèche ne se superpose jamais à la position suivante.

## Analyse et états
Lancer active l’analyse de la position sélectionnée, puis l’analyse suit la navigation. Une seule recherche à la fois ; un nouveau coup annule la précédente, les résultats périmés sont ignorés. Le meilleur coup est comparé au coup réellement joué via UCI searchmoves à budget identique. Flèche si meilleur coup différent et gain estimé >= 15 cp, ou amélioration d’un score de mat. Aucun seuil propriétaire de classification. Valeurs approximatives à la profondeur atteinte, jamais présentées comme certitudes.

## Pièces et accessibilité
Pièces SVG cburnett par Colin M. L. Burnett (GPLv2+), conservées avec attribution. Flèche ambre dessinée localement, orientation correcte dans les deux sens, origine/destination accessibles. Cibles >=48 dp pour les actions principales. Libellés explicites et résultats textuels en plus des couleurs. UI normale sombre par défaut, thème clair disponible. Largeur de plateau adaptée à la hauteur disponible, liste des coups défilante indépendante ; mode compact en paysage. États vide, erreur, calcul, interrompu, terminal explicités.

## Audit
Suppression des slogans, titres surdimensionnés, cartes à grands rayons, boutons pilules et accents verts généralisés. Pas de gradient, de verre ou d’emojis. Priorité au plateau et aux parties réelles. Vérifications visuelles et fonctionnelles sur Samsung et tests de géométrie/comparaison avant livraison. Inspirer les évolutions des parcours mobiles de Mobbin, pas de catalogues de landing pages ; vérifier les licences des composants externes.
