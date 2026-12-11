class Tp {
  final String nom;
  final String cours;
  final String echeance;
  final String statut;
  final Map<String, bool> etapes;

  Tp({
    required this.nom,
    required this.cours,
    required this.echeance,
    this.statut = 'À faire',
    Map<String, bool> etapes = const {},
  }) : etapes = Map.of(etapes);

  int get nombreEtapesFaites => etapes.values.where((faite) => faite).length;
}
