import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'detail_tp_page.dart';

class TravauxPage extends StatefulWidget {
  final List<Tp> travaux;

  const TravauxPage({super.key, required this.travaux});

  @override
  State<TravauxPage> createState() => _TravauxPageState();
}

class _TravauxPageState extends State<TravauxPage> {
  Future<void> _supprimerTp(Tp tp) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer le TP ?'),
        content: Text('Supprimer « ${tp.nom} » de la liste ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (!mounted || confirmation != true) return;

    setState(() {
      widget.travaux.remove(tp);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travaux')),
      body: widget.travaux.isEmpty
          ? const Center(child: Text('Aucun TP dans la liste.'))
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: widget.travaux.length,
              itemBuilder: (context, index) {
                final tp = widget.travaux[index];

                return Card(
                  child: ListTile(
                    title: Text(tp.nom),
                    subtitle: Text(
                      '${tp.cours} · Échéance ${tp.echeance} · ${tp.statut}',
                    ),
                    trailing: IconButton(
                      tooltip: 'Supprimer ${tp.nom}',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _supprimerTp(tp),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => DetailTpPage(tp: tp)),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
