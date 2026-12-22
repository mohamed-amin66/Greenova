import 'plant_health.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../core/database/app_database.dart'
    hide Crop, Observation, Photo, Plant, Plot, Prediction;
import '../../../../shared/models/shared_models.dart' as models;
import '../models/plant_models.dart';
import '../providers/plant_provider.dart';
import '../repositories/plant_catalog_repository.dart';

class PlantCreateScreen extends StatefulWidget {
  const PlantCreateScreen({super.key});

  @override
  State<PlantCreateScreen> createState() => _PlantCreateScreenState();
}

class _PlantCreateScreenState extends State<PlantCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _status = 'unknown';
  final _notesController = TextEditingController();

  late final PlantCatalogRepository _catalogRepository;
  List<models.Crop> _crops = [];
  List<models.PlotReference> _plots = [];
  models.Crop? _selectedCrop;
  models.PlotReference? _selectedPlot;
  DateTime _plantedDate = DateUtils.dateOnly(DateTime.now());
  bool _catalogLoading = true;
  bool _submitting = false;
  String? _catalogError;

  @override
  void initState() {
    super.initState();
    _catalogRepository = PlantCatalogRepository(context.read<AppDatabase>());
    Future.microtask(_loadCatalog);
  }

  Future<void> _loadCatalog() async {
    try {
      final crops = await _catalogRepository.getCrops();
      final plots = await _catalogRepository.getPlots();
      if (!mounted) return;
      setState(() {
        _crops = crops;
        _plots = plots;
        _catalogLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _catalogError = error.toString();
        _catalogLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _plantedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null && mounted) {
      setState(() => _plantedDate = date);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedCrop == null || _selectedPlot == null) return;

    setState(() => _submitting = true);
    final now = DateTime.now();
    final success = await context.read<PlantProvider>().createPlant(
          Plant(
            id: '',
            cropId: _selectedCrop!.id,
            plotId: _selectedPlot!.id,
            plantedDate: _plantedDate,
            healthStatus: _status,
            notes: _notesController.text.trim(),
            createdAt: now,
            updatedAt: now,
          ),
        );
    if (!mounted) return;
    setState(() => _submitting = false);

    if (success) {
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('Plante créée avec succès')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une plante')),
      body: _catalogLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildForm(),
    );
  }

  Widget _buildForm() {
    if (_catalogError != null) {
      return Center(child: Text('Erreur de chargement : $_catalogError'));
    }
    if (_crops.isEmpty || _plots.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Une culture et une parcelle existantes sont nécessaires pour créer une plante.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<models.Crop>(
            isExpanded: true,
            initialValue: _selectedCrop,
            decoration: const InputDecoration(labelText: 'Culture'),
            items: _crops
                .map(
                  (crop) => DropdownMenuItem(
                    value: crop,
                    child: Text(crop.name),
                  ),
                )
                .toList(),
            onChanged: (crop) => setState(() => _selectedCrop = crop),
            validator: (crop) =>
                crop == null ? 'Sélectionnez une culture' : null,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<models.PlotReference>(
            isExpanded: true,
            initialValue: _selectedPlot,
            decoration: const InputDecoration(labelText: 'Parcelle'),
            items: _plots
                .map(
                  (plot) => DropdownMenuItem(
                    value: plot,
                    child: Text(plot.name),
                  ),
                )
                .toList(),
            onChanged: (plot) => setState(() => _selectedPlot = plot),
            validator: (plot) =>
                plot == null ? 'Sélectionnez une parcelle' : null,
          ),
          const SizedBox(height: 16),
          HealthField(_status, (v) => setState(() => _status = v)),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Date de plantation'),
            subtitle: Text(
              '${_plantedDate.day}/${_plantedDate.month}/${_plantedDate.year}',
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: _pickDate,
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _notesController,
            decoration: const InputDecoration(labelText: 'Notes (facultatif)'),
            maxLines: 2,
          ),
          const SizedBox(height: 24),
          if (context.read<PlantProvider>().error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                context.read<PlantProvider>().error!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ElevatedButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Créer la plante'),
          ),
        ],
      ),
    );
  }
}
