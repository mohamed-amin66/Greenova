// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/database/app_database.dart' show AppDatabase;
import 'core/storage/local_json_store.dart';
import 'core/theme/app_theme.dart';

import 'modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'modules/sante_et_croissance_des_plantes/repositories/health_overview.dart';
import 'modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'modules/sante_et_croissance_des_plantes/screens/plant_module_entry.dart';

import 'modules/irrigation_et_planning_agricole/providers/irrigation_provider.dart';
import 'modules/irrigation_et_planning_agricole/repositories/irrigation_repository.dart';
import 'modules/irrigation_et_planning_agricole/screens/irrigation_home_screen.dart';
import 'modules/irrigation_et_planning_agricole/services/location_service.dart';
import 'modules/irrigation_et_planning_agricole/services/reminder_service.dart';
import 'modules/irrigation_et_planning_agricole/widgets/irrigation_widgets.dart';

import 'modules/profil_et_identification_de_lagriculteur/providers/auth_provider.dart';
import 'modules/profil_et_identification_de_lagriculteur/providers/farmer_provider.dart';
import 'modules/profil_et_identification_de_lagriculteur/repositories/farmer_repository.dart';
import 'modules/profil_et_identification_de_lagriculteur/screens/profile_screen.dart';
import 'modules/profil_et_identification_de_lagriculteur/services/biometric_service.dart';
import 'modules/profil_et_identification_de_lagriculteur/services/secure_storage_service.dart';
import 'modules/profil_et_identification_de_lagriculteur/widgets/auth_gate.dart';
import 'modules/profil_et_identification_de_lagriculteur/widgets/inactivity_detector.dart';
import 'modules/stock_agricole/providers/stock_provider.dart';
import 'modules/stock_agricole/repositories/stock_repository.dart';
import 'modules/stock_agricole/screens/stock_home_screen.dart';

// Module 2: Parcelles et caractéristiques du terrain
import 'modules/parcelles_et_caracteristiques_du_terrain/providers/plot_provider.dart';
import 'modules/parcelles_et_caracteristiques_du_terrain/repositories/plot_repository.dart';
import 'modules/parcelles_et_caracteristiques_du_terrain/screens/plot_screens.dart';

// Module 4: Récoltes et rentabilité
import 'modules/recoltes_et_rentabilite/providers/harvest_provider.dart';
import 'modules/recoltes_et_rentabilite/repositories/harvest_repository.dart';
import 'modules/recoltes_et_rentabilite/screens/harvest_home_screen.dart';

import 'shared/widgets/field_art.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Module 3 : profil local + sécurité (empreinte / PIN)
  final farmerRepository = FarmerRepository(SecureStorageService());
  final farmerProvider = FarmerProvider(farmerRepository);
  final authProvider = AuthProvider(
    repository: farmerRepository,
    biometric: BiometricService(),
  );

  // Module 6 : planning d'irrigation, rappels locaux et GPS
  final irrigationProvider = IrrigationProvider(
    repository: IrrigationRepository(LocalJsonStore.platform()),
    reminders: LocalNotificationReminders(),
  );
  final stockProvider =
      StockProvider(StockRepository(LocalJsonStore.platform()));

  final appDatabase = AppDatabase.local();

  // Module 2 : gestion des parcelles
  final plotRepository = PlotRepository(database: appDatabase);
  final plotProvider = PlotProvider(plotRepository);

  // Module 4 : Récoltes et rentabilité
  final harvestRepository = LocalHarvestRepository(LocalJsonStore.platform());
  final harvestProvider = HarvestProvider(harvestRepository);

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase>(
          create: (_) => appDatabase,
          dispose: (_, database) => database.close(),
        ),
        Provider(
            create: (context) => PlantRepository(context.read<AppDatabase>())),
        ChangeNotifierProvider(
            create: (context) =>
                PlantProvider(context.read<PlantRepository>())),
        ChangeNotifierProvider.value(value: farmerProvider),
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: irrigationProvider),
        ChangeNotifierProvider.value(value: stockProvider),
        Provider<LocationService>.value(value: GeolocatorLocationService()),

        // Module 2 providers
        Provider<PlotRepository>.value(value: plotRepository),
        ChangeNotifierProvider.value(value: plotProvider),

        // Module 4 providers
        ChangeNotifierProvider.value(value: harvestProvider),
      ],
      child: const GreenovaApp(),
    ),
  );

  // Chargement des données locales (le splash reste affiché pendant ce temps).
  await Future.wait([
    farmerProvider.load(),
    authProvider.load(),
    irrigationProvider.load(),
    stockProvider.load(),
    harvestProvider.load(),
    Future<void>.delayed(const Duration(milliseconds: 1200)),
  ]);
}

class GreenovaApp extends StatefulWidget {
  const GreenovaApp({Key? key}) : super(key: key);

  @override
  State<GreenovaApp> createState() => _GreenovaAppState();
}

class _GreenovaAppState extends State<GreenovaApp> {
  final router = GoRouter(routes: [
    GoRoute(
      path: '/',
      builder: (_, state) => const AuthGate(
        splash: SplashScreen(),
        child: MainLayout(),
      ),
      routes: [
        GoRoute(
          path: 'sante',
          redirect: (context, state) =>
              context.read<AuthProvider>().isConfigured ? null : '/',
          builder: (_, state) => const PlantModuleEntry(),
        ),
      ],
    ),
  ]);

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      builder: (context, child) => InactivityDetector(
        child: LockOverlay(child: child),
      ),
      title: 'Greenova',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
    );
  }
}

// ---------------------------------------------------------
// SPLASH : paysage de champs au lever du jour
// (affiché par AuthGate pendant le chargement du profil local)
// ---------------------------------------------------------
class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(painter: FieldLandscapePainter()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 80, 28, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GreenovaLogo(size: 52, light: true),
                  const SizedBox(height: 18),
                  Text(
                    'Cultivez mieux,\nmême hors ligne.',
                    style: AppTheme.display(30, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Le carnet de bord de votre exploitation.',
                    style: TextStyle(
                      color: GreenovaColors.wheatLight,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// LES 6 OUTILS (couleurs et icônes communes)
// ---------------------------------------------------------
class FarmModule {
  const FarmModule(
    this.number,
    this.title,
    this.subtitle,
    this.icon,
    this.color,
  );

  final int number;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

const farmModules = [
  FarmModule(
    1,
    'Santé des plantes',
    'Photos & diagnostic IA',
    Icons.local_florist_rounded,
    GreenovaColors.leaf,
  ),
  FarmModule(
    2,
    'Parcelles & terrain',
    'GPS, surface et pente',
    Icons.terrain_rounded,
    GreenovaColors.soil,
  ),
  FarmModule(
    3,
    'Profil & sécurité',
    'Identité et empreinte',
    Icons.fingerprint_rounded,
    GreenovaColors.forest,
  ),
  FarmModule(
    4,
    'Récoltes & profits',
    'Rendement et ventes',
    Icons.agriculture_rounded,
    GreenovaColors.wheat,
  ),
  FarmModule(
    5,
    'Stock agricole',
    'Semences, engrais, QR',
    Icons.inventory_2_rounded,
    GreenovaColors.terracotta,
  ),
  FarmModule(
    6,
    'Irrigation',
    'Planning et rappels',
    Icons.water_drop_rounded,
    GreenovaColors.water,
  ),
];

// ---------------------------------------------------------
// MAIN LAYOUT (menu latéral & navigation)
// ---------------------------------------------------------
class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // Au retour dans l'app, la fenêtre des rappels d'irrigation avance.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<IrrigationProvider>().refreshReminders(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  final List<Widget> _pages = [
    const DashboardTab(),
    const ModulesTab(),
    const ProfileScreen(),
  ];

  void _openFromDrawer(BuildContext context, FarmModule module) {
    Navigator.pop(context);
    if (module.number == 3) {
      setState(() => _currentIndex = 2);
      return;
    }
    openModule(context, module);
  }

  @override
  Widget build(BuildContext context) {
    final farmerProvider = context.watch<FarmerProvider>();
    final farmer = farmerProvider.farmer;
    final farmName = farmerProvider.farm?.name ?? '';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: const GreenovaLogo(size: 32),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Aucune nouvelle notification'),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            FieldBanner(
              height: 200,
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: GreenovaColors.wheat,
                    child: Text(
                      farmer?.initials ?? '?',
                      style: const TextStyle(
                        color: GreenovaColors.forestDeep,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    farmer?.fullName ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.display(18, color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    farmName,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: GreenovaColors.wheatLight,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const LeafBadge(
                icon: Icons.home_rounded,
                size: 36,
                color: GreenovaColors.forest,
              ),
              title: const Text(
                'Ma ferme',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              selected: _currentIndex == 0,
              selectedTileColor: GreenovaColors.parchment,
              onTap: () {
                setState(() => _currentIndex = 0);
                Navigator.pop(context);
              },
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: SectionLabel("Outils d'exploitation"),
            ),
            for (final m in farmModules)
              ListTile(
                leading: LeafBadge(
                  icon: m.icon,
                  size: 36,
                  color: m.color,
                ),
                title: Text(m.title),
                onTap: () => _openFromDrawer(context, m),
              ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: WheatDivider(),
            ),
            ListTile(
              leading: const LeafBadge(
                icon: Icons.lock_outline_rounded,
                size: 36,
                color: GreenovaColors.terracotta,
              ),
              title: const Text(
                'Verrouiller',
                style: TextStyle(
                  color: GreenovaColors.terracotta,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                context.read<AuthProvider>().lock();
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Ma ferme',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Gestion',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

/// Ouvre les modules intégrés et garde l’écran d’information pour les modules
/// qui ne sont pas encore implémentés.
void openModule(BuildContext context, FarmModule module) {
  // Module 1 : Santé et croissance des plantes
  if (module.number == 1) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PlantModuleEntry()),
    );
    return;
  }

  // Module 5 : Stock agricole
  if (module.number == 5) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const StockHomeScreen()));
    return;
  }

  // Module 2 : Parcelles et caractéristiques du terrain
  if (module.number == 2) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PlotListScreen()),
    );
    return;
  }

  // Module 4 : Récoltes et rentabilité
  if (module.number == 4) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const HarvestHomeScreen(),
      ),
    );
    return;
  }

  // Module 6 : Irrigation
  if (module.number == 6) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const IrrigationHomeScreen(),
      ),
    );
    return;
  }

  // Module 3 : Profil et sécurité
  if (module.number == 3) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Profil & sécurité')),
          body: const ProfileScreen(),
        ),
      ),
    );
    return;
  }

  // Autres modules encore en développement
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: GreenovaColors.card,
      icon: LeafBadge(
        icon: module.icon,
        color: module.color,
        size: 52,
      ),
      title: Text(
        module.title,
        style: AppTheme.display(20),
      ),
      content: const Text(
        'Cet outil est en cours de préparation par l\'équipe Greenova.',
        textAlign: TextAlign.center,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Fermer'),
        ),
      ],
    ),
  );
}

// ---------------------------------------------------------
// ONGLET 1 : MA FERME (tableau de bord)
// ---------------------------------------------------------
class DashboardTab extends StatelessWidget {
  const DashboardTab({Key? key}) : super(key: key);

  static const _days = [
    'lundi',
    'mardi',
    'mercredi',
    'jeudi',
    'vendredi',
    'samedi',
    'dimanche',
  ];

  static const _months = [
    'janvier',
    'février',
    'mars',
    'avril',
    'mai',
    'juin',
    'juillet',
    'août',
    'septembre',
    'octobre',
    'novembre',
    'décembre',
  ];

  static String frenchDate(DateTime d) =>
      '${_days[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FarmerProvider>();
    final firstName = provider.farmer?.firstName ?? '';
    final farmName = provider.farm?.name;
    final irrigation = context.watch<IrrigationProvider>();
    final next = irrigation.next;
    final water = irrigation.waterByDay(days: 7);
    final weekTotal = water.fold<double>(0, (s, e) => s + e.value);
    final maxDay = water.fold<double>(
      0,
      (m, e) => e.value > m ? e.value : m,
    );
    const dayLetters = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Bandeau : paysage de l'exploitation
        FieldBanner(
          height: 200,
          borderRadius: leafRadius(32, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      frenchDate(DateTime.now()).toUpperCase(),
                      style: const TextStyle(
                        color: GreenovaColors.wheatLight,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.wb_sunny_rounded,
                          size: 14,
                          color: GreenovaColors.wheat,
                        ),
                        SizedBox(width: 6),
                        Text(
                          '26°C',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Bonjour, $firstName',
                style: AppTheme.display(26, color: Colors.white),
              ),
              if (farmName != null) ...[
                const SizedBox(height: 4),
                Text(
                  farmName,
                  style: const TextStyle(
                    color: GreenovaColors.wheatLight,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionLabel("Aujourd'hui sur la ferme"),
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.25,
          children: [
            const KpiCard(
                title: 'Parcelles',
                value: '12',
                subtitle: '45 hectares',
                icon: Icons.terrain_rounded,
                color: GreenovaColors.soil),
            const _HealthCard(),
            InkWell(
              key: const Key('dashboard_irrigation'),
              borderRadius: leafRadius(24, 8),
              onTap: () => openModule(context, farmModules[5]),
              child: KpiCard(
                title: 'Irrigation',
                value: next == null ? '—' : frTime(next.at),
                subtitle: next == null
                    ? 'Aucun arrosage prévu'
                    : '${frRelativeDay(next.at, irrigation.now)} · ${next.schedule.plotName}',
                icon: Icons.water_drop_rounded,
                color: GreenovaColors.water,
              ),
            ),
            const KpiCard(
              title: 'Stock',
              value: '1 alerte',
              subtitle: 'Engrais NPK bas',
              icon: Icons.inventory_2_rounded,
              color: GreenovaColors.terracotta,
            ),
          ],
        ),
        const SizedBox(height: 22),
        const SectionLabel("Eau utilisée · 7 derniers jours"),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        formatLitres(weekTotal),
                        style: AppTheme.display(24),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: GreenovaColors.sage,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Aujourd'hui : ${formatLitres(water.last.value)}",
                        style: const TextStyle(
                          color: GreenovaColors.forest,
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 150,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < water.length; i++)
                        BarStat(
                          day: dayLetters[water[i].key.weekday - 1],
                          value: maxDay <= 0
                              ? 0.04
                              : (water[i].value / maxDay).clamp(0.04, 1.0),
                          highlighted: i == water.length - 1,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        // Conseil du jour
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: GreenovaColors.wheatLight,
            borderRadius: leafRadius(28, 8),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LeafBadge(
                icon: Icons.tips_and_updates_rounded,
                color: GreenovaColors.soil,
                filled: true,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Conseil du jour',
                      style: AppTheme.display(
                        16,
                        color: GreenovaColors.soil,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Arrosez tôt le matin ou en fin de journée : moins d\'évaporation, plus d\'eau pour les racines.',
                      style: TextStyle(
                        color: GreenovaColors.ink,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------
// ONGLET 2 : OUTILS
// ---------------------------------------------------------
class ModulesTab extends StatelessWidget {
  const ModulesTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text('Vos outils', style: AppTheme.display(26)),
        const SizedBox(height: 4),
        const Text(
          'Six carnets pour suivre toute l\'exploitation.',
          style: TextStyle(color: GreenovaColors.inkMuted),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.95,
          ),
          itemCount: farmModules.length,
          itemBuilder: (context, index) =>
              ModuleCard(module: farmModules[index]),
        ),
      ],
    );
  }
}

class ModuleCard extends StatelessWidget {
  const ModuleCard({super.key, required this.module});

  final FarmModule module;

  @override
  Widget build(BuildContext context) {
    final shape = leafRadius(28, 8);

    return Material(
      color: GreenovaColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: shape,
        side: const BorderSide(color: GreenovaColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openModule(context, module),
        child: Stack(
          children: [
            // Numéro du carnet en filigrane
            Positioned(
              right: 12,
              top: 4,
              child: Text(
                module.number.toString().padLeft(2, '0'),
                style: AppTheme.display(
                  40,
                  color: module.color.withValues(alpha: 0.16),
                ),
              ),
            ),
            // Bande de couleur en bas, comme un rang de culture
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 5,
                color: module.color.withValues(alpha: 0.7),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LeafBadge(
                    icon: module.icon,
                    color: module.color,
                    size: 46,
                  ),
                  const Spacer(),
                  Text(module.title, style: AppTheme.display(16)),
                  const SizedBox(height: 4),
                  Text(
                    module.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: GreenovaColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// WIDGETS DU TABLEAU DE BORD
// ---------------------------------------------------------
class _HealthCard extends StatefulWidget {
  const _HealthCard();

  @override
  State<_HealthCard> createState() => _HealthCardState();
}

class _HealthCardState extends State<_HealthCard> {
  late final Stream<int>? count;

  @override
  void initState() {
    super.initState();
    final db = context.read<AppDatabase?>();
    count = db == null ? null : HealthOverview.watchPlantCount(db);
  }

  @override
  Widget build(BuildContext context) => InkWell(
        key: const Key('dashboard_health'),
        borderRadius: leafRadius(24, 8),
        onTap: () => openModule(context, farmModules.first),
        child: StreamBuilder<int>(
          stream: count,
          initialData: 0,
          builder: (_, snapshot) => KpiCard(
            title: 'Santé',
            value: snapshot.data?.toString() ?? '—',
            subtitle: snapshot.hasError
                ? 'Indisponible'
                : snapshot.data == 1
                    ? 'Plante suivie'
                    : 'Plantes suivies',
            icon: Icons.local_florist_rounded,
            color: GreenovaColors.leaf,
          ),
        ),
      );
}

class KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const KpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: GreenovaColors.card,
        borderRadius: leafRadius(24, 8),
        border: Border.all(color: GreenovaColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LeafBadge(icon: icon, color: color, size: 34),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: GreenovaColors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: AppTheme.display(22)),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: GreenovaColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// Barre du graphique d'eau ([value] entre 0 et 1).
class BarStat extends StatelessWidget {
  final String day;
  final double value;
  final bool highlighted;

  const BarStat({
    required this.day,
    required this.value,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: value,
              child: Container(
                width: 20,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: highlighted
                        ? const [
                            GreenovaColors.wheat,
                            GreenovaColors.terracotta,
                          ]
                        : [
                            GreenovaColors.water,
                            GreenovaColors.water.withValues(alpha: 0.45),
                          ],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                    bottom: Radius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            color: highlighted
                ? GreenovaColors.terracotta
                : GreenovaColors.inkMuted,
            fontWeight: highlighted ? FontWeight.w800 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
