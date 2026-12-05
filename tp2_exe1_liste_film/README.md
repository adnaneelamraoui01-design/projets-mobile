# 🎬 Movies App (Flutter)

Application Flutter qui affiche les films populaires de l'API [TMDB](https://www.themoviedb.org/) sous forme de grille. Un clic sur un film ouvre une page de détail avec sa grande affiche et son **synopsis**.

## ✨ Fonctionnalités

- **Grille des films populaires** : affiche et titre de chaque film dans une carte stylisée
- **Page de détail au clic** : en cliquant sur un film, une nouvelle page s'ouvre avec :
  - la grande affiche du film (animation fluide grâce à `Hero`)
  - le titre
  - le **synopsis complet** en français, dans un bloc dédié
- **Défilement infini** : les films de la page suivante se chargent automatiquement en bas de la grille
- **Gestion des erreurs** : message d'erreur et bouton « Réessayer » en cas de problème de connexion
- **Cas particuliers** : icône par défaut si le film n'a pas d'affiche, message « Aucun résumé disponible en français. » s'il n'a pas de synopsis
- **Thème sombre** avec une barre de navigation personnalisée

## 🔄 Fonctionnement : du clic au synopsis

1. L'écran d'accueil (`HomeScreen`) récupère les films via `ApiService` et les affiche dans une `GridView` de `MovieCard`.
2. Quand l'utilisateur **clique sur une carte**, `MovieCard` utilise `Navigator.push` pour ouvrir `MovieDetailScreen` en lui passant le film choisi.
3. `MovieDetailScreen` affiche l'affiche en grand, le titre et le **synopsis** du film (`movie.overview`, champ `overview` renvoyé par l'API TMDB).
4. Le bouton retour ramène à la grille, au même endroit.

## 📸 Captures d'écran

| Écran principal | Synopsis |
| :---: | :---: |
| ![Écran principal](lib/screenshots/pricniapl.png) | ![Synopsis](lib/screenshots/synopsis.png) |

## 👤 Auteur

Adnane
