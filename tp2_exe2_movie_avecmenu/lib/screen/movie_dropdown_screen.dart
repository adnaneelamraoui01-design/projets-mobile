import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/constants.dart';
import '../models/movie.dart';

class MovieDropdownScreen extends StatefulWidget{
  const MovieDropdownScreen({super.key});
  @override
  State<MovieDropdownScreen> createState ()=>_MovieDropDownScreen();
}
class _MovieDropDownScreen extends State<MovieDropdownScreen>{
  final ApiService apiService=ApiService();
  List<Movie> movies=[];
  Movie? selectedMovie;

  int _page = 1;               // AJOUT : page courante
  bool _isLoadingMore = false; // AJOUT : true pendant le chargement de la page suivante
  bool _hasMore = true;        // AJOUT : false quand il n'y a plus de films

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMovies();
  }
  Future<void> fetchMovies() async{
    try{
      final data =await apiService.getPopularMovies();
      setState(() {
        movies=data;
        selectedMovie=data.isNotEmpty ?data.first:null;
      });
    }catch(e){
      debugPrint("Erreur : $e");
    }
  }

// AJOUT : charge la page suivante et l'ajoute à la liste existante
// (selectedMovie ne change pas, le film choisi reste affiché)
  Future<void> _loadMoreMovies() async {
    if (_isLoadingMore || !_hasMore) return;
    setState(() => _isLoadingMore = true);
    try {
      final data = await apiService.getPopularMovies(page: _page + 1);
      setState(() {
        _page++;
        movies.addAll(data);
        _hasMore = data.isNotEmpty; // si la page est vide, il n'y a plus de films
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() => _isLoadingMore = false);
      debugPrint("Erreur pagination : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movies Adnannne"),
        centerTitle: true, // STYLE : titre centré
        elevation: 0,      // STYLE : barre plus plate
      ),
      body: selectedMovie==null
          ?const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // STYLE : le dropdown est enveloppé dans un conteneur avec fond, bordure arrondie et ombre
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.blue.shade200, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline( // STYLE : enlève la ligne par défaut sous le dropdown
                child: DropdownButton<Movie?>( // AJOUT : Movie? pour autoriser l'item "Charger plus" (valeur null)
                  isExpanded: true,//menu deroulant
                  value:selectedMovie,
                  borderRadius: BorderRadius.circular(14), // STYLE : liste déroulante aux coins arrondis
                  dropdownColor: Colors.white,             // STYLE : fond de la liste
                  menuMaxHeight: 350,                      // STYLE : hauteur max de la liste (scroll au-delà)
                  icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.blue), // STYLE : icône flèche
                  iconSize: 28,
                  style: const TextStyle(fontSize: 15, color: Colors.black87), // STYLE : style de texte par défaut
                  // STYLE : ce qui s'affiche dans le bouton fermé (film sélectionné, avec petite icône)
                  selectedItemBuilder: (context) {
                    return [
                      ...movies.map((movie) {
                        return Row(
                          children: [
                            const Icon(Icons.movie_outlined, size: 20, color: Colors.blue),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                movie.title,
                                overflow: TextOverflow.ellipsis, // STYLE : coupe les titres trop longs
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        );
                      }),
                      if (_hasMore) const SizedBox.shrink(), // STYLE : correspond à l'item "Charger plus"
                    ];
                  },
                  items: [
                    ...movies.map((movie){
                      return DropdownMenuItem<Movie?>(
                        value: movie,
                        child: Row( // STYLE : chaque ligne a une icône + le titre, et l'élément sélectionné est mis en valeur
                          children: [
                            Icon(
                              Icons.local_movies_outlined,
                              size: 18,
                              color: movie == selectedMovie ? Colors.blue : Colors.grey,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                movie.title,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: movie == selectedMovie
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: movie == selectedMovie
                                      ? Colors.blue
                                      : Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    // AJOUT : dernier item du menu, déclenche le chargement de la page suivante
                    if (_hasMore)
                      DropdownMenuItem<Movie?>(
                        value: null,
                        child: Row( // STYLE : icône ou petit loader + texte
                          children: [
                            _isLoadingMore
                                ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                                : const Icon(Icons.expand_more, size: 20, color: Colors.blue),
                            const SizedBox(width: 10),
                            Text(
                              _isLoadingMore ? "Chargement..." : "Charger plus...",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                  onChanged: (Movie? newMovie){
                    if(newMovie !=null){
                      //pir la maj lorsque je selectionne autre film
                      setState(() =>
                      selectedMovie=newMovie
                      );
                    } else {
                      // AJOUT : l'item "Charger plus" a été choisi (valeur null)
                      _loadMoreMovies();
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                clipBehavior:Clip.antiAlias, // Coupe l'image proprement
                elevation: 4, // STYLE : ombre de la carte
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // STYLE : coins arrondis
                child: Column(
                  crossAxisAlignment:CrossAxisAlignment.start ,
                  children: [
                    Expanded(
                      child: Image.network("${Constants.imageUrl}${selectedMovie!.posterPath}",
                        width :double.infinity ,
                        fit:BoxFit.cover,
                        errorBuilder: (context,error,stackTrace)=>
                        const Center(
                            child: Icon(Icons.movie,size: 80)),
                      ),
                    ),
                    //bloc d info
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedMovie!.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          //partie dial synopsie et resume
                          Text(
                            selectedMovie!.overeview.isEmpty
                                ? "Aucun résumé disponible en français."
                                : selectedMovie!.overeview,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

        ),
      ),
    );
  }
}