import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';

// Page affichée quand on clique sur un film : grande card + synopsis complet
class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title, overflow: TextOverflow.ellipsis),
        backgroundColor: const Color(0xFF0D1B2A),
      ),
      // SingleChildScrollView : permet de scroller si le synopsis est long (évite l'overflow)
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          clipBehavior: Clip.antiAlias, // Coupe l'image proprement
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // même tag que dans MovieCard pour l'animation Hero
              Hero(
                tag: "poster_${movie.id}",
                child: Image.network(
                  "${Constants.imageUrl}${movie.posterPath}",
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    height: 300,
                    child: Center(child: Icon(Icons.movie, size: 80)),
                  ),
                ),
              ),
              //bloc d info
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Synopsis",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    //partie dial synopsie et resume (affiché en entier, sans maxLines)
                    Text(
                      movie.overview.isEmpty
                          ? "Aucun résumé disponible en français."
                          : movie.overview,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}