import 'package:flutter/material.dart';

import 'models/tp.dart';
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
    const Tp(
      nom: 'TP OSPF',
      cours: 'Réseaux',
      echeance: '10 déc.',
      statut: 'En cours',
    ),
    const Tp(nom: 'Inventaire GLPI', cours: 'Systèmes', echeance: '12 déc.'),
  ];

  Future<void> _ajouterTp() async {
    final nouveauTp = await Navigator.of(context)
        .push<Tp>(MaterialPageRoute(builder: (_) => const NouveauTpPage()));

    if (!mounted || nouveauTp == null) return;

    setState(() {
      _travaux.add(nouveauTp);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LabSuivi')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Cette semaine',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              const Card(
                child: ListTile(
                  title: Text('TP OSPF'),
                  subtitle: Text('Réseaux · Échéance 10 déc. · 2/4'),
                ),
              ),
              const Card(
                child: ListTile(
                  title: Text('Inventaire GLPI'),
                  subtitle: Text('Systèmes · Échéance 12 déc. · 0/3'),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TravauxPage(travaux: _travaux),
                    ),
                  );
                },
                child: const Text('Consulter les travaux'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _ajouterTp,
                child: const Text('Ajouter un TP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
