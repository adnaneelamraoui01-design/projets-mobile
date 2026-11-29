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
@override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: const Text("Movies Adnannne")),
      body: selectedMovie==null
        ?const Center(child: CircularProgressIndicator())
        : Padding(
          padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<Movie>(
              isExpanded: true,//menu deroulant
              value:selectedMovie,
              items: movies.map((movie){
                return DropdownMenuItem<Movie>(
                  value: movie,
                  child:Text(movie.title),
                );
              }).toList(),
              onChanged: (Movie? newMovie){
                if(newMovie !=null){
                 //pir la maj lorsque je selectionne autre film
                  setState(() =>
                    selectedMovie=newMovie
                  );
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                clipBehavior:Clip.antiAlias, // Coupe l'image proprement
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