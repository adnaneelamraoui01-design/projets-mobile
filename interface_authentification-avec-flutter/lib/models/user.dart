class User{
  final String id;
  final String name;
  final String email;
  final String passworrd;
  final DateTime creatdAT;

//constructreur
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.passworrd,
    required this.creatdAT

});

  String getInitials(){
    final parts=name
        .trim()
        .split(RegExp(r'\s+'))       // coupe le nom aux espaces (un ou plusieurs)
        .where((p) => p.isNotEmpty)  // ignore les morceaux vides
        .toList();                   // transforme le résultat en liste
    if(parts.isEmpty) return '?'; // Si la liste est vide (aucun nom)
    if(parts.length==1) return parts.first[0].toUpperCase(); // un seul nom A
    return   parts.map((p) => p[0].toUpperCase()).join(); // si plsuieur Adnane el amraoui ben... ben....
  }

}