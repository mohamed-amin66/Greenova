import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/theme/app_theme.dart';
import '../services/product_qr_service.dart';

class ProductQrScannerScreen extends StatefulWidget {
  const ProductQrScannerScreen({super.key});

  @override
  State<ProductQrScannerScreen> createState() => _ProductQrScannerScreenState();
}

class _ProductQrScannerScreenState extends State<ProductQrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );
  bool _handled = false;
  bool _invalidShown = false;

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled) return;
    for (final barcode in capture.barcodes) {
      final rawValue = barcode.rawValue;
      if (rawValue == null) continue;
      final productId = ProductQrService.productIdFrom(rawValue);
      if (productId == null) {
        if (!_invalidShown && mounted) {
          _invalidShown = true;
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content:
                  Text('Ce QR code ne correspond pas à un produit Greenova.')));
        }
        continue;
      }

      _handled = true;
      await _controller.stop();
      if (mounted) Navigator.of(context).pop(productId);
      return;
    }
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Scanner un produit')),
        body: Stack(children: [
          Positioned.fill(
            child: MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
              errorBuilder: (context, error) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Caméra indisponible ou autorisation refusée. Vérifiez l’accès à la caméra dans les réglages du téléphone.',
                    textAlign: TextAlign.center,
                    style: AppTheme.display(18),
                  ),
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Center(
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: GreenovaColors.wheat, width: 3),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 34,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: GreenovaColors.forestDeep.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Placez le QR du produit dans le cadre.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ]),
      );
}
