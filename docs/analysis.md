# Analyse

Actuel : évaluation d’une position d’une partie terminée. Stockfish exprime son score du point de vue du camp au trait ; ChessMate inverse le signe quand les noirs jouent pour afficher constamment le point de vue blanc. Mat reste un score distinct, jamais assimilé à un nombre de centipions. Les positions terminales désactivent l’analyse. PV et meilleur coup affichés en notation UCI.

Les modes correspondent à 1500, 5000 et 15000 ms demandées au moteur, hors initialisation et sauvegarde. Aucun score de précision ou classement de coups n’est encore calculé.

Phase 3 : comparer les probabilités de gain avant/après chaque coup du point de vue de son auteur ; étudier et citer la méthode publique Lichess avant fixation de la formule et des seuils. Traiter mats, bornes, profondeur et fiabilité. Ne pas annoncer une équivalence avec Chess.com. Phase 5 : valider stabilité et unicité de la meilleure continuation avant génération de puzzle.
