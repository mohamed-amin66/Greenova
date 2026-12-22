import '../../../core/database/app_database.dart' show AppDatabase;
import '../repositories/health_overview.dart';
import 'plant_health.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../models/plant_models.dart';
import '../repositories/observation_history_repository.dart';
import 'plant_create_screen.dart';
import 'plant_edit_screen.dart';
import 'plant_observation_screen.dart';

String plantDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
String plantLabel(Plant plant, HealthOverview info) =>
    '${info.crops[plant.cropId] ?? plant.cropId} · #${plant.id.split("-").first}';

class PlantListScreen extends StatefulWidget {
  const PlantListScreen({super.key, this.crop, this.plot, this.status});
  final String? crop, plot, status;
  @override
  State<PlantListScreen> createState() => _PlantListScreenState();
}

class _PlantListScreenState extends State<PlantListScreen> {
  HealthOverview info = const HealthOverview();
  late String? crop = widget.crop, plot = widget.plot, status = widget.status;
  final search = TextEditingController();
  bool ascending = false, failed = false;
  @override
  void initState() {
    super.initState();
    Future.microtask(refresh);
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  Future<void> refresh() async {
    if (!mounted) return;
    final db = context.read<AppDatabase?>();
    final provider = context.read<PlantProvider>();
    await provider.loadAllPlants();
    if (db == null || !mounted) return;
    try {
      final next = await HealthOverview.read(db, summary: false);
      if (mounted) {
        setState(() {
          info = next;
          failed = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  Widget filter(String label, String? value, Map<String, String> items,
          ValueChanged<String?> update) =>
      PopupMenuButton<String>(
          tooltip: label,
          onSelected: (v) => setState(() => update(v.isEmpty ? null : v)),
          itemBuilder: (_) => [
                PopupMenuItem(value: '', child: Text('Tout · $label')),
                for (final e in items.entries)
                  PopupMenuItem(value: e.key, child: Text(e.value))
              ],
          child: Chip(
              label:
                  Text(items[value] ?? label, overflow: TextOverflow.ellipsis),
              avatar: const Icon(Icons.expand_more)));
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlantProvider>();
    final query = search.text.trim().toLowerCase();
    final plants = provider.plants
        .where((p) =>
            (crop == null || p.cropId == crop) &&
            (plot == null || p.plotId == plot) &&
            (status == null || p.healthStatus == status) &&
            '${plantLabel(p, info)} ${p.id}'.toLowerCase().contains(query))
        .toList()
      ..sort((a, b) =>
          a.plantedDate.compareTo(b.plantedDate) * (ascending ? 1 : -1));
    void add() => Navigator.push(
        context, MaterialPageRoute(builder: (_) => const PlantCreateScreen()));
    return Scaffold(
        appBar: AppBar(title: const Text('Mes plantes'), actions: [
          IconButton(
              tooltip: 'Actualiser',
              onPressed: refresh,
              icon: const Icon(Icons.refresh))
        ]),
        floatingActionButton: FloatingActionButton(
            onPressed: add,
            tooltip: 'Ajouter une plante',
            child: const Icon(Icons.add)),
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: refresh,
                child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    itemCount: plants.length + 1,
                    itemBuilder: (context, i) {
                      if (i == 0) {
                        return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (failed || provider.error != null)
                                TextButton(
                                    onPressed: refresh,
                                    child: const Text(
                                        'Erreur de chargement · Réessayer')),
                              TextField(
                                  controller: search,
                                  onChanged: (_) => setState(() {}),
                                  decoration: const InputDecoration(
                                      prefixIcon: Icon(Icons.search),
                                      hintText: 'Culture ou identifiant')),
                              Wrap(
                                  spacing: 6,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    filter('Culture', crop, info.crops,
                                        (v) => crop = v),
                                    filter('Parcelle', plot, info.plots,
                                        (v) => plot = v),
                                    filter(
                                        'État sanitaire',
                                        status,
                                        {
                                          ...healthLabels,
                                          for (final p in provider.plants)
                                            p.healthStatus:
                                                healthLabels[p.healthStatus] ??
                                                    p.healthStatus
                                        },
                                        (v) => status = v),
                                    ActionChip(
                                        avatar: Icon(ascending
                                            ? Icons.arrow_upward
                                            : Icons.arrow_downward),
                                        label: const Text('Plantation'),
                                        onPressed: () => setState(
                                            () => ascending = !ascending)),
                                    if (crop != null ||
                                        plot != null ||
                                        status != null ||
                                        query.isNotEmpty)
                                      TextButton(
                                          onPressed: () => setState(() {
                                                search.clear();
                                                crop = plot = status = null;
                                              }),
                                          child: const Text(
                                              'Effacer les filtres')),
                                  ]),
                              const SizedBox(height: 12),
                              if (plants.isEmpty)
                                Center(
                                    child: Column(children: [
                                  const Icon(Icons.eco,
                                      size: 58, color: Colors.green),
                                  Text(provider.plants.isEmpty
                                      ? 'Aucune plante enregistrée'
                                      : 'Aucune plante pour ces critères'),
                                  ElevatedButton.icon(
                                      onPressed: add,
                                      icon: const Icon(Icons.add),
                                      label: const Text('Ajouter une plante'))
                                ]))
                            ]);
                      }
                      final plant = plants[i - 1];
                      return PlantCard(
                          plant: plant,
                          info: info,
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      PlantDetailScreen(plantId: plant.id))));
                    })));
  }
}

class PlantDetailScreen extends StatefulWidget {
  const PlantDetailScreen(
      {super.key, required this.plantId, this.observationId});
  final String plantId;
  final String? observationId;
  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  final historyKey = GlobalKey(), target = GlobalKey();
  List<ObservationHistoryEntry> history = [];
  HealthOverview info = const HealthOverview();
  bool failed = false, loading = true;
  @override
  void initState() {
    super.initState();
    Future.microtask(load);
  }

  Future<void> load() async {
    if (!mounted) return;
    final db = context.read<AppDatabase?>();
    final repo = context.read<ObservationHistoryRepository?>() ??
        (db == null ? null : ObservationHistoryRepository(db));
    await context.read<PlantProvider>().loadPlantById(widget.plantId);
    if (!mounted) return;
    try {
      if (db != null) info = await HealthOverview.read(db, summary: false);
      history = await repo?.getByPlantId(widget.plantId) ?? [];
      failed = false;
    } catch (_) {
      failed = true;
    }
    if (!mounted) return;
    final jump = loading && widget.observationId != null;
    setState(() => loading = false);
    if (jump) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (target.currentContext != null) {
          Scrollable.ensureVisible(target.currentContext!);
        }
      });
    }
  }

  Future<void> visit(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    await load();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlantProvider>();
    final plant = provider.selectedPlant;
    return Scaffold(
        appBar: AppBar(title: const Text('Détail de la plante')),
        body: loading || provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : plant == null || plant.id != widget.plantId
                ? Center(child: Text(provider.error ?? 'Plante non trouvée'))
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(plantLabel(plant, info),
                              style: Theme.of(context).textTheme.headlineSmall),
                          Card(
                              child: Column(children: [
                            ListTile(
                                leading: const Icon(Icons.map),
                                title: Text(
                                    info.plots[plant.plotId] ?? plant.plotId),
                                subtitle: Text(
                                    'Plantée le ${plantDate(plant.plantedDate)}')),
                            ListTile(
                                leading: const Icon(Icons.health_and_safety),
                                title: Text(healthLabels[plant.healthStatus] ??
                                    plant.healthStatus),
                                subtitle: Text(plant.notes.isEmpty
                                    ? 'Aucune note'
                                    : plant.notes)),
                          ])),
                          Wrap(spacing: 8, runSpacing: 4, children: [
                            ElevatedButton.icon(
                                onPressed: () => visit(
                                    PlantObservationScreen(plantId: plant.id)),
                                icon: const Icon(Icons.note_add),
                                label: const Text('Ajouter une observation')),
                            OutlinedButton.icon(
                                onPressed: () => visit(PlantObservationScreen(
                                    plantId: plant.id, photoFirst: true)),
                                icon: const Icon(Icons.add_a_photo),
                                label: const Text('Ajouter une photo')),
                            TextButton.icon(
                                onPressed: () =>
                                    visit(PlantEditScreen(plant: plant)),
                                icon: const Icon(Icons.edit),
                                label: const Text('Modifier')),
                            TextButton.icon(
                                onPressed: () =>
                                    _confirmDelete(context, plant, history),
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                label: const Text('Supprimer')),
                            TextButton.icon(
                                onPressed: () => Scrollable.ensureVisible(
                                    historyKey.currentContext!,
                                    duration:
                                        const Duration(milliseconds: 300)),
                                icon: const Icon(Icons.history),
                                label: const Text('Historique')),
                          ]),
                          const SizedBox(height: 20),
                          Text('Observations',
                              key: historyKey,
                              style: Theme.of(context).textTheme.titleLarge),
                          if (failed)
                            TextButton(
                                onPressed: load,
                                child: const Text(
                                    'Historique indisponible · Réessayer'))
                          else if (history.isEmpty)
                            const Text('Aucune observation')
                          else
                            for (final obs in history)
                              Container(
                                  key: obs.id == widget.observationId
                                      ? target
                                      : null,
                                  decoration: const BoxDecoration(
                                      border: Border(
                                          left: BorderSide(
                                              color: Color(0xff319466),
                                              width: 3))),
                                  padding: const EdgeInsets.only(
                                      left: 10, bottom: 10),
                                  child: Card(
                                      child: Padding(
                                          padding: const EdgeInsets.all(14),
                                          child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                Text(
                                                    '●  ${plantDate(obs.observedAt)}',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium),
                                                if (obs.diseases.isNotEmpty)
                                                  Text('Maladies · ${obs.diseases.join(', ')}'),
                                                if (obs.symptoms?.isNotEmpty ??
                                                    false)
                                                  Text(
                                                      'Symptômes · ${obs.symptoms}'),
                                                if (obs.treatment?.isNotEmpty ??
                                                    false)
                                                  Text(
                                                      'Traitement · ${obs.treatment}'),
                                                if (obs.notes?.isNotEmpty ??
                                                    false)
                                                  Text('Notes · ${obs.notes}'),
                                                for (final photo in obs.photos)
                                                  PhotoPreview(
                                                      path: photo.localPath),
                                              ])))),
                        ])));
  }
}

Future<void> _confirmDelete(BuildContext context, Plant plant,
    List<ObservationHistoryEntry> history) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Supprimer la plante ?'),
      content: const Text(
          'Cette action supprimera la plante et ses observations associées.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: const Text('Supprimer'),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  final provider = context.read<PlantProvider>();
  final db = context.read<AppDatabase?>();
  final success = await provider.deletePlant(plant.id);
  if (!context.mounted) return;
  if (success) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(const SnackBar(content: Text('Plante supprimée')));
    Navigator.of(context).pop();
    if (db != null) {
      for (final obs in history) {
        for (final photo in obs.photos) {
          try {
            await discardPhoto(db, photo.localPath);
          } catch (_) {
            if (messenger.mounted) {
              messenger.showSnackBar(
                  const SnackBar(content: Text('Nettoyage photo incomplet')));
            }
          }
        }
      }
    }
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(provider.error ?? 'Suppression impossible')),
    );
  }
}

// 3. WIDGET CARD RÉUTILISABLE
class PlantCard extends StatelessWidget {
  final Plant plant;
  final HealthOverview info;
  final VoidCallback onTap;

  const PlantCard({
    super.key,
    required this.plant,
    this.info = const HealthOverview(),
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.eco, color: Color(0xFF1f6b3a)),
        title: Text(plantLabel(plant, info)),
        subtitle: Text(
            '${info.plots[plant.plotId] ?? plant.plotId} · ${plantDate(plant.plantedDate)}\n${healthLabels[plant.healthStatus] ?? plant.healthStatus}'),
        trailing: Icon(
            plant.healthStatus == 'sick' ? Icons.warning : Icons.chevron_right,
            color: plant.healthStatus == 'sick' ? Colors.orange : null),
        onTap: onTap,
      ),
    );
  }
}
