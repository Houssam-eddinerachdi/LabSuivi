import 'package:file_selector/file_selector.dart';

class Tp {
  final String nom;
  final String cours;
  final DateTime dateEcheance;
  final String statut;
  final Map<String, bool> etapes;
  final List<XFile> preuves;

  Tp({
    required this.nom,
    required this.cours,
    required this.dateEcheance,
    this.statut = 'À faire',
    Map<String, bool> etapes = const {},
    List<XFile> preuves = const [],
  }) : etapes = Map.of(etapes),
       preuves = List.of(preuves);

  String get echeance {
    final jour = dateEcheance.day.toString().padLeft(2, '0');
    final mois = dateEcheance.month.toString().padLeft(2, '0');
    return '$jour/$mois/${dateEcheance.year}';
  }

  int get nombreEtapesFaites => etapes.values.where((faite) => faite).length;
}
