import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState()=>_HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen>{
  final ApiService apiService=ApiService();
  final ScrollController _scrollController = ScrollController(); // AJOUT : controller du scroll
  List<Movie> movies=[];
  bool isLoading=true;
  String? errorMessage; // Stocke un message d'erreur si l'appel API échoue

  int _page = 1;               // AJOUT : page courante
  bool _isLoadingMore = false; // AJOUT : true pendant le chargement de la page suivante
  bool _hasMore = true;        // AJOUT : false quand il n'y a plus de films

  @override
  void initState(){
    super.initState();
    fetchMovies();// Lance la récupération des films populaires
    _scrollController.addListener(_onScroll); // AJOUT : écoute le scroll
  }

// AJOUT : libère le controller quand l'écran est détruit
  @override
  void dispose(){
    _scrollController.dispose();
    super.dispose();
  }

// Méthode asynchrone qui récupère les films depuis l'API
  Future<void> fetchMovies() async {
    try{
      final data=await apiService.getPopularMovies();
      setState(() {
        movies=data;
        isLoading=false;
      });
    }catch(e){
      setState(() {
        isLoading=false;
        errorMessage="erreur de connexion probleme rencontre";
      });
      debugPrint("Erreur :$e");
    }
  }

// AJOUT : charge la page suivante et l'ajoute à la liste existante
  Future<void> _loadMoreMovies() async {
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
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("films populaire"),
        backgroundColor: const Color(0xFF0D1B2A),
        elevation: 0,
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }
  Widget _buildBody(){
    //ila kan connexion t9ila de connexion
    if(isLoading){
      return const Center(
          child: CircularProgressIndicator()//affiche un spinner centré
      );
    }
    //ila kan xi moxkil
    if(errorMessage!=null){
      return Center(
        child:  Column(
          mainAxisSize: MainAxisSize.min,//Prend uniquement la hauteur nécessaire aux enfants
          children: [
            Text(errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: (){
                setState(() {
                  isLoading=true;
                  errorMessage=null;
                });
                fetchMovies();
              },
              child: const Text("Resssayerrr"),
            ),
          ],
        ),
      );
    }
    //cas 3:data charge sans p^robleme
    return GridView.builder(
      controller: _scrollController, // AJOUT : sans lui, _onScroll n'est jamais appelé
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemCount: movies.length + (_isLoadingMore ? 1 : 0),//nombre total delement a fficher (+1 pour le spinner de chargement)
      itemBuilder: (context,index){
        // AJOUT : dernière case = spinner pendant le chargement de la page suivante
        if(index == movies.length){
          return const Center(child: CircularProgressIndicator());
        }
        return MovieCard(movie: movies[index]);
      },
    );
  }
  void _onScroll() {

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {

      if (!_isLoadingMore && _hasMore) {
        _loadMoreMovies();
      }
    }
  }

}