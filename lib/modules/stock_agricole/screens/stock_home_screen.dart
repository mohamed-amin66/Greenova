import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../models/stock_models.dart';
import '../providers/stock_provider.dart';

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
                Card(
                    color: const Color(0xFFFFF1E7),
                    child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                            '${p.lowStock.length} produit(s) sous le seuil minimum',
                            style: const TextStyle(
                                color: GreenovaColors.terracotta,
                                fontWeight: FontWeight.w600)))),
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
                        trailing: Column(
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
                        onTap: () => _productForm(context, product: x)));
              }),
              const SizedBox(height: 70),
            ]),
            ListView(padding: const EdgeInsets.all(16), children: [
              if (p.movements.isEmpty)
                const Padding(
                    padding: EdgeInsets.all(36),
                    child: Text(
                        'Les entrées et sorties de stock apparaîtront ici.',
                        textAlign: TextAlign.center)),
              ...p.movements.reversed.map((m) {
                final x =
                    p.products.where((e) => e.id == m.productId).firstOrNull;
                return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                        leading: Icon(
                            m.type == 'entry'
                                ? Icons.south_west
                                : Icons.north_east,
                            color: m.type == 'entry'
                                ? GreenovaColors.leaf
                                : GreenovaColors.terracotta),
                        title: Text(x?.name ?? 'Produit'),
                        subtitle: Text(
                            '${_reason(m.reason)} · ${_date(m.date)}${m.notes.isEmpty ? '' : '\n${m.notes}'}'),
                        isThreeLine: m.notes.isNotEmpty,
                        trailing: Text(
                            '${m.type == 'entry' ? '+' : '−'}${m.quantity} ${x?.unit ?? ''}',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold))));
              }),
              const SizedBox(height: 70)
            ])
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
        'usage': 'Utilisation',
        'waste': 'Perte',
        'adjustment': 'Ajustement'
      }[r] ??
      r;
  static String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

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
    await showDialog(
        context: context,
        builder: (ctx) => StatefulBuilder(
            builder: (ctx, set) => AlertDialog(
                  title: Text(product == null
                      ? 'Nouveau produit'
                      : 'Modifier le produit'),
                  content: Form(
                      key: form,
                      child: SingleChildScrollView(
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                        TextFormField(
                            controller: name,
                            autofocus: true,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                                labelText: 'Nom du produit'),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Indiquez un nom'
                                : null),
                        DropdownButtonFormField<String>(
                            value: category,
                            decoration:
                                const InputDecoration(labelText: 'Catégorie'),
                            items: const [
                              DropdownMenuItem(
                                  value: 'seeds', child: Text('Semences')),
                              DropdownMenuItem(
                                  value: 'fertilizer', child: Text('Engrais')),
                              DropdownMenuItem(
                                  value: 'treatment',
                                  child: Text('Traitement')),
                              DropdownMenuItem(
                                  value: 'other', child: Text('Autre'))
                            ],
                            onChanged: (v) => set(() => category = v!)),
                        TextFormField(
                            controller: description,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                                labelText: 'Description (facultatif)')),
                        TextFormField(
                            controller: unit,
                            textCapitalization: TextCapitalization.none,
                            decoration: const InputDecoration(
                                labelText: 'Unité', hintText: 'kg, L, sacs…'),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Indiquez une unité'
                                : null),
                        TextFormField(
                            controller: threshold,
                            keyboardType: const TextInputType.numberWithOptions(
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
                            textCapitalization: TextCapitalization.sentences,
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
                )));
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
    var selected = p.products.first.id;
    var type = 'entry';
    var reason = 'purchase';
    final amount = TextEditingController();
    final notes = TextEditingController();
    final key = GlobalKey<FormState>();
    await showDialog(
        context: context,
        builder: (ctx) => StatefulBuilder(
            builder: (ctx, set) => AlertDialog(
                    title: const Text('Mouvement de stock'),
                    content: Form(
                        key: key,
                        child:
                            Column(mainAxisSize: MainAxisSize.min, children: [
                          DropdownButtonFormField(
                              value: selected,
                              decoration:
                                  const InputDecoration(labelText: 'Produit'),
                              items: p.products
                                  .map((x) => DropdownMenuItem(
                                      value: x.id, child: Text(x.name)))
                                  .toList(),
                              onChanged: (v) => set(() => selected = v!)),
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
                                    reason =
                                        type == 'entry' ? 'purchase' : 'usage';
                                  })),
                          TextFormField(
                              controller: amount,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              decoration: InputDecoration(
                                  labelText:
                                      'Quantité (${p.products.firstWhere((x) => x.id == selected).unit})'),
                              validator: (v) => (double.tryParse(
                                              (v ?? '').replaceAll(',', '.')) ??
                                          0) <=
                                      0
                                  ? 'Quantité invalide'
                                  : null),
                          DropdownButtonFormField(
                              value: reason,
                              decoration:
                                  const InputDecoration(labelText: 'Motif'),
                              items: (type == 'entry'
                                      ? const ['purchase', 'adjustment']
                                      : const ['usage', 'waste', 'adjustment'])
                                  .map((r) => DropdownMenuItem(
                                      value: r, child: Text(_reason(r))))
                                  .toList(),
                              onChanged: (v) => set(() => reason = v!)),
                          TextField(
                              controller: notes,
                              decoration: const InputDecoration(
                                  labelText: 'Note (facultatif)'))
                        ])),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Annuler')),
                      FilledButton(
                          onPressed: () async {
                            if (!key.currentState!.validate()) return;
                            final ok = await p.addMovement(
                                productId: selected,
                                type: type,
                                amount: double.parse(
                                    amount.text.replaceAll(',', '.')),
                                reason: reason,
                                notes: notes.text.trim());
                            if (!ok) {
                              ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(
                                  content: Text(
                                      'La sortie dépasse la quantité disponible.')));
                              return;
                            }
                            if (ctx.mounted) Navigator.pop(ctx);
                          },
                          child: const Text('Enregistrer'))
                    ])));
    amount.dispose();
    notes.dispose();
  }
}
