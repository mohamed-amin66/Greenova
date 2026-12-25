
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../core/theme/app_theme.dart';
import '../../irrigation_et_planning_agricole/services/location_service.dart';
import '../models/plot_models.dart';
import '../providers/plot_provider.dart';
import '../repositories/plot_repository.dart' show CropOption;
import '../services/plot_calculation_service.dart';
import '../services/terrain_sensor_service.dart';

class PlotListScreen extends StatefulWidget {
  const PlotListScreen({super.key});

  @override
  State<PlotListScreen> createState() => _PlotListScreenState();
}

class _PlotListScreenState extends State<PlotListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<PlotProvider>().loadAllPlots();
    });
  }

  Future<void> _openCreateForm() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PlotFormScreen()),
    );
    if (!mounted) return;
    await context.read<PlotProvider>().loadAllPlots();
  }

  Future<void> _openEditForm(Plot plot) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlotFormScreen(plot: plot)),
    );
    if (!mounted) return;
    await context.read<PlotProvider>().loadAllPlots();
  }

  Future<void> _deletePlot(Plot plot) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete parcel?'),
        content: Text(
          'Are you sure you want to delete "${plot.name}"? '
              'This will also delete its GPS points and terrain measurements. '
              'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final provider = context.read<PlotProvider>();
    final success = await provider.deletePlot(plot.id);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"${plot.name}" deleted successfully.')),
      );
      await provider.loadAllPlots();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.error ?? 'Unable to delete parcel.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Parcels')),
      body: Consumer<PlotProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.plots.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }

          if (provider.plots.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.landscape_outlined,
                      size: 72,
                      color: GreenovaColors.sprout,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No parcels registered',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Start by adding your first agricultural parcel.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: GreenovaColors.inkMuted),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _openCreateForm,
                      icon: const Icon(Icons.add),
                      label: const Text('Add a parcel'),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: provider.loadAllPlots,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.plots.length,
              itemBuilder: (context, index) {
                final plot = provider.plots[index];
                return PlotCard(
                  plot: plot,
                  onTap: () => _openEditForm(plot),
                  onDelete: () => _deletePlot(plot),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreateForm,
        tooltip: 'Add a parcel',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class PlotCard extends StatelessWidget {
  final Plot plot;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const PlotCard({
    super.key,
    required this.plot,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: const CircleAvatar(
          backgroundColor: GreenovaColors.sage,
          child: Icon(Icons.landscape, color: GreenovaColors.forest),
        ),
        title: Text(
          plot.name.isEmpty ? 'Unnamed parcel' : plot.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Area: ${plot.areaInHectares.toStringAsFixed(2)} ha'),
              Text('Latitude: ${plot.latitude.toStringAsFixed(5)}'),
              Text('Longitude: ${plot.longitude.toStringAsFixed(5)}'),
              Text('Boundary points: ${plot.points.length}'),
              if (plot.terrain != null)
                Text('Slope: ${plot.terrain!.slope.toStringAsFixed(1)}°'),
            ],
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Delete parcel',
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
            const Icon(
              Icons.chevron_right,
              color: GreenovaColors.forest,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

// ---------------------------------------------------------
// CREATE / EDIT PARCEL FORM
// ---------------------------------------------------------

class PlotFormScreen extends StatefulWidget {
  final Plot? plot;

  const PlotFormScreen({super.key, this.plot});

  @override
  State<PlotFormScreen> createState() => _PlotFormScreenState();
}

class _PlotFormScreenState extends State<PlotFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  List<CropOption>? _crops;
  String? _cropId;
  late final TextEditingController _areaController;
  late final TextEditingController _latitudeController;
  late final TextEditingController _longitudeController;

  final List<GPSPoint> _boundaryPoints = [];
  TerrainData? _terrainData;

  bool _isGettingLocation = false;
  bool _isCapturingBoundaryPoint = false;
  bool _isMeasuringSlope = false;

  bool get _isEditing => widget.plot != null;

  @override
  void initState() {
    super.initState();

    final plot = widget.plot;

    _nameController = TextEditingController(text: plot?.name ?? '');
    _cropId = (plot?.cropId ?? '').isEmpty ? null : plot!.cropId;
    _loadCrops();
    _areaController = TextEditingController(
      text: plot == null ? '' : plot.areaInHectares.toString(),
    );
    _latitudeController = TextEditingController(
      text: plot == null ? '' : plot.latitude.toString(),
    );
    _longitudeController = TextEditingController(
      text: plot == null ? '' : plot.longitude.toString(),
    );

    if (plot != null) {
      _boundaryPoints.addAll(plot.points);
      _terrainData = plot.terrain;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _areaController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  Future<void> _loadCrops() async {
    List<CropOption> crops;
    try {
      crops = await context.read<PlotProvider>().loadCrops();
    } catch (_) {
      crops = const [];
    }
    if (mounted) setState(() => _crops = crops);
  }

  Widget _buildCropField() {
    final crops = _crops ?? const <CropOption>[];
    final known = crops.any((crop) => crop.id == _cropId);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String?>(
        // Recrée le champ quand la liste des cultures est chargée.
        key: ValueKey(_crops == null),
        initialValue: known ? _cropId : null,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: 'Culture',
          border: const OutlineInputBorder(),
          helperText: _crops != null && crops.isEmpty
              ? 'Ajoutez vos cultures dans le module Santé.'
              : null,
        ),
        items: [
          const DropdownMenuItem<String?>(child: Text('Aucune culture')),
          for (final crop in crops)
            DropdownMenuItem<String?>(
              value: crop.id,
              child: Text(crop.name, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged:
            _crops == null ? null : (value) => setState(() => _cropId = value),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    final locationService = context.read<LocationService>();
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _isGettingLocation = true);

    try {
      final result = await locationService.currentPosition();

      if (!mounted) return;

      final point = result.point;

      if (point == null) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(result.error ?? 'Unable to retrieve your location.'),
          ),
        );
        return;
      }

      _latitudeController.text = point.latitude.toString();
      _longitudeController.text = point.longitude.toString();

      messenger.showSnackBar(
        SnackBar(
          content: Text('Location captured: ${point.label}'),
          backgroundColor: GreenovaColors.forest,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Location error: $e')),
      );
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _addBoundaryPoint() async {
    final locationService = context.read<LocationService>();
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _isCapturingBoundaryPoint = true);

    try {
      final result = await locationService.currentPosition();

      if (!mounted) return;

      final location = result.point;

      if (location == null) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(result.error ?? 'Unable to retrieve GPS position.'),
          ),
        );
        return;
      }

      final newPoint = GPSPoint(
        id: const Uuid().v4(),
        plotId: widget.plot?.id ?? '',
        latitude: location.latitude,
        longitude: location.longitude,
        timestamp: DateTime.now(),
      );

      setState(() {
        _boundaryPoints.add(newPoint);

        if (_boundaryPoints.length == 1) {
          _latitudeController.text = location.latitude.toString();
          _longitudeController.text = location.longitude.toString();
        }

        _recalculateArea();
      });

      messenger.showSnackBar(
        SnackBar(
          content: Text('Boundary point ${_boundaryPoints.length} captured.'),
          backgroundColor: GreenovaColors.forest,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text('GPS error: $e')));
    } finally {
      if (mounted) setState(() => _isCapturingBoundaryPoint = false);
    }
  }

  void _removeBoundaryPoint(int index) {
    setState(() {
      _boundaryPoints.removeAt(index);
      if (_boundaryPoints.length >= 3) {
        _recalculateArea();
      } else {
        _areaController.clear();
      }
    });
  }

  void _clearBoundaryPoints() {
    setState(() {
      _boundaryPoints.clear();
      _areaController.clear();
    });
  }

  void _recalculateArea() {
    if (_boundaryPoints.length < 3) return;

    try {
      final area = PlotCalculationService.calculateAreaInHectares(
        _boundaryPoints,
      );
      _areaController.text = area.toStringAsFixed(4);
    } catch (_) {
      _areaController.clear();
    }
  }

  Widget _buildBoundarySection() {
    return Card(
      margin: const EdgeInsets.only(top: 8, bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.map_outlined, color: GreenovaColors.forest),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Parcel boundaries',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Walk around your parcel and capture GPS positions '
                  'at each corner, in order.',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  color: GreenovaColors.forest,
                ),
                const SizedBox(width: 8),
                Text(
                  '${_boundaryPoints.length} boundary point(s) recorded',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isCapturingBoundaryPoint
                    ? null
                    : _addBoundaryPoint,
                icon: _isCapturingBoundaryPoint
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.add_location_alt),
                label: Text(
                  _isCapturingBoundaryPoint
                      ? 'Capturing GPS point...'
                      : 'Add boundary GPS point',
                ),
              ),
            ),
            if (_boundaryPoints.isNotEmpty) ...[
              const SizedBox(height: 12),
              ...List.generate(_boundaryPoints.length, (index) {
                final point = _boundaryPoints[index];

                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: GreenovaColors.sage,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: GreenovaColors.forest,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    'Point ${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${point.latitude.toStringAsFixed(6)}, '
                        '${point.longitude.toStringAsFixed(6)}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Remove point',
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _removeBoundaryPoint(index),
                  ),
                );
              }),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _clearBoundaryPoints,
                  icon: const Icon(Icons.delete_sweep_outlined),
                  label: const Text('Clear all points'),
                ),
              ),
            ],
            const Divider(),
            Text(
              _boundaryPoints.length < 3
                  ? 'Record at least 3 points to calculate the area.'
                  : 'Area calculated from ${_boundaryPoints.length} GPS points.',
              style: TextStyle(
                color: _boundaryPoints.length < 3
                    ? Colors.orange.shade800
                    : GreenovaColors.forest,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _measureTerrainSlope() async {
    setState(() => _isMeasuringSlope = true);

    try {
      final service = TerrainSensorService();
      final result = await service.measureSlope(
        plotId: widget.plot?.id ?? '',
        duration: const Duration(seconds: 3),
      );

      if (!mounted) return;

      setState(() => _terrainData = result);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Slope measured: ${result.slope.toStringAsFixed(1)}°'),
          backgroundColor: GreenovaColors.forest,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sensor measurement failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _isMeasuringSlope = false);
    }
  }

  Widget _buildTerrainSection() {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.terrain_outlined, color: GreenovaColors.forest),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Terrain slope measurement',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Place the phone steadily against the terrain and keep '
                  'it still during the measurement.',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isMeasuringSlope ? null : _measureTerrainSlope,
                icon: _isMeasuringSlope
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.sensors),
                label: Text(
                  _isMeasuringSlope
                      ? 'Measuring for 3 seconds...'
                      : 'Measure terrain slope',
                ),
              ),
            ),
            if (_terrainData != null) ...[
              const SizedBox(height: 16),
              const Divider(),
              const Text(
                'Latest measurement',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                'Slope: ${_terrainData!.slope.toStringAsFixed(2)}°',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: GreenovaColors.forest,
                ),
              ),
              Text('Direction: ${_terrainData!.direction}'),
              Text('Samples: ${_terrainData!.measurements.length}'),
              Text(
                'Measured: ${_terrainData!.timestamp.toLocal()}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Indicative measurement only. Not a professional '
                  'topographic survey.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _savePlot() async {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final existingPlot = widget.plot;

    final plot = Plot(
      id: existingPlot?.id ?? '',
      name: _nameController.text.trim(),
      cropId: _cropId ?? '',
      areaInHectares: double.parse(_areaController.text),
      latitude: double.parse(_latitudeController.text),
      longitude: double.parse(_longitudeController.text),
      points: List<GPSPoint>.from(_boundaryPoints),
      terrain: _terrainData,
      createdAt: existingPlot?.createdAt ?? now,
      updatedAt: now,
    );

    final provider = context.read<PlotProvider>();

    final success = existingPlot == null
        ? await provider.createPlot(plot)
        : await provider.updatePlot(plot);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            existingPlot == null
                ? 'Parcel created successfully'
                : 'Parcel updated successfully',
          ),
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'An error occurred')),
      );
    }
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator ??
                (value) {
              if (value == null || value.trim().isEmpty) {
                return 'This field is required';
              }
              return null;
            },
      ),
    );
  }

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    final number = double.tryParse(value);

    if (number == null || !number.isFinite) {
      return 'Enter a valid number';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Parcel' : 'New Parcel'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(
                label: 'Parcel name',
                controller: _nameController,
              ),
              _buildCropField(),
              _buildField(
                label: 'Area (hectares)',
                controller: _areaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validateNumber,
              ),
              _buildField(
                label: 'Latitude',
                controller: _latitudeController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                validator: _validateNumber,
              ),
              _buildField(
                label: 'Longitude',
                controller: _longitudeController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                validator: _validateNumber,
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isGettingLocation ? null : _getCurrentLocation,
                  icon: _isGettingLocation
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.my_location),
                  label: Text(
                    _isGettingLocation
                        ? 'Getting location...'
                        : 'Get current GPS location',
                  ),
                ),
              ),
              _buildBoundarySection(),
              _buildTerrainSection(),
              Consumer<PlotProvider>(
                builder: (context, provider, _) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: provider.isLoading ? null : _savePlot,
                      icon: provider.isLoading
                          ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Icon(Icons.save),
                      label: Text(
                        _isEditing ? 'Update Parcel' : 'Save Parcel',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
