# Synchronisation Chess.com

Implémentée avec la Published Data API officielle, sans mot de passe ni backend. Client dart:io HttpClient : aucune dépendance réseau supplémentaire. Source : https://support.chess.com/en/articles/9650547-what-is-the-pubapi-and-how-do-i-use-it (consultée le 14 novembre 2026).

## Parcours

1. Normaliser/valider le pseudonyme et récupérer /pub/player/{username}.
2. Récupérer /stats et sauvegarder profil/statistiques publiques en JSON local.
3. Lire /games/archives, dédupliquer les URL et trier les mois du plus récent au plus ancien.
4. Pour chaque archive, envoyer les validateurs persistants ETag et Last-Modified. Un 304 conserve les données locales ; un 200 déclenche le parsing JSON/PGN dans un isolate.
5. N’importer que les échecs standards, avec date de fin et résultat PGN définitif. Valider la légalité de la ligne principale. Les variantes et données invalides sont comptées comme ignorées.
6. Sauvegarder le mois et son checkpoint dans une même transaction SQLite. Déduplication globale par URL de partie ; les corrections renvoyées par l’API mettent la partie à jour.

Toutes les requêtes sont séquentielles. HTTP 429/5xx : maximum 3 tentatives, Retry-After respecté (secondes ou date), sinon backoff 2 puis 4 secondes. Si l’attente dépasse une minute, arrêter avec un message invitant à reprendre plus tard. Timeout de connexion 20 s, requête 25 s, corps 30 s. Aucun contournement du cache Chess.com.

## Reprise et limites

La reprise revalide les archives enregistrées (304 si inchangées) et poursuit les archives manquantes. Les mois anciens sont eux aussi revalidés afin de récupérer les corrections. L’annulation et le passage en arrière-plan arrêtent aux points de contrôle ; une requête en cours peut se terminer avant que l’arrêt soit visible. Une archive non validée n’est pas partiellement enregistrée. La dernière date de synchronisation complète n’est mise à jour qu’à la fin.

Les parties restent consultables et rejouables sans réseau. Les statistiques affichées portent sur les parties locales importées. Profil et statistiques de l’API sont conservés mais pas encore présentés en détail.

L’application n’est pas affiliée à Chess.com. Les archives peuvent être mises à jour avec retard par leur API. Les redirections de comptes renommés ne sont pas suivies automatiquement : utiliser le pseudonyme courant. Chess960 n’est pas importé. Le filtrage disponible porte sur cadence et adversaire ; date, résultat, couleur et ouverture restent à ajouter.

## Validation réelle

Compte autorisé ImFIXAR : 25 archives, 1 755 parties standards et 12 parties Chess960 ignorées. Deux synchronisations successives sur Samsung donnent le même total. 837 victoires, 79 nulles, 839 défaites. Voir validation.md.
