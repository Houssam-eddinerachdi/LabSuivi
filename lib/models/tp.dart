import 'package:file_selector/file_selector.dart';

class Tp {
  final String nom;
  final String cours;
  final String echeance;
  final String statut;
  final Map<String, bool> etapes;
  final List<XFile> preuves;

  Tp({
    required this.nom,
    required this.cours,
    required this.echeance,
    this.statut = 'À faire',
    Map<String, bool> etapes = const {},
    List<XFile> preuves = const [],
  }) : etapes = Map.of(etapes),
       preuves = List.of(preuves);

  int get nombreEtapesFaites => etapes.values.where((faite) => faite).length;
}
