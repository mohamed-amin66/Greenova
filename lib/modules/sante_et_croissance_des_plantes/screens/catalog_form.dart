import 'package:material_ui/material_ui.dart';
import '../../../shared/models/shared_models.dart' as models;
import '../repositories/plant_catalog_repository.dart';

class CatalogForm extends StatefulWidget {
  const CatalogForm(
      {super.key,
      required this.repository,
      required this.isCrop,
      required this.crops,
      this.crop,
      this.plot});
  final PlantCatalogRepository repository;
  final bool isCrop;
  final List<models.Crop> crops;
  final models.Crop? crop;
  final models.PlotReference? plot;
  @override
  State<CatalogForm> createState() => _CatalogFormState();
}

class _CatalogFormState extends State<CatalogForm> {
  final form = GlobalKey<FormState>();
  late String? cropId = widget.plot?.cropId;
  bool saving = false;
  String? error;
  String name = '',
      scientific = '',
      category = '',
      season = '',
      description = '';
  int days = 0;
  double latitude = 0, longitude = 0, area = 0;
  double? decimal(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.'));

  Future<void> submit() async {
    if (saving || !form.currentState!.validate()) return;
    form.currentState!.save();
    setState(() {
      saving = true;
      error = null;
    });
    try {
      if (widget.isCrop) {
        await widget.repository.saveCrop(
            id: widget.crop?.id,
            name: name,
            scientificName: scientific,
            description: description,
            season: season,
            plantingDaysToMaturity: days,
            category: category);
      } else {
        await widget.repository.savePlot(
            id: widget.plot?.id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            areaInHectares: area,
            cropId: cropId);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        setState(() {
          saving = false;
          error = e is CatalogError
              ? e.message
              : 'Enregistrement impossible. Réessayez.';
        });
      }
    }
  }

  Widget field(String label, Object? initial, ValueChanged<String> save,
          {bool number = false,
          int lines = 1,
          String? Function(String)? check}) =>
      Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TextFormField(
              initialValue: initial?.toString(),
              maxLines: lines,
              enabled: !saving,
              keyboardType: number
                  ? const TextInputType.numberWithOptions(
                      signed: true, decimal: true)
                  : null,
              decoration: InputDecoration(
                  labelText: label,
                  border: const OutlineInputBorder(),
                  errorMaxLines: 2),
              validator: (text) => text == null || text.trim().isEmpty
                  ? 'Champ obligatoire'
                  : check?.call(text.trim()),
              onSaved: (v) => save(v!.trim())));
  Widget coordinate(String label, double? initial, int limit,
          ValueChanged<double> save) =>
      field(label, initial, (v) => save(decimal(v)!), number: true, check: (v) {
        final n = decimal(v);
        return n != null && n.isFinite && n.abs() <= limit
            ? null
            : 'Valeur entre -$limit et $limit';
      });
  @override
  Widget build(BuildContext context) {
    final c = widget.crop, p = widget.plot;
    final editing = c != null || p != null;
    return Scaffold(
        appBar: AppBar(
            title: Text(widget.isCrop
                ? (editing ? 'Modifier la culture' : 'Ajouter une culture')
                : (editing ? 'Modifier la parcelle' : 'Ajouter une parcelle'))),
        body: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Form(
                        key: form,
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              field('Nom', c?.name ?? p?.name, (v) => name = v),
                              if (widget.isCrop) ...[
                                field('Nom scientifique', c?.scientificName,
                                    (v) => scientific = v),
                                field('Catégorie', c?.category,
                                    (v) => category = v),
                                field('Saison', c?.season, (v) => season = v),
                                field(
                                    'Jours avant maturité',
                                    c?.plantingDaysToMaturity,
                                    (v) => days = int.parse(v),
                                    number: true,
                                    check: (v) => RegExp(r'^[0-9]+$')
                                                .hasMatch(v) &&
                                            (int.tryParse(v) ?? 0) > 0
                                        ? null
                                        : 'Entrez un nombre entier positif'),
                                field('Description', c?.description,
                                    (v) => description = v,
                                    lines: 3),
                              ] else ...[
                                coordinate('Latitude', p?.latitude, 90,
                                    (v) => latitude = v),
                                coordinate('Longitude', p?.longitude, 180,
                                    (v) => longitude = v),
                                field('Superficie (ha)', p?.areaInHectares,
                                    (v) => area = decimal(v)!, number: true,
                                    check: (v) {
                                  final n = decimal(v);
                                  return n != null && n.isFinite && n > 0
                                      ? null
                                      : 'Entrez une superficie positive';
                                }),
                                DropdownButtonFormField<String>(
                                    initialValue: cropId ?? '',
                                    isExpanded: true,
                                    decoration: const InputDecoration(
                                        labelText: 'Culture (facultatif)',
                                        border: OutlineInputBorder()),
                                    items: [
                                      const DropdownMenuItem(
                                          value: '',
                                          child: Text('Aucune culture')),
                                      for (final item in widget.crops)
                                        DropdownMenuItem(
                                            value: item.id,
                                            child: Text(item.name,
                                                overflow:
                                                    TextOverflow.ellipsis))
                                    ],
                                    onChanged: saving
                                        ? null
                                        : (v) => setState(
                                            () => cropId = v == '' ? null : v)),
                                const SizedBox(height: 16),
                              ],
                              if (error != null)
                                Text(error!,
                                    style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .error)),
                              if (saving) const LinearProgressIndicator(),
                              ElevatedButton.icon(
                                  onPressed: saving ? null : submit,
                                  icon: const Icon(Icons.save),
                                  label: const Text('Enregistrer'))
                            ]))))));
  }
}
