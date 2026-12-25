import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/theme/app_theme.dart';
import '../models/stock_models.dart';
import '../services/product_qr_service.dart';

class ProductQrLabelDialog extends StatelessWidget {
  const ProductQrLabelDialog({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Étiquette QR du produit'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(product.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            QrImageView(
              data: ProductQrService.payloadFor(product),
              version: QrVersions.auto,
              size: 220,
              backgroundColor: Colors.white,
              semanticsLabel: 'QR Greenova pour ${product.name}',
            ),
            const SizedBox(height: 8),
            const Text(
              'Le code identifie le produit. Le stock actuel s’affichera après le scan dans Greenova.',
              textAlign: TextAlign.center,
              style: TextStyle(color: GreenovaColors.inkMuted, fontSize: 13),
            ),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer')),
          OutlinedButton.icon(
            onPressed: () => _share(context),
            icon: const Icon(Icons.ios_share_rounded),
            label: const Text('Exporter PDF'),
          ),
          FilledButton.icon(
            onPressed: () => _print(context),
            icon: const Icon(Icons.print_outlined),
            label: const Text('Imprimer'),
          ),
        ],
      );

  Future<void> _share(BuildContext context) async {
    try {
      final bytes = await ProductQrService.createLabelPdf(product);
      await Printing.sharePdf(
          bytes: bytes, filename: 'greenova-produit-${product.id}.pdf');
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible de créer le PDF.')));
    }
  }

  Future<void> _print(BuildContext context) async {
    try {
      final bytes = await ProductQrService.createLabelPdf(product);
      await Printing.layoutPdf(
        name: 'greenova-produit-${product.id}.pdf',
        onLayout: (PdfPageFormat format) async => bytes,
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible de lancer l’impression.')));
    }
  }
}
