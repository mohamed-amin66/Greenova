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
