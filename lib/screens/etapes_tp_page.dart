import 'package:flutter/material.dart';

import '../models/tp.dart';

class EtapesTpPage extends StatefulWidget {
  final Tp tp;

  const EtapesTpPage({super.key, required this.tp});

  @override
  State<EtapesTpPage> createState() => _EtapesTpPageState();
}

class _EtapesTpPageState extends State<EtapesTpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomEtape = TextEditingController();

  @override
  void dispose() {
    _nomEtape.dispose();
    super.dispose();
  }

  void _ajouterEtape() {
    if (!_formKey.currentState!.validate()) return;

    final nom = _nomEtape.text.trim();
    setState(() {
      widget.tp.etapes[nom] = false;
    });
    _nomEtape.clear();
  }

  @override
  Widget build(BuildContext context) {
    final tp = widget.tp;

    return Scaffold(
      appBar: AppBar(title: const Text('Étapes du TP')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(tp.nom, style: Theme.of(context).textTheme.headlineSmall),
          Text('${tp.nombreEtapesFaites}/${tp.etapes.length} réalisées'),
          const SizedBox(height: 16),
          if (tp.etapes.isEmpty) const Text('Aucune étape ajoutée.'),
          for (final etape in tp.etapes.entries)
            CheckboxListTile(
              title: Text(etape.key),
              value: etape.value,
              onChanged: (valeur) {
                setState(() {
                  tp.etapes[etape.key] = valeur ?? false;
                });
              },
            ),
          const SizedBox(height: 24),
          Form(
            key: _formKey,
            child: TextFormField(
              controller: _nomEtape,
              decoration: const InputDecoration(labelText: 'Nouvelle étape'),
              validator: (valeur) {
                final nom = (valeur ?? '').trim();
                if (nom.isEmpty) return 'Écris le nom de l’étape.';
                if (tp.etapes.containsKey(nom)) {
                  return 'Cette étape existe déjà.';
                }
                return null;
              },
              onFieldSubmitted: (_) => _ajouterEtape(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _ajouterEtape,
            child: const Text('Ajouter une étape'),
          ),
        ],
      ),
    );
  }
}
