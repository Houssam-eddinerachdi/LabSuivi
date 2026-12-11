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
  DateTime? _dateEcheance;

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
        dateEcheance: _dateEcheance!,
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
            const SizedBox(height: 8),
            FormField<DateTime>(
              initialValue: tp?.dateEcheance,
              validator: (date) {
                if (date == null) return 'Choisis une échéance.';
                return null;
              },
              onSaved: (date) => _dateEcheance = date,
              builder: (champ) {
                final date = champ.value;
                final libelle = date == null
                    ? 'Choisir une date'
                    : MaterialLocalizations.of(context).formatCompactDate(date);

                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Échéance'),
                  subtitle: Text(champ.errorText ?? libelle),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final dateChoisie = await showDatePicker(
                      context: context,
                      initialDate: date ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100, 12, 31),
                    );

                    if (!champ.mounted || dateChoisie == null) return;
                    champ.didChange(dateChoisie);
                  },
                );
              },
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
