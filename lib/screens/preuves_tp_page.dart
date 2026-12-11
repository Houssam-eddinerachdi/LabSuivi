import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'ajouter_preuve_page.dart';

class PreuvesTpPage extends StatefulWidget {
  final Tp tp;

  const PreuvesTpPage({super.key, required this.tp});

  @override
  State<PreuvesTpPage> createState() => _PreuvesTpPageState();
}

class _PreuvesTpPageState extends State<PreuvesTpPage> {
  Future<void> _ajouterPreuve() async {
    final fichier = await Navigator.of(
      context,
    ).push<XFile>(MaterialPageRoute(builder: (_) => const AjouterPreuvePage()));

    if (!mounted || fichier == null) return;

    setState(() {
      widget.tp.preuves.add(fichier);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tp = widget.tp;

    return Scaffold(
      appBar: AppBar(title: const Text('Preuves du TP')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(tp.nom, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          if (tp.preuves.isEmpty) const Text('Aucune preuve jointe.'),
          for (final fichier in tp.preuves)
            ListTile(
              leading: const Icon(Icons.attach_file),
              title: Text(fichier.name),
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _ajouterPreuve,
            child: const Text('Ajouter une preuve'),
          ),
        ],
      ),
    );
  }
}
