import 'package:flutter/material.dart';

import 'models/tp.dart';
import 'screens/agenda_page.dart';
import 'screens/nouveau_tp_page.dart';
import 'screens/travaux_page.dart';

void main() {
  runApp(const LabSuiviApp());
}

class LabSuiviApp extends StatelessWidget {
  const LabSuiviApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabSuivi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const AccueilPage(),
    );
  }
}

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  final List<Tp> _travaux = [
    Tp(
      nom: 'TP OSPF',
      cours: 'Réseaux',
      dateEcheance: DateTime(2026, 12, 10),
      statut: 'En cours',
      etapes: {
        'Configurer les adresses IP': true,
        'Vérifier les interfaces': true,
        'Activer OSPF': false,
        'Tester la connectivité': false,
      },
    ),
    Tp(
      nom: 'Inventaire GLPI',
      cours: 'Systèmes',
      dateEcheance: DateTime(2026, 12, 12),
      etapes: {
        'Créer un équipement': false,
        'Remplir sa fiche': false,
        'Vérifier l’inventaire': false,
      },
    ),
  ];

  Future<void> _ajouterTp() async {
    final nouveauTp = await Navigator.of(context)
        .push<Tp>(MaterialPageRoute(builder: (_) => const NouveauTpPage()));

    if (!mounted || nouveauTp == null) return;

    setState(() {
      _travaux.add(nouveauTp);
    });
  }

  Future<void> _consulterTravaux() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => TravauxPage(travaux: _travaux)),
    );

    if (!mounted) return;
    setState(() {});
  }

  Future<void> _ouvrirAgenda() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => AgendaPage(travaux: _travaux)),
    );

    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final travauxRecents = _travaux.reversed.take(2).toList().reversed;

    return Scaffold(
      appBar: AppBar(title: const Text('LabSuivi')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Travaux récents',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              if (_travaux.isEmpty) const Text('Aucun TP pour le moment.'),
              for (final tp in travauxRecents)
                Card(
                  child: ListTile(
                    title: Text(tp.nom),
                    subtitle: Text(
                      '${tp.cours} · Échéance ${tp.echeance}'
                      ' · ${tp.nombreEtapesFaites}/${tp.etapes.length}',
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _consulterTravaux,
                child: const Text('Consulter les travaux'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _ajouterTp,
                child: const Text('Ajouter un TP'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _ouvrirAgenda,
                child: const Text('Agenda'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
