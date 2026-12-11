import 'package:flutter/material.dart';

import '../models/tp.dart';

class DetailTpPage extends StatelessWidget {
  final Tp tp;

  const DetailTpPage({super.key, required this.tp});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail du TP')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(tp.nom, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          ListTile(title: const Text('Cours'), subtitle: Text(tp.cours)),
          ListTile(title: const Text('Échéance'), subtitle: Text(tp.echeance)),
          ListTile(title: const Text('Statut'), subtitle: Text(tp.statut)),
        ],
      ),
    );
  }
}
