import 'package:flutter/material.dart';

import '../models/tp.dart';
import 'detail_tp_page.dart';

class AgendaPage extends StatefulWidget {
  final List<Tp> travaux;

  const AgendaPage({super.key, required this.travaux});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  late final DateTime _dateInitiale;
  late DateTime _jourChoisi;

  @override
  void initState() {
    super.initState();
    _dateInitiale = widget.travaux.isEmpty
        ? DateTime.now()
        : widget.travaux.first.dateEcheance;
    _jourChoisi = _dateInitiale;
  }

  @override
  Widget build(BuildContext context) {
    final travauxDuJour = widget.travaux.where(
      (tp) => DateUtils.isSameDay(tp.dateEcheance, _jourChoisi),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              CalendarDatePicker(
                initialDate: _dateInitiale,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100, 12, 31),
                onDateChanged: (date) {
                  setState(() {
                    _jourChoisi = date;
                  });
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Échéances du jour',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (travauxDuJour.isEmpty)
                const Text('Aucune échéance pour cette date.'),
              for (final tp in travauxDuJour)
                Card(
                  child: ListTile(
                    title: Text(tp.nom),
                    subtitle: Text(tp.cours),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context).push<void>(
                        MaterialPageRoute(builder: (_) => DetailTpPage(tp: tp)),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
