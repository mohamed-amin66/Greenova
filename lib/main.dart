// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GreenovaApp());
}

class GreenovaApp extends StatelessWidget {
  const GreenovaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Greenova - Smart Farm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF047857),
          primary: const Color(0xFF047857),
          secondary: const Color(0xFF10B981),
          surface: const Color(0xFFF8FAFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}

// ---------------------------------------------------------
// SPLASH SCREEN ULTRA MODERNE
// ---------------------------------------------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainLayout()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF022C22),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF047857),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF10B981).withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(Icons.eco_rounded, size: 56, color: Colors.white),
            ),
            const SizedBox(height: 28),
            const Text(
              'GREENOVA',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Next-Gen Agriculture Management',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFFA7F3D0),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 50),
            const SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// MAIN LAYOUT (SIDEBAR PREMIUM & NAVIGATION)
// ---------------------------------------------------------
class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardTab(),
    const ModulesTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.eco_rounded, color: Color(0xFF047857), size: 22),
            ),
            const SizedBox(width: 12),
            const Text('Greenova', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w800, fontSize: 20)),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        iconTheme: const IconThemeData(color: Color(0xFF0F172A)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Aucune nouvelle notification')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF022C22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFF047857),
                        child: Text('MA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Mohammed A.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          SizedBox(height: 2),
                          Text('Ferme Principale', style: TextStyle(color: Color(0xFFA7F3D0), fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard_rounded, color: Color(0xFF047857)),
              title: const Text('Tableau de bord', style: TextStyle(fontWeight: FontWeight.w600)),
              selected: _currentIndex == 0,
              selectedTileColor: const Color(0xFFF1F5F9),
              onTap: () {
                setState(() => _currentIndex = 0);
                Navigator.pop(context);
              },
            ),
            const Divider(height: 24, indent: 16, endIndent: 16),
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 8),
              child: Text('OUTILS D\'EXPLOITATION', style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
            ListTile(
              leading: const Icon(Icons.spa_outlined, color: Color(0xFF64748B)),
              title: const Text('1. Santé & Plantes'),
              onTap: () => _openModule(context, 'Santé des Plantes'),
            ),
            ListTile(
              leading: const Icon(Icons.map_outlined, color: Color(0xFF64748B)),
              title: const Text('2. Parcelles & Terrain'),
              onTap: () => _openModule(context, 'Parcelles'),
            ),
            ListTile(
              leading: const Icon(Icons.badge_outlined, color: Color(0xFF64748B)),
              title: const Text('3. Profil & Biométrie'),
              onTap: () => _openModule(context, 'Profil Agriculteur'),
            ),
            ListTile(
              leading: const Icon(Icons.trending_up_rounded, color: Color(0xFF64748B)),
              title: const Text('4. Récoltes & Profits'),
              onTap: () => _openModule(context, 'Récoltes'),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2_outlined, color: Color(0xFF64748B)),
              title: const Text('5. Stock Agricole'),
              onTap: () => _openModule(context, 'Stock Agricole'),
            ),
            ListTile(
              leading: const Icon(Icons.water_drop_outlined, color: Color(0xFF64748B)),
              title: const Text('6. Irrigation & Planning'),
              onTap: () => _openModule(context, 'Irrigation'),
            ),
            const Divider(height: 24, indent: 16, endIndent: 16),
            ListTile(
              leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
              title: const Text('Déconnexion', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        indicatorColor: const Color(0xFF10B981).withOpacity(0.2),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded, color: Color(0xFF047857)),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded, color: Color(0xFF047857)),
            label: 'Outils',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: Color(0xFF047857)),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  void _openModule(BuildContext context, String name) {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Outil : $name'),
        content: Text('Ouverture de l\'outil $name... Prêt pour les opérations de terrain.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fermer')),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// TAB 1: DASHBOARD (PRO / DESIGN SAAS)
// ---------------------------------------------------------
class DashboardTab extends StatelessWidget {
  const DashboardTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Carte Météo / Ferme Status
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF022C22),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5)),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 8),
                          const Text('EXPLOITATION EN LIGNE', style: TextStyle(color: Color(0xFF10B981), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text('Bonjour, Mohammed 👋', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('Toutes vos cultures se portent bien. Prochaine irrigation prévue ce soir à 18h00.', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.wb_sunny_rounded, color: Colors.amber, size: 28),
                      SizedBox(height: 4),
                      Text('26°C', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // En-tête section KPIs
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Indicateurs Clés (KPIs)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
              Text('Temps réel', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 12),

          // Grille KPIs Moderne
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.5,
            children: const [
              KpiCard(title: 'Parcelles Actives', value: '12', subtitle: '45 Hectares', icon: Icons.map_rounded, color: Colors.blue),
              KpiCard(title: 'Santé des Plantes', value: '94%', subtitle: 'Indice optimal', icon: Icons.spa_rounded, color: Color(0xFF10B981)),
              KpiCard(title: 'Prochaine Tâche', value: 'Irrigation', subtitle: 'Parcelle A3 (Tomates)', icon: Icons.water_drop_rounded, color: Colors.cyan),
              KpiCard(title: 'Alertes Stock', value: '1 Critique', subtitle: 'Norecrine bas', icon: Icons.warning_amber_rounded, color: Colors.orange),
            ],
          ),
          const SizedBox(height: 24),

          // Section Graphique / Activité
          const Text('Consommation d\'eau (7 derniers jours)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: 4,320 Litres', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A), fontSize: 14)),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('-4% vs hier', style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.bold, fontSize: 10)),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 140,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      BarStat(day: 'Lun', height: 70, color: Color(0xFF94A3B8)),
                      BarStat(day: 'Mar', height: 100, color: Color(0xFF94A3B8)),
                      BarStat(day: 'Mer', height: 50, color: Color(0xFF94A3B8)),
                      BarStat(day: 'Jeu', height: 120, color: Color(0xFF047857)),
                      BarStat(day: 'Ven', height: 90, color: Color(0xFF94A3B8)),
                      BarStat(day: 'Sam', height: 130, color: Color(0xFF10B981)),
                      BarStat(day: 'Dim', height: 65, color: Color(0xFF94A3B8)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// TAB 2: MODULES (DESIGN MODERNE GRILLE)
// ---------------------------------------------------------
class ModulesTab extends StatelessWidget {
  const ModulesTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final modules = [
      {'title': 'Santé & Plantes', 'subtitle': 'Diagnostic IA & Caméra', 'icon': Icons.spa_rounded, 'color': const Color(0xFF047857)},
      {'title': 'Parcelles & GPS', 'subtitle': 'Cartographie du terrain', 'icon': Icons.map_rounded, 'color': Colors.blue},
      {'title': 'Profil & Biométrie', 'subtitle': 'Sécurité & identité', 'icon': Icons.badge_rounded, 'color': Colors.indigo},
      {'title': 'Récoltes & Profits', 'subtitle': 'Ventes & rentabilité', 'icon': Icons.trending_up_rounded, 'color': Colors.teal},
      {'title': 'Stock Agricole', 'subtitle': 'Intrants & QR code', 'icon': Icons.inventory_2_rounded, 'color': Colors.orange},
      {'title': 'Irrigation & Plan', 'subtitle': 'Planning & rappels', 'icon': Icons.water_drop_rounded, 'color': Colors.cyan},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.15,
      ),
      itemCount: modules.length,
      itemBuilder: (context, index) {
        final mod = modules[index];
        return InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Module ${mod['title']} sélectionné')),
            );
          },
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10, offset: const Offset(0, 3))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (mod['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(mod['icon'] as IconData, color: mod['color'] as Color, size: 24),
                ),
                const SizedBox(height: 14),
                Text(
                  mod['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A)),
                ),
                const SizedBox(height: 2),
                Text(
                  mod['subtitle'] as String,
                  style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------
// TAB 3: PROFIL
// ---------------------------------------------------------
class ProfileTab extends StatelessWidget {
  const ProfileTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFF047857),
                child: Text('MA', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 12),
              const Text('Mohammed Agriculteur', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
              const SizedBox(height: 2),
              const Text('mohammed.farm@greenova.com', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text('CONFIGURATION', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B), letterSpacing: 1)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: const [
              ListTile(leading: Icon(Icons.person_outline_rounded, color: Color(0xFF64748B)), title: Text('Informations personnelles', style: TextStyle(fontSize: 14)), trailing: Icon(Icons.chevron_right_rounded, color: Color(0xFF64748B))),
              Divider(height: 1, indent: 50),
              ListTile(leading: Icon(Icons.fingerprint_rounded, color: Color(0xFF64748B)), title: Text('Authentification biométrique', style: TextStyle(fontSize: 14)), trailing: Switch(value: true, onChanged: null)),
              Divider(height: 1, indent: 50),
              ListTile(leading: Icon(Icons.notifications_outlined, color: Color(0xFF64748B)), title: Text('Notifications Push', style: TextStyle(fontSize: 14)), trailing: Switch(value: true, onChanged: null)),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------
// WIDGETS PRO (KPI & BAR)
// ---------------------------------------------------------
class KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const KpiCard({required this.title, required this.value, required this.subtitle, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 16),
              ),
            ],
          ),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
        ],
      ),
    );
  }
}

class BarStat extends StatelessWidget {
  final String day;
  final double height;
  final Color color;

  const BarStat({required this.day, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 22,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
      ],
    );
  }
}
