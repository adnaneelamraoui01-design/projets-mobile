class Movie {
  final int id;
  final String title;
  final String posterPath;//fin du chemin de l affich gz
  final String overreview;// resume de fill

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overreview,

});
  //factory constructor" : fabrique un Movie à partir d'un JSON.

  factory Movie.fromJson(Map<String,dynamic>json){
    return Movie(id: json['id'], title: json['title'], posterPath: json['poster_path'] ?? "", overreview: json['overreview']?? "");
    // ?? parce que certain fiulm ne possede d afuihce ou de requme
  }
}