// Template de Modèles - Module 5: Stock agricole

import 'package:uuid/uuid.dart';

class Product {
  final String id;
  final String name;
  final String category; // seeds, fertilizer, treatment
  final String description;
  final String unit; // kg, litres, etc.
  final String? qrCode;
  final String? supplier;
  final String? batchNumber;
  final DateTime? purchaseDate;
  final DateTime? expiryDate;
  final double minStockLevel;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.unit,
    this.qrCode,
    this.supplier,
    this.batchNumber,
    this.purchaseDate,
    this.expiryDate,
    required this.minStockLevel,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.empty() {
    final now = DateTime.now();
    return Product(
      id: const Uuid().v4(),
      name: '',
      category: 'other',
      description: '',
      unit: 'kg',
      minStockLevel: 0,
      createdAt: now,
      updatedAt: now,
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? category,
    String? description,
    String? unit,
    String? qrCode,
    String? supplier,
    String? batchNumber,
    DateTime? purchaseDate,
    DateTime? expiryDate,
    double? minStockLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      unit: unit ?? this.unit,
      qrCode: qrCode ?? this.qrCode,
      supplier: supplier ?? this.supplier,
      batchNumber: batchNumber ?? this.batchNumber,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      expiryDate: expiryDate ?? this.expiryDate,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'category': category, 'description': description, 'unit': unit, 'qrCode': qrCode, 'supplier': supplier, 'batchNumber': batchNumber, 'purchaseDate': purchaseDate?.toIso8601String(), 'expiryDate': expiryDate?.toIso8601String(), 'minStockLevel': minStockLevel, 'createdAt': createdAt.toIso8601String(), 'updatedAt': updatedAt.toIso8601String()};
  factory Product.fromMap(Map<String, dynamic> m) => Product(id: m['id'] as String, name: m['name'] as String? ?? '', category: m['category'] as String? ?? 'other', description: m['description'] as String? ?? '', unit: m['unit'] as String? ?? 'kg', qrCode: m['qrCode'] as String?, supplier: m['supplier'] as String?, batchNumber: m['batchNumber'] as String?, purchaseDate: m['purchaseDate'] == null ? null : DateTime.tryParse(m['purchaseDate'] as String), expiryDate: m['expiryDate'] == null ? null : DateTime.tryParse(m['expiryDate'] as String), minStockLevel: (m['minStockLevel'] as num?)?.toDouble() ?? 0, createdAt: DateTime.tryParse(m['createdAt'] as String? ?? '') ?? DateTime.now(), updatedAt: DateTime.tryParse(m['updatedAt'] as String? ?? '') ?? DateTime.now());
}

class StockMovement {
  final String id;
  final String productId;
  final String type; // entry, exit
  final double quantity;
  final DateTime date;
  final String reason; // purchase, usage, waste, adjustment
  final String? plotId;
  final String? cropId;
  final String notes;
  final String? photoPath;
  final DateTime createdAt;

  StockMovement({
    required this.id,
    required this.productId,
    required this.type,
    required this.quantity,
    required this.date,
    required this.reason,
    this.plotId,
    this.cropId,
    required this.notes,
    this.photoPath,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {'id': id, 'productId': productId, 'type': type, 'quantity': quantity, 'date': date.toIso8601String(), 'reason': reason, 'plotId': plotId, 'cropId': cropId, 'notes': notes, 'photoPath': photoPath, 'createdAt': createdAt.toIso8601String()};
  factory StockMovement.fromMap(Map<String, dynamic> m) => StockMovement(id: m['id'] as String, productId: m['productId'] as String, type: m['type'] as String? ?? 'entry', quantity: (m['quantity'] as num?)?.toDouble() ?? 0, date: DateTime.tryParse(m['date'] as String? ?? '') ?? DateTime.now(), reason: m['reason'] as String? ?? 'adjustment', plotId: m['plotId'] as String?, cropId: m['cropId'] as String?, notes: m['notes'] as String? ?? '', photoPath: m['photoPath'] as String?, createdAt: DateTime.tryParse(m['createdAt'] as String? ?? '') ?? DateTime.now());

  factory StockMovement.empty() {
    return StockMovement(
      id: const Uuid().v4(),
      productId: '',
      type: 'entry',
      quantity: 0,
      date: DateTime.now(),
      reason: 'purchase',
      notes: '',
      createdAt: DateTime.now(),
    );
  }
}

class StockLevel {
  final String id;
  final String productId;
  final double currentQuantity;
  final double reserved;
  final double available;
  final DateTime lastUpdated;

  StockLevel({
    required this.id,
    required this.productId,
    required this.currentQuantity,
    required this.reserved,
    required this.available,
    required this.lastUpdated,
  });

  factory StockLevel.empty() {
    return StockLevel(
      id: const Uuid().v4(),
      productId: '',
      currentQuantity: 0,
      reserved: 0,
      available: 0,
      lastUpdated: DateTime.now(),
    );
  }
}

class StockAlert {
  final String id;
  final String productId;
  final String type; // low_stock, expiration_soon, expired
  final double triggerValue;
  final DateTime createdAt;
  final bool acknowledged;

  StockAlert({
    required this.id,
    required this.productId,
    required this.type,
    required this.triggerValue,
    required this.createdAt,
    required this.acknowledged,
  });

  factory StockAlert.empty() {
    return StockAlert(
      id: const Uuid().v4(),
      productId: '',
      type: 'low_stock',
      triggerValue: 0,
      createdAt: DateTime.now(),
      acknowledged: false,
    );
  }
}
