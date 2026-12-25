import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/stock_agricole/models/stock_models.dart';
import 'package:greenova/modules/stock_agricole/services/product_qr_service.dart';

void main() {
  final product = Product(
    id: 'product-42',
    name: 'Graines de tomate',
    category: 'seeds',
    description: '',
    unit: 'kg',
    minStockLevel: 1,
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );

  test('QR payload contains only the stable product identifier', () {
    final payload = ProductQrService.payloadFor(product);

    expect(payload, 'greenova:product:product-42');
    expect(ProductQrService.productIdFrom(payload), product.id);
    expect(ProductQrService.productIdFrom('https://example.com/product-42'),
        isNull);
    expect(ProductQrService.productIdFrom('greenova:product:'), isNull);
  });

  testWidgets('creates a printable PDF label', (tester) async {
    final bytes =
        await tester.runAsync(() => ProductQrService.createLabelPdf(product));

    expect(bytes, isNotNull);
    if (bytes == null) return;
    expect(bytes, isNotEmpty);
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
