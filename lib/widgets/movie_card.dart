import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Coupe tout ce qui dépasse de la forme de la carte
      clipBehavior: Clip.antiAlias,

      // definis des coins arrondis
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      // Column : organise les éléments enfants verticalemen
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              "${Constants.imageUrl}${movie.posterPath}",
              fit: BoxFit.cover, //Remplit tout l'espace disponible
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(Icons.movie, size: 60),
              ), //image de secours si un probleme viebt
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            //affichje le titre du film
            child: Text(
              movie.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis, //ajoute ... si caz depasse 2 ligneq
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ), //met le tritre en gras
            ),
          ),
        ],
      ),
    );
  }
}