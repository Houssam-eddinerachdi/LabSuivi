import 'package:flutter/material.dart';

import '../models/tp.dart';

class NouveauTpPage extends StatefulWidget {
  final Tp? tp;

  const NouveauTpPage({super.key, this.tp});

  @override
  State<NouveauTpPage> createState() => _NouveauTpPageState();
}

class _NouveauTpPageState extends State<NouveauTpPage> {
  final _formKey = GlobalKey<FormState>();
  String _nom = '';
  String _cours = '';
  String _echeance = '';

  String? _champObligatoire(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Ce champ est obligatoire.';
    }
    return null;
  }

  void _enregistrer() {
    final formulaire = _formKey.currentState!;
    if (!formulaire.validate()) return;

    formulaire.save();

    Navigator.pop(
      context,
      Tp(
        nom: _nom,
        cours: _cours,
        echeance: _echeance,
        statut: widget.tp?.statut ?? 'À faire',
        etapes: widget.tp?.etapes ?? const {},
        preuves: widget.tp?.preuves ?? const [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tp = widget.tp;

    return Scaffold(
      appBar: AppBar(title: Text(tp == null ? 'Nouveau TP' : 'Modifier le TP')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              initialValue: tp?.nom,
              decoration: const InputDecoration(labelText: 'Nom du TP'),
              validator: _champObligatoire,
              onSaved: (valeur) => _nom = valeur!.trim(),
            ),
            TextFormField(
              initialValue: tp?.cours,
              decoration: const InputDecoration(labelText: 'Cours'),
              validator: _champObligatoire,
              onSaved: (valeur) => _cours = valeur!.trim(),
            ),
            TextFormField(
              initialValue: tp?.echeance,
              decoration: const InputDecoration(
                labelText: 'Échéance',
                hintText: 'Ex. 15 déc.',
              ),
              validator: _champObligatoire,
              onSaved: (valeur) => _echeance = valeur!.trim(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _enregistrer,
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
