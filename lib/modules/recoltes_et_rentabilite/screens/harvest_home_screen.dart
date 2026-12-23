import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/harvest_record.dart';
import '../providers/harvest_provider.dart';
import 'harvest_form_screen.dart';

class HarvestHomeScreen extends StatefulWidget {
  const HarvestHomeScreen({super.key});

  @override
  State<HarvestHomeScreen> createState() => _HarvestHomeScreenState();
}

class _HarvestHomeScreenState extends State<HarvestHomeScreen> {
  final _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final h = await Navigator.push<HarvestRecord>(context,
        MaterialPageRoute(builder: (_) => const HarvestFormScreen()));
    if (h == null || !mounted) return;
    await context.read<HarvestProvider>().add(h);
  }

  @override
  Widget build(BuildContext context) {
    final harvests = context.watch<HarvestProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Récoltes et rentabilité')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('Récolte'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Card(
            child: ListTile(
              title: Text(
                  'Bénéfice net : ${harvests.profit.toStringAsFixed(3)} TND'),
              subtitle: Text('Ventes ${harvests.revenue.toStringAsFixed(3)} · '
                  'Dépenses ${harvests.expense.toStringAsFixed(3)}'),
            ),
          ),
          for (final h in harvests.items)
            Card(
              child: ListTile(
                leading: h.photo == null
                    ? const Icon(Icons.agriculture_rounded)
                    : Image.file(File(h.photo!), width: 48, fit: BoxFit.cover),
                title: Text('${h.crop} · ${h.kg} kg'),
                subtitle: Text('${h.plot} · ${h.date.day}/${h.date.month}/'
                    '${h.date.year}\nBénéfice ${h.profit.toStringAsFixed(3)} TND'
                    '${h.latitude == null ? '' : '\nGPS ${h.latitude!.toStringAsFixed(5)}, ${h.longitude!.toStringAsFixed(5)}'}'),
                trailing: h.audio == null
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.play_arrow),
                        onPressed: () =>
                            _player.play(DeviceFileSource(h.audio!)),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
