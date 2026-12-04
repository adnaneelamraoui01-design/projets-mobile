import 'dart:convert'; //pour json code
import 'package:http/http.dart' as http; // pour faire la requête HTTP
import '../models/movie.dart';
import 'constants.dart';

class ApiService {
  //future : le résultat n'arrive pas tout de suite (il faut attendre la réponse du serveur). "async" permet d'utiliser "await".
  // AJOUT : {int page = 1} = paramètre nommé optionnel, valeur par défaut 1
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final response = await http.get(
      Uri.parse(
        "${Constants.baseUrl}/movie/popular"
            "?api_key=${Constants.apiKey}&language=fr-FR&page=$page", // AJOUT : &page=$page
      ),
    );
    //code 200 commande bien recu
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      return data.map((json) => Movie.fromJson(json)).toList();
    } else {
      //ila makantx connexion wla xi probleme
      throw Exception("Erreur de chargement de film");
    }
  }
}