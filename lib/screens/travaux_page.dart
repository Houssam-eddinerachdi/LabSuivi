import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'detail_tp_page.dart';
import 'nouveau_tp_page.dart';

class TravauxPage extends StatefulWidget {
  final List<Tp> travaux;

  const TravauxPage({super.key, required this.travaux});

  @override
  State<TravauxPage> createState() => _TravauxPageState();
}

class _TravauxPageState extends State<TravauxPage> {
  Future<void> _modifierTp(int index, Tp tp) async {
    final tpModifie = await Navigator.of(context)
        .push<Tp>(MaterialPageRoute(builder: (_) => NouveauTpPage(tp: tp)));

    if (!mounted || tpModifie == null) return;

    setState(() {
      widget.travaux[index] = tpModifie;
    });
  }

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

  Future<void> _ouvrirDetail(Tp tp) async {
    await Navigator.of(context)
        .push<void>(MaterialPageRoute(builder: (_) => DetailTpPage(tp: tp)));

    if (!mounted) return;
    setState(() {});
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
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Modifier ${tp.nom}',
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _modifierTp(index, tp),
                        ),
                        IconButton(
                          tooltip: 'Supprimer ${tp.nom}',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _supprimerTp(tp),
                        ),
                      ],
                    ),
                    onTap: () => _ouvrirDetail(tp),
                  ),
                );
              },
            ),
    );
  }
}
