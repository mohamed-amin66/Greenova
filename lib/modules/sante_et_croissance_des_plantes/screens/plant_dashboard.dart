import 'catalog_view.dart';
import '../../../core/theme/app_theme.dart';
import 'plant_diagnosis_screen.dart';
import '../../../core/database/app_database.dart' as db;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/plant_models.dart';
import '../providers/plant_provider.dart';
import '../repositories/health_overview.dart';
import '../services/health_demo_data_service.dart';
import '../../../core/database/app_database.dart' show AppDatabase;
import 'plant_screens.dart';
import 'plant_create_screen.dart';

part 'plant_dashboard_widgets.dart';

class PlantDashboard extends StatefulWidget {
  const PlantDashboard({super.key});
  @override
  State<PlantDashboard> createState() => _PlantDashboardState();
}

class _PlantDashboardState extends State<PlantDashboard> {
  late Future<HealthOverview> data;
  @override
  void initState() {
    super.initState();
    data = Future.microtask(load);
  }

  Future<HealthOverview> load() async {
    if (!mounted) return const HealthOverview();
    final db = context.read<AppDatabase>();
    final provider = context.read<PlantProvider>();
    await provider.loadAllPlants();
    if (provider.error != null) throw StateError(provider.error!);
    return HealthOverview.read(db);
  }

  Future<void> refresh() async {
    final next = load();
    setState(() {
      data = next;
    });
    try {
      await data;
    } catch (_) {/* FutureBuilder displays the retry action. */}
  }

  Future<void> open(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    if (mounted) await refresh();
  }

  Future<void> _confirmAndLoadDemoData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Charger les exemples'),
        content: const Text(
          'Voulez-vous charger des exemples de cultures, parcelles, plantes et observations ?\n\n'
          'Ces données sont destinées au test de l\'application et ne remplaceront pas vos données existantes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Charger'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final db = context.read<AppDatabase>();
    final service = HealthDemoDataService(db);
    final result = await service.loadDemoData();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Données de démonstration : ${result.summary}'),
        duration: const Duration(seconds: 4),
      ),
    );

    await refresh();
  }

  Future<void> _confirmAndDeleteDemoData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer les exemples'),
        content: const Text(
          'Voulez-vous supprimer uniquement les données de démonstration ?\n\n'
          'Vos données personnelles réelles seront conservées intactes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final db = context.read<AppDatabase>();
    final service = HealthDemoDataService(db);
    final result = await service.deleteDemoData();

    if (!mounted) return;
    if (result.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Suppression terminée : ${result.summary}'),
          duration: const Duration(seconds: 4),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Suppression impossible'),
          content:
              Text(result.errorMessage ?? 'Erreur lors de la suppression.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }

    await refresh();
  }

  final scroll = ScrollController();
  bool expanded = false;
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void menu(String title, List<(IconData, String, VoidCallback)> actions) {
    showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        useSafeArea: true,
        builder: (ctx) => SafeArea(
                child: SingleChildScrollView(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(title, style: _type(19)),
              for (final (icon, label, action) in actions)
                ListTile(
                    leading: Icon(icon, color: _green),
                    title: Text(label),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pop(ctx);
                      action();
                    })
            ]))));
  }

  void add() => open(const PlantCreateScreen());
  void plantsPage() => open(const PlantListScreen());
  void diagnosis() => open(const PlantDiagnosisScreen());

  @override
  Widget build(BuildContext context) => FutureBuilder<HealthOverview>(
      future: data,
      builder: (context, snapshot) {
        final info = snapshot.data ?? const HealthOverview();
        final plants = context.read<PlantProvider>().plants.toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        final byId = {for (final plant in plants) plant.id: plant};
        final associated = plants.map((p) => p.plotId).toSet().length;
        final sick = plants.where((p) => p.healthStatus == 'sick').length;
        final assessed = plants.any(
            (p) => ['healthy', 'sick', 'treated'].contains(p.healthStatus));
        void watch() => open(const PlantListScreen(status: 'sick'));
        void observations() => open(ObservationIndex(plants: byId, info: info));
        void plots() => open(const CatalogView(crop: false));
        final links = <_Link>[
          (
            title: 'Plantes suivies',
            short: 'Mes plantes',
            count: plants.length,
            art: 0,
            tap: plantsPage
          ),
          (
            title: 'Gestion des parcelles',
            short: 'Parcelles',
            count: info.plots.length,
            art: 1,
            tap: plots
          ),
          (
            title: 'Gestion des cultures',
            short: 'Cultures',
            count: info.crops.length,
            art: 2,
            tap: () => open(const CatalogView(crop: true))
          ),
          (
            title: 'Observations',
            short: 'Observations',
            count: info.total,
            art: 3,
            tap: observations
          )
        ];
        void manage() => menu('Santé & Plantes', [
              (Icons.add_circle_outline, 'Ajouter une plante', add),
              for (final l in links)
                (
                  [Icons.eco, Icons.map, Icons.grass, Icons.event_note][l.art],
                  l.title,
                  l.tap
                ),
              (Icons.biotech, 'Diagnostic des maladies', diagnosis)
            ]);
        void stats() => menu('Statistiques', [
              for (final l in links)
                (Icons.bar_chart, '${l.title} · ${l.count}', l.tap),
              (Icons.map, 'Parcelles associées · $associated', plots),
              if (assessed)
                (Icons.health_and_safety, 'À surveiller · $sick', watch)
            ]);
        void settings() => menu('Paramètres', [
              (Icons.refresh, 'Actualiser', refresh),
              (Icons.download, 'Charger les exemples', _confirmAndLoadDemoData),
              (
                Icons.delete_outline,
                'Supprimer les exemples',
                _confirmAndDeleteDemoData
              )
            ]);
        final ready = snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError;
        final activities =
            <({DateTime time, Plant plant, db.Observation? obs})>[
          for (final p in plants.take(3))
            (time: p.createdAt, plant: p, obs: null),
          for (final o in info.latest)
            if (byId[o.plantId] != null)
              (time: o.observedAt, plant: byId[o.plantId]!, obs: o)
        ]..sort((a, b) => b.time.compareTo(a.time));

        return Scaffold(
            backgroundColor: GreenovaColors.cream,
            appBar: AppBar(
                backgroundColor: GreenovaColors.cream,
                surfaceTintColor: Colors.transparent,
                foregroundColor: _green,
                titleSpacing: 4,
                title: Row(children: [
                  _art(4, 32),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('Gestion', style: _type(11, color: _green)),
                        FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text('Santé & Plantes', style: _type(17)))
                      ]))
                ]),
                actions: [
                  IconButton(
                      tooltip: 'Actualiser',
                      style: IconButton.styleFrom(
                          backgroundColor: const Color(0xffe2f4eb),
                          foregroundColor: _ink),
                      onPressed: refresh,
                      icon: const Icon(Icons.refresh_rounded)),
                  if (ready)
                    PopupMenuButton<VoidCallback>(
                        tooltip: 'Options Santé & Plantes',
                        onSelected: (action) => action(),
                        itemBuilder: (_) => [
                              PopupMenuItem(
                                  value: stats,
                                  child: const Text('Statistiques')),
                              PopupMenuItem(
                                  value: settings,
                                  child: const Text('Paramètres')),
                              PopupMenuItem(
                                  value: () => scroll.animateTo(0,
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeOut),
                                  child: const Text('Haut de page'))
                            ]),
                ]),
            body: snapshot.connectionState != ConnectionState.done
                ? const Center(child: CircularProgressIndicator())
                : snapshot.hasError
                    ? Center(
                        child: TextButton(
                            onPressed: refresh,
                            child: const Text(
                                'Chargement impossible · Réessayer')))
                    : SafeArea(
                        top: false,
                        bottom: true,
                        child: RefreshIndicator(
                            onRefresh: refresh,
                            child: SingleChildScrollView(
                                controller: scroll,
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: Center(
                                    child: ConstrainedBox(
                                        constraints:
                                            const BoxConstraints(maxWidth: 800),
                                        child: Column(children: [
                                          Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12),
                                              child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  children: [
                                                    _banner(plantsPage, add),
                                                    const SizedBox(height: 12),
                                                    _metrics(links),
                                                    const SizedBox(height: 12),
                                                    _quick(links, manage),
                                                    const SizedBox(height: 12),
                                                    _demo(
                                                        _confirmAndLoadDemoData),
                                                    const SizedBox(height: 12),
                                                    _panel(Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 3),
                                                        child:
                                                            Column(children: [
                                                          _heading(
                                                              Icons
                                                                  .history_rounded,
                                                              'Activité récente',
                                                              expanded
                                                                  ? 'Réduire'
                                                                  : 'Voir plus',
                                                              () => setState(() =>
                                                                  expanded =
                                                                      !expanded)),
                                                          if (activities
                                                              .isEmpty)
                                                            Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        12),
                                                                child: Text(
                                                                    'Aucune activité enregistrée',
                                                                    style: _type(
                                                                        13,
                                                                        weight:
                                                                            FontWeight.w500))),
                                                          for (final event
                                                              in activities
                                                                  .take(expanded
                                                                      ? 6
                                                                      : 2))
                                                            _activity(
                                                                event.plant,
                                                                event.obs,
                                                                info,
                                                                () => open(PlantDetailScreen(
                                                                    plantId: event
                                                                        .plant
                                                                        .id,
                                                                    observationId:
                                                                        event
                                                                            .obs
                                                                            ?.id))),
                                                          if (expanded)
                                                            Wrap(children: [
                                                              TextButton(
                                                                  onPressed:
                                                                      observations,
                                                                  child: const Text(
                                                                      'Toutes les observations')),
                                                              TextButton(
                                                                  onPressed:
                                                                      plantsPage,
                                                                  child: const Text(
                                                                      'Toutes les plantes'))
                                                            ])
                                                        ]))),
                                                    const SizedBox(height: 10),
                                                    _panel(Column(children: [
                                                      ListTile(
                                                          leading: const Icon(
                                                              Icons
                                                                  .map_outlined,
                                                              color: _green),
                                                          title: const Text(
                                                              'Parcelles associées'),
                                                          trailing: Text(
                                                              '$associated',
                                                              style: _type(16)),
                                                          onTap: plots),
                                                      if (assessed)
                                                        ListTile(
                                                            leading: const Icon(
                                                                Icons
                                                                    .health_and_safety_outlined,
                                                                color: _green),
                                                            title: Text(
                                                                'À surveiller · $sick'),
                                                            onTap: watch),
                                                      ListTile(
                                                          leading: const Icon(
                                                              Icons.biotech,
                                                              color: _green),
                                                          title: const Text(
                                                              'Diagnostic des maladies'),
                                                          subtitle: const Text(
                                                              'Analyse indicative hors ligne'),
                                                          trailing: const Icon(
                                                              Icons
                                                                  .chevron_right),
                                                          onTap: diagnosis)
                                                    ]))
                                                  ])),
                                          Stack(
                                              alignment: Alignment.bottomRight,
                                              children: [
                                                Image.asset(
                                                    'assets/images/health_farm.png',
                                                    cacheWidth: 1200,
                                                    width: double.infinity,
                                                    height: 94,
                                                    fit: BoxFit.cover,
                                                    alignment:
                                                        const Alignment(0, .42),
                                                    excludeFromSemantics: true),
                                                Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            12),
                                                    child: FloatingActionButton(
                                                        tooltip:
                                                            'Ajouter une plante',
                                                        onPressed: add,
                                                        shape:
                                                            const CircleBorder(),
                                                        backgroundColor: _green,
                                                        foregroundColor:
                                                            Colors.white,
                                                        child: const Icon(
                                                            Icons.add,
                                                            size: 32)))
                                              ])
                                        ])))))));
      });
}

class DiagnosisView extends StatelessWidget {
  const DiagnosisView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Diagnostic des maladies')),
      body: ListView(padding: const EdgeInsets.all(20), children: const [
        Icon(Icons.biotech, size: 62, color: Colors.green),
        Text('Analyse indisponible',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(
            'Le modèle TensorFlow Lite n’est pas intégré. Aucune analyse automatique n’est effectuée.'),
        ListTile(leading: Icon(Icons.image), title: Text('Photo à analyser')),
        ListTile(
            leading: Icon(Icons.local_florist),
            title: Text('Maladie détectée et niveau de confiance')),
        ListTile(
            leading: Icon(Icons.medical_services),
            title: Text('Conseils de traitement')),
        ListTile(
            leading: Icon(Icons.history),
            title: Text('Historique des prédictions')),
      ]));
}

Widget observationTile(db.Observation o, HealthOverview info,
    Map<String, Plant> plants, void Function(Widget) open) {
  final plant = plants[o.plantId];
  return Card(
      child: ListTile(
          leading: const Icon(Icons.event_note),
          title: Text(
              '${info.crops[plant?.cropId] ?? o.plantId} · ${plantDate(o.observedAt)}'),
          subtitle: Text(
              [o.symptoms, ...o.diseases, o.treatment, o.notes]
                      .whereType<String>()
                      .where((s) => s.isNotEmpty)
                      .firstOrNull ??
                  'Voir la fiche',
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          onTap: () => open(
              PlantDetailScreen(plantId: o.plantId, observationId: o.id))));
}

class ObservationIndex extends StatelessWidget {
  const ObservationIndex({super.key, required this.plants, required this.info});
  final Map<String, Plant> plants;
  final HealthOverview info;
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Observations')),
      body: StreamBuilder<List<db.Observation>>(
          stream: HealthOverview.ordered(context.read<AppDatabase>()).watch(),
          builder: (context, s) {
            if (s.hasError) {
              return const Center(child: Text('Historique indisponible'));
            }
            if (!s.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final rows = s.requireData;
            if (rows.isEmpty) {
              return const Center(child: Text('Aucune observation'));
            }
            return ListView.builder(
                itemCount: rows.length,
                itemBuilder: (context, i) => observationTile(
                    rows[i],
                    info,
                    plants,
                    (screen) => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => screen))));
          }));
}
