import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/database/app_database.dart' show AppDatabase;
import '../../../shared/models/shared_models.dart' as models;
import '../providers/plant_provider.dart';
import '../repositories/plant_catalog_repository.dart';
import 'catalog_form.dart';
import 'plant_screens.dart';

class CatalogView extends StatefulWidget {
  const CatalogView({super.key, required this.crop});
  final bool crop;
  @override
  State<CatalogView> createState() => _CatalogViewState();
}

typedef _Catalog = ({
  List<models.Crop> crops,
  List<models.PlotReference> plots
});

class _CatalogViewState extends State<CatalogView> {
  late final repository = PlantCatalogRepository(context.read<AppDatabase>());
  late Future<_Catalog> data = load();
  bool deleting = false;
  Future<_Catalog> load() async {
    final crops = await repository.getCrops()
      ..sort((a, b) => a.name.compareTo(b.name));
    final plots = widget.crop
        ? <models.PlotReference>[]
        : (await repository.getPlots()
          ..sort((a, b) => a.name.compareTo(b.name)));
    return (crops: crops, plots: plots);
  }

  void reload([String? message]) {
    setState(() {
      data = load();
    });
    if (message != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> edit(_Catalog items,
      {models.Crop? crop, models.PlotReference? plot}) async {
    final saved = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (_) => CatalogForm(
                repository: repository,
                isCrop: widget.crop,
                crops: items.crops,
                crop: crop,
                plot: plot)));
    if (mounted && saved == true) {
      reload(widget.crop ? 'Culture enregistrée' : 'Parcelle enregistrée');
    }
  }

  Future<void> remove(String id, String name) async {
    final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
                title: Text(widget.crop
                    ? 'Supprimer la culture ?'
                    : 'Supprimer la parcelle ?'),
                content: Text(
                    'La fiche « $name » sera supprimée définitivement si aucune association ne la protège.'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Annuler')),
                  TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text('Supprimer',
                          style: TextStyle(color: Colors.red))),
                ]));
    if (!mounted || ok != true) return;
    setState(() => deleting = true);
    try {
      if (widget.crop) {
        await repository.deleteCrop(id);
      } else {
        await repository.deletePlot(id);
      }
      if (mounted) {
        reload(widget.crop ? 'Culture supprimée' : 'Parcelle supprimée');
      }
    } catch (e) {
      if (mounted) {
        showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
                    title: const Text('Suppression bloquée'),
                    content: Text(e is CatalogError
                        ? e.message
                        : 'La suppression a échoué. Rechargez la liste.'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Fermer'))
                    ]));
      }
    } finally {
      if (mounted) setState(() => deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final crop = widget.crop;
    final counts = <String, int>{};
    for (final p in context.watch<PlantProvider>().plants) {
      final id = crop ? p.cropId : p.plotId;
      counts[id] = (counts[id] ?? 0) + 1;
    }
    return Scaffold(
        backgroundColor: const Color(0xfff3f7f3),
        appBar: AppBar(
            title:
                Text(crop ? 'Gestion des cultures' : 'Gestion des parcelles'),
            actions: [
              IconButton(
                  onPressed: deleting ? null : reload,
                  tooltip: 'Actualiser',
                  icon: const Icon(Icons.refresh))
            ]),
        body: FutureBuilder<_Catalog>(
            future: data,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                    child: TextButton(
                        onPressed: reload,
                        child:
                            const Text('Chargement impossible · Réessayer')));
              }
              final items = snapshot.requireData;
              final names = {for (final c in items.crops) c.id: c.name};
              final length = crop ? items.crops.length : items.plots.length;
              return SafeArea(
                  child: Column(children: [
                Padding(
                    padding: const EdgeInsets.all(12),
                    child: ElevatedButton.icon(
                        onPressed: deleting ? null : () => edit(items),
                        icon: const Icon(Icons.add),
                        label: Text(crop
                            ? 'Ajouter une culture'
                            : 'Ajouter une parcelle'))),
                if (deleting) const LinearProgressIndicator(),
                Expanded(
                    child: length == 0
                        ? Center(
                            child: Text(crop
                                ? 'Aucune culture enregistrée'
                                : 'Aucune parcelle enregistrée'))
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            itemCount: length,
                            itemBuilder: (context, i) {
                              final c = crop ? items.crops[i] : null;
                              final p = crop ? null : items.plots[i];
                              final id = c?.id ?? p!.id,
                                  name = c?.name ?? p!.name;
                              void consult() => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => PlantListScreen(
                                          crop: c?.id, plot: p?.id)));
                              return Card(
                                  child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                leading: Icon(
                                                    crop
                                                        ? Icons.grass
                                                        : Icons.map,
                                                    color: const Color(
                                                        0xff19704b)),
                                                title: Text(name),
                                                subtitle: Text(
                                                    '${counts[id] ?? 0} plante(s)'),
                                                onTap: consult,
                                                trailing: const Icon(
                                                    Icons.chevron_right)),
                                            if (c != null) ...[
                                              Text(c.scientificName,
                                                  style: const TextStyle(
                                                      fontStyle:
                                                          FontStyle.italic)),
                                              Text(
                                                  '${c.category} · ${c.season}'),
                                              Text(
                                                  'Maturité en ${c.plantingDaysToMaturity} jours'),
                                              Text(c.description),
                                            ],
                                            if (p != null) ...[
                                              Text('${p.areaInHectares} ha'),
                                              Text(
                                                  'Latitude ${p.latitude} · Longitude ${p.longitude}'),
                                              Text(p.cropId == null
                                                  ? 'Aucune culture associée'
                                                  : 'Culture · ${names[p.cropId] ?? p.cropId}'),
                                            ],
                                            Text(
                                                'Création · ${plantDate(c?.createdAt ?? p!.createdAt)}'),
                                            Wrap(children: [
                                              TextButton.icon(
                                                  onPressed: consult,
                                                  icon: const Icon(Icons.eco),
                                                  label: const Text(
                                                      'Voir les plantes')),
                                              TextButton.icon(
                                                  onPressed: deleting
                                                      ? null
                                                      : () => edit(items,
                                                          crop: c, plot: p),
                                                  icon: const Icon(Icons.edit),
                                                  label:
                                                      const Text('Modifier')),
                                              TextButton.icon(
                                                  onPressed: deleting
                                                      ? null
                                                      : () => remove(id, name),
                                                  icon: const Icon(
                                                      Icons.delete_outline,
                                                      color: Colors.red),
                                                  label:
                                                      const Text('Supprimer')),
                                            ])
                                          ])));
                            }))
              ]));
            }));
  }
}
