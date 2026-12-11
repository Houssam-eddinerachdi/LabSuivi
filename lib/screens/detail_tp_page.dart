import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'etapes_tp_page.dart';
import 'preuves_tp_page.dart';

class DetailTpPage extends StatefulWidget {
  final Tp tp;

  const DetailTpPage({super.key, required this.tp});

  @override
  State<DetailTpPage> createState() => _DetailTpPageState();
}

class _DetailTpPageState extends State<DetailTpPage> {
  Future<void> _voirEtapes() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => EtapesTpPage(tp: widget.tp)),
    );

    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tp = widget.tp;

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
          ListTile(
            title: const Text('Progression'),
            subtitle: Text(
              '${tp.nombreEtapesFaites}/${tp.etapes.length} étapes réalisées',
            ),
          ),
          FilledButton(
            onPressed: _voirEtapes,
            child: const Text('Voir les étapes'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => PreuvesTpPage(tp: tp)),
              );
            },
            child: const Text('Voir les preuves'),
          ),
        ],
      ),
    );
  }
}
