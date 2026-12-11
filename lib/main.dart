import 'package:flutter/material.dart';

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

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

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
              FilledButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const TravauxPage(),
                    ),
                  );
                },
                child: const Text('Consulter les travaux'),
              ),
              const SizedBox(height: 8),
              const OutlinedButton(
                onPressed: null,
                child: Text('Ajouter un TP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
