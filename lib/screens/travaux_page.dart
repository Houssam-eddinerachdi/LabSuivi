import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'detail_tp_page.dart';

class TravauxPage extends StatelessWidget {
  final List<Tp> travaux;

  const TravauxPage({super.key, required this.travaux});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travaux')),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: travaux.length,
        itemBuilder: (context, index) {
          final tp = travaux[index];

          return Card(
            child: ListTile(
              title: Text(tp.nom),
              subtitle: Text(
                '${tp.cours} · Échéance ${tp.echeance} · ${tp.statut}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => DetailTpPage(tp: tp)));
              },
            ),
          );
        },
      ),
    );
  }
}
