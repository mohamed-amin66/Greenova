import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:qr_flutter/qr_flutter.dart';

import '../models/stock_models.dart';

/// Product-level QR codes resolve to the current local stock record.
class ProductQrService {
  ProductQrService._();

  static const payloadPrefix = 'greenova:product:';

  static String payloadFor(Product product) => '$payloadPrefix${product.id}';

  static String? productIdFrom(String payload) {
    if (!payload.startsWith(payloadPrefix)) return null;
    final id = payload.substring(payloadPrefix.length).trim();
    return id.isEmpty ? null : id;
  }

  static Future<Uint8List> createLabelPdf(Product product) async {
    final qrData = await QrPainter(
      data: payloadFor(product),
      version: QrVersions.auto,
      gapless: true,
    ).toImageData(640);
    if (qrData == null) throw StateError('Impossible de générer le QR code.');

    final fontData =
        await rootBundle.load('assets/fonts/DMSerifDisplay-Regular.ttf');
    final labelFont = pw.Font.ttf(fontData);
    final document = pw.Document(title: 'Etiquette Greenova - ${product.name}');
    document.addPage(pw.Page(
      pageFormat: PdfPageFormat.a6,
      margin: const pw.EdgeInsets.all(18),
      build: (context) => pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey600, width: 1),
          borderRadius: pw.BorderRadius.circular(10),
        ),
        padding: const pw.EdgeInsets.all(18),
        child: pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Text('GREENOVA',
                style: pw.TextStyle(
                    font: labelFont,
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    letterSpacing: 2,
                    color: PdfColors.green900)),
            pw.Text(product.name,
                textAlign: pw.TextAlign.center,
                maxLines: 2,
                style: pw.TextStyle(
                    font: labelFont,
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold)),
            pw.Text(_category(product.category),
                style: pw.TextStyle(font: labelFont, fontSize: 11)),
            pw.Image(
              pw.MemoryImage(qrData.buffer.asUint8List()),
              width: 190,
              height: 190,
            ),
            pw.Text('Scannez dans Greenova pour consulter le stock enregistré.',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(font: labelFont, fontSize: 10)),
          ],
        ),
      ),
    ));
    return document.save();
  }

  static String _category(String category) =>
      {
        'seeds': 'Semences',
        'fertilizer': 'Engrais',
        'treatment': 'Traitement',
        'other': 'Autre',
      }[category] ??
      category;
}
