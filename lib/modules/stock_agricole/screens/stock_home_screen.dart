import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../parcelles_et_caracteristiques_du_terrain/providers/plot_provider.dart';
import '../models/stock_models.dart';
import '../providers/stock_provider.dart';
import 'product_qr_label_dialog.dart';
import 'product_qr_scanner_screen.dart';

class StockHomeScreen extends StatelessWidget {
  const StockHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
            title: const Text('Stock agricole'),
            bottom: const TabBar(
                tabs: [Tab(text: 'Produits'), Tab(text: 'Mouvements')]),
            actions: [
              IconButton(
                  tooltip: 'Scanner un QR produit',
                  onPressed: () => _scanProduct(context),
                  icon: const Icon(Icons.qr_code_scanner_rounded)),
              IconButton(
                  onPressed: () => _productForm(context),
                  icon: const Icon(Icons.add))
            ]),
        floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _movementForm(context),
            icon: const Icon(Icons.swap_vert),
            label: const Text('Mouvement')),
        body: Consumer<StockProvider>(builder: (context, p, _) {
          if (p.loading)
            return const Center(child: CircularProgressIndicator());
          return TabBarView(children: [
            ListView(padding: const EdgeInsets.all(16), children: [
              if (p.lowStock.isNotEmpty)
                _AlertGroup(
                    title: 'Stock bas',
                    icon: Icons.warning_amber_rounded,
                    children: p.lowStock
                        .map((product) => _AlertLine(
                            title: product.name,
                            detail:
                                '${p.quantity(product.id)} ${product.unit} disponible(s) · seuil ${product.minStockLevel} ${product.unit}'))
                        .toList(),
                    color: GreenovaColors.terracotta),
              if (p.expiringEntries.isNotEmpty)
                _AlertGroup(
                    title: 'Péremption proche',
                    icon: Icons.event_available_outlined,
                    children: p.expiringEntries.map((entry) {
                      final product = p.products
                          .where((item) => item.id == entry.productId)
                          .firstOrNull;
                      final remaining = p.remainingByEntry[entry.id] ?? 0;
                      return _AlertLine(
                          title: product?.name ?? 'Produit',
                          detail:
                              '$remaining ${product?.unit ?? ''} estimé(s) · ${_date(entry.expiryDate!)}');
                    }).toList(),
                    color: GreenovaColors.wheat),
              if (p.expiredEntries.isNotEmpty)
                _AlertGroup(
                    title: 'Stock expiré à vérifier',
                    icon: Icons.error_outline_rounded,
                    children: p.expiredEntries.map((entry) {
                      final product = p.products
                          .where((item) => item.id == entry.productId)
                          .firstOrNull;
                      final remaining = p.remainingByEntry[entry.id] ?? 0;
                      return _AlertLine(
                          title: product?.name ?? 'Produit',
                          detail:
                              '$remaining ${product?.unit ?? ''} estimé(s) · expiré le ${_date(entry.expiryDate!)}');
                    }).toList(),
                    color: GreenovaColors.danger),
              const SizedBox(height: 10),
              if (p.products.isEmpty)
                const Padding(
                    padding: EdgeInsets.all(36),
                    child: Text(
                        'Aucun produit. Ajoutez vos semences, engrais ou traitements.',
                        textAlign: TextAlign.center)),
              ...p.products.map((x) {
                final qty = p.quantity(x.id);
                final low = x.minStockLevel > 0 && qty <= x.minStockLevel;
                return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                        leading: CircleAvatar(
                            backgroundColor: low
                                ? const Color(0xFFFFE1D2)
                                : GreenovaColors.sage,
                            child: Icon(Icons.inventory_2_outlined,
                                color: low
                                    ? GreenovaColors.terracotta
                                    : GreenovaColors.leaf)),
                        title: Text(x.name,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(
                            '${_category(x.category)} · seuil ${x.minStockLevel} ${x.unit}'),
                        trailing:
                            Row(mainAxisSize: MainAxisSize.min, children: [
                          Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                    '${qty.toStringAsFixed(qty % 1 == 0 ? 0 : 1)} ${x.unit}',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: low
                                            ? GreenovaColors.terracotta
                                            : GreenovaColors.forest)),
                                const Text('disponible',
                                    style: TextStyle(fontSize: 11))
                              ]),
                          IconButton(
                              tooltip: 'Voir et exporter le QR',
                              onPressed: () => showDialog<void>(
                                  context: context,
                                  builder: (_) =>
                                      ProductQrLabelDialog(product: x)),
                              icon: const Icon(Icons.qr_code_2_rounded)),
                        ]),
                        onTap: () => _productForm(context, product: x)));
              }),
              const SizedBox(height: 70),
            ]),
            const _MovementHistory()
          ]);
        }),
      ));

  static String _category(String c) =>
      {
        'seeds': 'Semences',
        'fertilizer': 'Engrais',
        'treatment': 'Traitement',
        'other': 'Autre'
      }[c] ??
      c;
  static String _reason(String r) =>
      {
        'purchase': 'Achat',
        'delivery': 'Réception',
        'usage': 'Utilisation',
        'waste': 'Perte',
        'adjustment': 'Ajustement'
      }[r] ??
      r;
  static String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  static Future<void> _scanProduct(BuildContext context) async {
    final productId = await Navigator.of(context).push<String>(
        MaterialPageRoute(builder: (_) => const ProductQrScannerScreen()));
    if (!context.mounted || productId == null) return;
    final provider = context.read<StockProvider>();
    final product =
        provider.products.where((item) => item.id == productId).firstOrNull;
    if (product == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Fiche produit introuvable sur ce téléphone.')));
      return;
    }
    final quantity = provider.quantity(product.id);
    final low = product.minStockLevel > 0 && quantity <= product.minStockLevel;
    await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
              icon: const Icon(Icons.inventory_2_outlined,
                  color: GreenovaColors.terracotta),
              title: Text(product.name, textAlign: TextAlign.center),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(_category(product.category)),
                const SizedBox(height: 18),
                Text(
                  '${quantity.toStringAsFixed(quantity % 1 == 0 ? 0 : 2)} ${product.unit}',
                  style: AppTheme.display(30,
                      color: low
                          ? GreenovaColors.terracotta
                          : GreenovaColors.forest),
                ),
                const Text('stock actuellement enregistré'),
                if (product.description.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(product.description, textAlign: TextAlign.center),
                ],
                if (low) ...[
                  const SizedBox(height: 12),
                  Text(
                      'Sous le seuil de ${product.minStockLevel} ${product.unit}',
                      style: const TextStyle(color: GreenovaColors.terracotta)),
                ],
              ]),
              actions: [
                FilledButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Fermer')),
              ],
            ));
  }

  static Future<void> _productForm(BuildContext context,
      {Product? product}) async {
    final form = GlobalKey<FormState>();
    final name = TextEditingController(text: product?.name);
    final description = TextEditingController(text: product?.description);
    final unit = TextEditingController(text: product?.unit ?? 'kg');
    final threshold =
        TextEditingController(text: '${product?.minStockLevel ?? 0}');
    final supplier = TextEditingController(text: product?.supplier);
    var category = product?.category ?? 'seeds';
    ModalRoute<dynamic>? dialogRoute;
    await showDialog(
        context: context,
        builder: (ctx) {
          dialogRoute = ModalRoute.of(ctx);
          return StatefulBuilder(
              builder: (ctx, set) => AlertDialog(
                    title: Text(product == null
                        ? 'Nouveau produit'
                        : 'Modifier le produit'),
                    content: Form(
                        key: form,
                        child: SingleChildScrollView(
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                              TextFormField(
                                  controller: name,
                                  autofocus: true,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  decoration: const InputDecoration(
                                      labelText: 'Nom du produit'),
                                  validator: (v) =>
                                      v == null || v.trim().isEmpty
                                          ? 'Indiquez un nom'
                                          : null),
                              DropdownButtonFormField<String>(
                                  value: category,
                                  decoration: const InputDecoration(
                                      labelText: 'Catégorie'),
                                  items: const [
                                    DropdownMenuItem(
                                        value: 'seeds',
                                        child: Text('Semences')),
                                    DropdownMenuItem(
                                        value: 'fertilizer',
                                        child: Text('Engrais')),
                                    DropdownMenuItem(
                                        value: 'treatment',
                                        child: Text('Traitement')),
                                    DropdownMenuItem(
                                        value: 'other', child: Text('Autre'))
                                  ],
                                  onChanged: (v) => set(() => category = v!)),
                              TextFormField(
                                  controller: description,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  decoration: const InputDecoration(
                                      labelText: 'Description (facultatif)')),
                              TextFormField(
                                  controller: unit,
                                  textCapitalization: TextCapitalization.none,
                                  decoration: const InputDecoration(
                                      labelText: 'Unité',
                                      hintText: 'kg, L, sacs…'),
                                  validator: (v) =>
                                      v == null || v.trim().isEmpty
                                          ? 'Indiquez une unité'
                                          : null),
                              TextFormField(
                                  controller: threshold,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          decimal: true),
                                  decoration: const InputDecoration(
                                      labelText: 'Alerte stock bas à',
                                      helperText:
                                          'Laissez 0 pour désactiver cette alerte'),
                                  validator: (v) {
                                    final n = double.tryParse(
                                        (v ?? '').replaceAll(',', '.'));
                                    return n == null || n < 0
                                        ? 'Saisissez un nombre égal ou supérieur à 0'
                                        : null;
                                  }),
                              TextFormField(
                                  controller: supplier,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  decoration: const InputDecoration(
                                      labelText: 'Fournisseur (facultatif)')),
                            ]))),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Annuler')),
                      FilledButton(
                          onPressed: () async {
                            if (!form.currentState!.validate()) return;
                            final now = DateTime.now();
                            final p = Product(
                                id: product?.id ?? Product.empty().id,
                                name: name.text.trim(),
                                category: category,
                                description: description.text.trim(),
                                unit: unit.text.trim(),
                                supplier: supplier.text.trim().isEmpty
                                    ? null
                                    : supplier.text.trim(),
                                minStockLevel: double.parse(
                                    threshold.text.replaceAll(',', '.')),
                                createdAt: product?.createdAt ?? now,
                                updatedAt: now);
                            await ctx.read<StockProvider>().saveProduct(p);
                            if (ctx.mounted) Navigator.pop(ctx);
                          },
                          child: const Text('Enregistrer'))
                    ],
                  ));
        });
    await dialogRoute?.completed;
    name.dispose();
    unit.dispose();
    threshold.dispose();
    supplier.dispose();
  }

  static Future<void> _movementForm(BuildContext context) async {
    final p = context.read<StockProvider>();
    if (p.products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ajoutez d’abord un produit.')));
      return;
    }
    final plotProvider = context.read<PlotProvider>();
    if (plotProvider.plots.isEmpty) {
      await plotProvider.loadAllPlots();
      if (!context.mounted) return;
    }
    final plots = List.of(plotProvider.plots);
    var selected = p.products.first.id;
    String? selectedPlotId;
    var type = 'entry';
    var reason = 'purchase';
    var movementDate = DateTime.now();
    DateTime? expiryDate;
    String? receiptPhotoPath;
    final amount = TextEditingController();
    final notes = TextEditingController();
    final key = GlobalKey<FormState>();
    ModalRoute<dynamic>? dialogRoute;
    await showDialog(
        context: context,
        builder: (ctx) {
          dialogRoute = ModalRoute.of(ctx);
          return StatefulBuilder(
              builder: (ctx, set) => AlertDialog(
                      title: const Text('Mouvement de stock'),
                      content: Form(
                          key: key,
                          child: SingleChildScrollView(
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  DropdownButtonFormField(
                                      value: selected,
                                      decoration: const InputDecoration(
                                          labelText: 'Produit'),
                                      items: p.products
                                          .map((x) => DropdownMenuItem(
                                              value: x.id, child: Text(x.name)))
                                          .toList(),
                                      onChanged: (v) =>
                                          set(() => selected = v!)),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String?>(
                                      value: selectedPlotId,
                                      decoration: const InputDecoration(
                                          labelText: 'Parcelle (facultatif)',
                                          prefixIcon:
                                              Icon(Icons.terrain_outlined)),
                                      items: [
                                        const DropdownMenuItem<String?>(
                                            value: null,
                                            child: Text('Aucune parcelle')),
                                        ...plots.map((plot) =>
                                            DropdownMenuItem<String?>(
                                                value: plot.id,
                                                child: Text(plot.name))),
                                      ],
                                      onChanged: (value) =>
                                          set(() => selectedPlotId = value)),
                                  if (selectedPlotId != null)
                                    Builder(builder: (context) {
                                      final selectedPlot = plots.firstWhere(
                                          (plot) => plot.id == selectedPlotId);
                                      if (selectedPlot.cropId.isEmpty) {
                                        return const Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                                padding:
                                                    EdgeInsets.only(top: 4),
                                                child: Text(
                                                    'Aucune culture liée à cette parcelle',
                                                    style: TextStyle(
                                                        color: GreenovaColors
                                                            .inkMuted,
                                                        fontSize: 12))));
                                      }
                                      return const Align(
                                          alignment: Alignment.centerLeft,
                                          child: Padding(
                                              padding: EdgeInsets.only(top: 4),
                                              child: Text(
                                                  'La culture associée sera enregistrée avec le mouvement.',
                                                  style: TextStyle(
                                                      color: GreenovaColors
                                                          .inkMuted,
                                                      fontSize: 12))));
                                    }),
                                  SegmentedButton<String>(
                                      segments: const [
                                        ButtonSegment(
                                            value: 'entry',
                                            label: Text('Entrée'),
                                            icon: Icon(Icons.add)),
                                        ButtonSegment(
                                            value: 'exit',
                                            label: Text('Sortie'),
                                            icon: Icon(Icons.remove))
                                      ],
                                      selected: {
                                        type
                                      },
                                      onSelectionChanged: (v) => set(() {
                                            type = v.first;
                                            reason = type == 'entry'
                                                ? 'purchase'
                                                : 'usage';
                                          })),
                                  TextFormField(
                                      controller: amount,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      decoration: InputDecoration(
                                          labelText:
                                              'Quantité (${p.products.firstWhere((x) => x.id == selected).unit})'),
                                      validator: (v) => (double.tryParse((v ??
                                                          '')
                                                      .replaceAll(',', '.')) ??
                                                  0) <=
                                              0
                                          ? 'Quantité invalide'
                                          : null),
                                  const SizedBox(height: 8),
                                  Row(children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () async {
                                          final source =
                                              await showModalBottomSheet<
                                                  ImageSource>(
                                            context: ctx,
                                            builder: (sheetContext) => SafeArea(
                                              child: Wrap(children: [
                                                ListTile(
                                                  leading: const Icon(Icons
                                                      .camera_alt_outlined),
                                                  title: const Text(
                                                      'Prendre une photo'),
                                                  onTap: () => Navigator.pop(
                                                      sheetContext,
                                                      ImageSource.camera),
                                                ),
                                                ListTile(
                                                  leading: const Icon(Icons
                                                      .photo_library_outlined),
                                                  title: const Text(
                                                      'Choisir dans la galerie'),
                                                  onTap: () => Navigator.pop(
                                                      sheetContext,
                                                      ImageSource.gallery),
                                                ),
                                              ]),
                                            ),
                                          );
                                          if (source == null || !ctx.mounted)
                                            return;
                                          try {
                                            final picked =
                                                await ImagePicker().pickImage(
                                              source: source,
                                              maxWidth: 1600,
                                              imageQuality: 82,
                                            );
                                            if (picked == null || !ctx.mounted)
                                              return;
                                            final directory =
                                                await getApplicationDocumentsDirectory();
                                            final receipts = Directory(
                                                '${directory.path}${Platform.pathSeparator}stock_receipts');
                                            await receipts.create(
                                                recursive: true);
                                            final saved =
                                                await File(picked.path).copy(
                                              '${receipts.path}${Platform.pathSeparator}${DateTime.now().microsecondsSinceEpoch}.jpg',
                                            );
                                            if (ctx.mounted)
                                              set(() => receiptPhotoPath =
                                                  saved.path);
                                          } catch (_) {
                                            if (ctx.mounted) {
                                              ScaffoldMessenger.of(ctx)
                                                  .showSnackBar(
                                                const SnackBar(
                                                    content: Text(
                                                        'Impossible d’ajouter cette photo.')),
                                              );
                                            }
                                          }
                                        },
                                        icon: const Icon(
                                            Icons.receipt_long_outlined),
                                        label: Text(receiptPhotoPath == null
                                            ? 'Ajouter un justificatif'
                                            : 'Changer la photo'),
                                      ),
                                    ),
                                    if (receiptPhotoPath != null)
                                      IconButton(
                                        tooltip: 'Supprimer la photo',
                                        onPressed: () =>
                                            set(() => receiptPhotoPath = null),
                                        icon: const Icon(Icons.close),
                                      ),
                                  ]),
                                  if (receiptPhotoPath != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.file(
                                            File(receiptPhotoPath!),
                                            height: 110,
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                                  DropdownButtonFormField<String>(
                                      value: reason,
                                      decoration: const InputDecoration(
                                          labelText: 'Motif'),
                                      items: (type == 'entry'
                                              ? const [
                                                  'purchase',
                                                  'delivery',
                                                  'adjustment'
                                                ]
                                              : const [
                                                  'usage',
                                                  'waste',
                                                  'adjustment'
                                                ])
                                          .map((r) => DropdownMenuItem(
                                              value: r,
                                              child: Text(_reason(r))))
                                          .toList(),
                                      onChanged: (v) => set(() => reason = v!)),
                                  ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: const Icon(
                                          Icons.calendar_today_outlined),
                                      title: const Text('Date du mouvement'),
                                      subtitle: Text(_date(movementDate)),
                                      onTap: () async {
                                        final value = await showDatePicker(
                                            context: ctx,
                                            initialDate: movementDate,
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime.now());
                                        if (value != null)
                                          set(() => movementDate = value);
                                      }),
                                  if (type == 'entry')
                                    ListTile(
                                        contentPadding: EdgeInsets.zero,
                                        leading: const Icon(
                                            Icons.event_available_outlined),
                                        title: const Text(
                                            'Date de péremption (facultatif)'),
                                        subtitle: Text(expiryDate == null
                                            ? 'Aucune date indiquée'
                                            : _date(expiryDate!)),
                                        trailing: expiryDate == null
                                            ? null
                                            : IconButton(
                                                tooltip: 'Effacer la date',
                                                onPressed: () => set(
                                                    () => expiryDate = null),
                                                icon: const Icon(Icons.close)),
                                        onTap: () async {
                                          final value = await showDatePicker(
                                              context: ctx,
                                              initialDate:
                                                  expiryDate ?? DateTime.now(),
                                              firstDate: DateTime(2000),
                                              lastDate: DateTime(2100));
                                          if (value != null)
                                            set(() => expiryDate = value);
                                        }),
                                  TextField(
                                      controller: notes,
                                      decoration: const InputDecoration(
                                          labelText: 'Note (facultatif)'))
                                ]),
                          )),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Annuler')),
                        FilledButton(
                            onPressed: () async {
                              if (!key.currentState!.validate()) return;
                              final linkedCropId = selectedPlotId == null
                                  ? null
                                  : plots
                                      .firstWhere(
                                          (plot) => plot.id == selectedPlotId)
                                      .cropId;
                              final ok = await p.addMovement(
                                  productId: selected,
                                  type: type,
                                  amount: double.parse(
                                      amount.text.replaceAll(',', '.')),
                                  reason: reason,
                                  date: movementDate,
                                  expiryDate: expiryDate,
                                  plotId: selectedPlotId,
                                  cropId: linkedCropId == null ||
                                          linkedCropId.isEmpty
                                      ? null
                                      : linkedCropId,
                                  notes: notes.text.trim(),
                                  photoPath: receiptPhotoPath);
                              if (!ok) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'La sortie dépasse la quantité disponible.')));
                                return;
                              }
                              if (ctx.mounted) Navigator.pop(ctx);
                            },
                            child: const Text('Enregistrer'))
                      ]));
        });
    await dialogRoute?.completed;
    amount.dispose();
    notes.dispose();
  }
}

class _AlertGroup extends StatelessWidget {
  const _AlertGroup({
    required this.title,
    required this.icon,
    required this.children,
    required this.color,
  });

  final String title;
  final IconData icon;
  final List<_AlertLine> children;
  final Color color;

  @override
  Widget build(BuildContext context) => Card(
        color: const Color(0xFFFFFCF5),
        margin: const EdgeInsets.only(bottom: 10),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Text(title,
                    style:
                        TextStyle(color: color, fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      );
}

class _AlertLine extends StatelessWidget {
  const _AlertLine({required this.title, required this.detail});
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 13))),
          const SizedBox(width: 10),
          Flexible(
              child: Text(detail,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                      color: GreenovaColors.inkMuted, fontSize: 12))),
        ]),
      );
}

class _MovementHistory extends StatefulWidget {
  const _MovementHistory();

  @override
  State<_MovementHistory> createState() => _MovementHistoryState();
}

class _MovementHistoryState extends State<_MovementHistory> {
  String? _productId;
  String _kind = 'all';

  @override
  Widget build(BuildContext context) {
    final knownPlots = context.watch<PlotProvider>().plots;
    return Consumer<StockProvider>(
      builder: (context, provider, _) {
        final products = provider.products;
        if (_productId != null &&
            !products.any((product) => product.id == _productId)) {
          _productId = null;
        }
        final movements = provider.movements.where((movement) {
          final productMatches =
              _productId == null || movement.productId == _productId;
          final typeMatches = _kind == 'all' || movement.type == _kind;
          return productMatches && typeMatches;
        }).toList()
          ..sort((a, b) => b.date.compareTo(a.date));

        return ListView(padding: const EdgeInsets.all(16), children: [
          DropdownButtonFormField<String?>(
            value: _productId,
            decoration: const InputDecoration(
                labelText: 'Filtrer par produit',
                prefixIcon: Icon(Icons.inventory_2_outlined)),
            items: [
              const DropdownMenuItem<String?>(
                  value: null, child: Text('Tous les produits')),
              ...products.map((product) => DropdownMenuItem<String?>(
                  value: product.id, child: Text(product.name))),
            ],
            onChanged: (value) => setState(() => _productId = value),
          ),
          const SizedBox(height: 10),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'all', label: Text('Tout')),
              ButtonSegment(value: 'entry', label: Text('Entrées')),
              ButtonSegment(value: 'exit', label: Text('Sorties')),
            ],
            selected: {_kind},
            onSelectionChanged: (value) => setState(() => _kind = value.first),
          ),
          const SizedBox(height: 14),
          if (movements.isEmpty)
            Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  provider.movements.isEmpty
                      ? 'Les entrées et sorties de stock apparaîtront ici.'
                      : 'Aucun mouvement ne correspond à ces filtres.',
                  textAlign: TextAlign.center,
                )),
          ...movements.map((movement) {
            final product = products
                .where((item) => item.id == movement.productId)
                .firstOrNull;
            final plot = knownPlots
                .where((item) => item.id == movement.plotId)
                .firstOrNull;
            final amount = movement.quantity % 1 == 0
                ? movement.quantity.toStringAsFixed(0)
                : movement.quantity.toStringAsFixed(2);
            final details = [
              _MovementReason.label(movement.reason),
              StockHomeScreen._date(movement.date),
              if (movement.expiryDate != null)
                'Péremption : ${StockHomeScreen._date(movement.expiryDate!)}',
              if (movement.plotId != null)
                'Parcelle : ${plot?.name ?? 'introuvable'}',
              if (movement.notes.isNotEmpty) movement.notes,
            ];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(
                  movement.type == 'entry'
                      ? Icons.south_west
                      : Icons.north_east,
                  color: movement.type == 'entry'
                      ? GreenovaColors.leaf
                      : GreenovaColors.terracotta,
                ),
                title: Text(product?.name ?? 'Produit'),
                subtitle: Text(details.join(' · ')),
                isThreeLine: movement.photoPath != null,
                onTap: movement.photoPath == null
                    ? null
                    : () => showDialog<void>(
                          context: context,
                          builder: (dialogContext) => Dialog(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                      'Justificatif · ${product?.name ?? 'Produit'}'),
                                  const SizedBox(height: 10),
                                  Image.file(File(movement.photoPath!),
                                      fit: BoxFit.contain),
                                ],
                              ),
                            ),
                          ),
                        ),
                trailing: Text(
                  '${movement.type == 'entry' ? '+' : '−'}$amount ${product?.unit ?? ''}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            );
          }),
          const SizedBox(height: 70),
        ]);
      },
    );
  }
}

class _MovementReason {
  static String label(String reason) =>
      {
        'purchase': 'Achat',
        'delivery': 'Réception',
        'usage': 'Utilisation',
        'waste': 'Perte',
        'adjustment': 'Ajustement',
      }[reason] ??
      reason;
}
