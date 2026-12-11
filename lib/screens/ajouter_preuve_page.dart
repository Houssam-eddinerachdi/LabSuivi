import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

class AjouterPreuvePage extends StatefulWidget {
  const AjouterPreuvePage({super.key});

  @override
  State<AjouterPreuvePage> createState() => _AjouterPreuvePageState();
}

class _AjouterPreuvePageState extends State<AjouterPreuvePage> {
  XFile? _fichier;

  Future<void> _choisirFichier() async {
    try {
      final fichier = await openFile();
      if (!mounted || fichier == null) return;

      setState(() {
        _fichier = fichier;
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible de choisir le fichier.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final fichier = _fichier;

    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une preuve')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          OutlinedButton(
            onPressed: _choisirFichier,
            child: const Text('Choisir un fichier'),
          ),
          const SizedBox(height: 12),
          Text(fichier?.name ?? 'Aucun fichier sélectionné.'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: fichier == null
                ? null
                : () => Navigator.pop(context, fichier),
            child: const Text('Joindre au TP'),
          ),
        ],
      ),
    );
  }
}
