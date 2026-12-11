class Tp {
  final String nom;
  final String cours;
  final String echeance;
  final String statut;

  const Tp({
    required this.nom,
    required this.cours,
    required this.echeance,
    this.statut = 'À faire',
  });
}
