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
  List<Movie> movies=[];
  bool isLoading=true;
  String? errorMessage; // Stocke un message d'erreur si l'appel API échoue

@override
  void initState(){
  super.initState();
  fetchMovies();// Lance la récupération des films populaires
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
@override
  Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(
      title: const Text("films populaire"),
      backgroundColor: Colors.blue,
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
    padding: const EdgeInsets.all(10),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
    ),
    itemCount: movies.length,//nombre total delement a fficher
    itemBuilder: (context,index){
      return MovieCard(movie: movies[index]);
    },
  );
}

} 