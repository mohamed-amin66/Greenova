// Template de Screens - Module 1: Santé et croissance des plantes

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../models/plant_models.dart';

// 1. ÉCRAN LISTE
class PlantListScreen extends StatefulWidget {
  const PlantListScreen({Key? key}) : super(key: key);

  @override
  State<PlantListScreen> createState() => _PlantListScreenState();
}

class _PlantListScreenState extends State<PlantListScreen> {
  @override
  void initState() {
    super.initState();
    // Charger les plantes au démarrage
    Future.microtask(
      () => context.read<PlantProvider>().loadAllPlants(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌱 Plantes'),
        elevation: 0,
      ),
      body: Consumer<PlantProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.plants.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.eco, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'Aucune plante enregistrée',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Naviguer vers l'écran de création
                      Navigator.pushNamed(context, '/plant/create');
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Ajouter une plante'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.plants.length,
            itemBuilder: (context, index) {
              final plant = provider.plants[index];
              return PlantCard(
                plant: plant,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/plant/detail',
                    arguments: plant.id,
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/plant/create');
        },
        tooltip: 'Ajouter une plante',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// 2. ÉCRAN DÉTAIL
class PlantDetailScreen extends StatefulWidget {
  final String plantId;

  const PlantDetailScreen({
    Key? key,
    required this.plantId,
  }) : super(key: key);

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<PlantProvider>().loadPlantById(widget.plantId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail de la plante'),
        elevation: 0,
      ),
      body: Consumer<PlantProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.selectedPlant == null) {
            return const Center(child: Text('Plante non trouvée'));
          }

          final plant = provider.selectedPlant!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Information de la plante
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Informations',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        ListTile(
                          title: const Text('Parcelle'),
                          subtitle: Text(plant.plotId),
                          leading: const Icon(Icons.map),
                        ),
                        ListTile(
                          title: const Text('Culture'),
                          subtitle: Text(plant.cropId),
                          leading: const Icon(Icons.grass),
                        ),
                        ListTile(
                          title: const Text('État de santé'),
                          subtitle: Text(plant.healthStatus),
                          leading: const Icon(Icons.health_and_safety),
                        ),
                        ListTile(
                          title: const Text('Plantée le'),
                          subtitle: Text(
                            '${plant.plantedDate.day}/${plant.plantedDate.month}/${plant.plantedDate.year}',
                          ),
                          leading: const Icon(Icons.calendar_today),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Observations
                Text(
                  'Observations',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                if (provider.observations.isEmpty)
                  const Text('Aucune observation')
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.observations.length,
                    itemBuilder: (context, index) {
                      final obs = provider.observations[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${obs.date.day}/${obs.date.month}/${obs.date.year}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(obs.symptoms),
                              if (obs.diseases.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  children: obs.diseases
                                      .map(
                                        (disease) => Chip(
                                          label: Text(disease),
                                          backgroundColor:
                                              Colors.red.withOpacity(0.2),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 24),

                // Boutons d'action
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        // Prendre une photo
                        Navigator.pushNamed(
                          context,
                          '/plant/camera',
                          arguments: plant.id,
                        );
                      },
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Prendre une photo'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Ajouter une observation
                      },
                      icon: const Icon(Icons.note_add),
                      label: const Text('Observation'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// 3. WIDGET CARD RÉUTILISABLE
class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onTap;

  const PlantCard({
    Key? key,
    required this.plant,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.eco, color: Color(0xFF1f6b3a)),
        title: Text('Plante #${plant.id.substring(0, 8)}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Parcelle: ${plant.plotId}'),
            Text('État: ${plant.healthStatus}'),
          ],
        ),
        trailing: Icon(
          plant.healthStatus == 'healthy' ? Icons.check_circle : Icons.warning,
          color: plant.healthStatus == 'healthy' ? Colors.green : Colors.orange,
        ),
        onTap: onTap,
      ),
    );
  }
}
