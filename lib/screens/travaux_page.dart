import 'package:flutter/material.dart';

class TravauxPage extends StatelessWidget {
  const TravauxPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travaux')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          Card(
            child: ListTile(
              title: Text('TP OSPF'),
              subtitle: Text('Réseaux · Échéance 10 déc. · En cours'),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Inventaire GLPI'),
              subtitle: Text('Systèmes · Échéance 12 déc. · À faire'),
            ),
          ),
        ],
      ),
    );
  }
}
