import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';
import '../screen/movie_detail_screen.dart'; // AJOUT : écran de détail

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Coupe tout ce qui dépasse de la forme de la carte
      clipBehavior: Clip.antiAlias,
      elevation: 6, // STYLE : ombre plus marquée

      // definis des coins arrondis
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // STYLE : coins plus arrondis
      // AJOUT : InkWell rend la carte cliquable (avec effet d'ondulation)
      child: InkWell(
        // AJOUT : au clic, on ouvre la page de détail du film
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailScreen(movie: movie),
            ),
          );
        },
        // Column : organise les éléments enfants verticalemen
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: "poster_${movie.id}",
                child: Image.network(
                  "${Constants.imageUrl}${movie.posterPath}",
                  fit: BoxFit.cover, //Remplit tout l'espace disponible
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.movie, size: 60),
                  ), //image de secour
                ),
              ),
            ),
            // S
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                border: const Border(
                  top: BorderSide(color: Colors.blue, width: 2),
                ),
              ),
              //affichje le titre du film
              child: Text(
                movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis, //ajoute ... si caz depasse 2 ligneq
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14, // STYLE : taille du titre
                ), //met le tritre en gras
              ),
            ),
          ],
        ),
      ),
    );
  }
}