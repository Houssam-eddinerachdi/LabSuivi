import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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

  void _voirImage(XFile fichier) {
    final contenu = fichier.readAsBytes();

    showDialog<void>(
      context: context,
      builder: (contexteDialogue) => AlertDialog(
        title: Text(fichier.name),
        content: SizedBox(
          width: 600,
          height: 360,
          child: FutureBuilder<Uint8List>(
            future: contenu,
            builder: (context, resultat) {
              if (resultat.hasError) {
                return const Center(child: Text('Impossible de lire l’image.'));
              }

              final octets = resultat.data;
              if (octets == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return InteractiveViewer(
                child: Image.memory(
                  octets,
                  fit: BoxFit.contain,
                  errorBuilder: (context, erreur, trace) =>
                      const Center(child: Text('Image illisible.')),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contexteDialogue),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Future<void> _ouvrirPdf(XFile fichier) async {
    try {
      final uri = kIsWeb ? Uri.parse(fichier.path) : Uri.file(fichier.path);
      final ouvert = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );

      if (ouvert) return;
    } catch (_) {
      // Le fichier peut ne plus être accessible.
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Impossible d’ouvrir le PDF.')),
    );
  }

  Widget _lignePreuve(XFile fichier) {
    final nom = fichier.name.toLowerCase();
    final estImage = const [
      '.png',
      '.jpg',
      '.jpeg',
      '.webp',
      '.gif',
      '.bmp',
    ].any((extension) => nom.endsWith(extension));
    final estPdf = nom.endsWith('.pdf');

    String description = 'Fichier joint';
    VoidCallback? ouvrir;

    if (estImage) {
      description = 'Afficher l’image';
      ouvrir = () => _voirImage(fichier);
    } else if (estPdf) {
      description = 'Ouvrir le PDF';
      ouvrir = () => _ouvrirPdf(fichier);
    }

    return ListTile(
      leading: const Icon(Icons.attach_file),
      title: Text(fichier.name),
      subtitle: Text(description),
      trailing: ouvrir == null ? null : const Icon(Icons.visibility_outlined),
      onTap: ouvrir,
    );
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
          for (final fichier in tp.preuves) _lignePreuve(fichier),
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
