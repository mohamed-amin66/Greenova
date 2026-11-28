// Template de Modèles - Module 4: Récoltes et rentabilité

import 'package:uuid/uuid.dart';

class Harvest {
  final String id;
  final String plotId;
  final String cropId;
  final DateTime date;
  final double quantity;
  final String unit; // kg, tonnes, etc.
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Harvest({
    required this.id,
    required this.plotId,
    required this.cropId,
    required this.date,
    required this.quantity,
    required this.unit,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Harvest.empty() {
    final now = DateTime.now();
    return Harvest(
      id: const Uuid().v4(),
      plotId: '',
      cropId: '',
      date: now,
      quantity: 0,
      unit: 'kg',
      notes: '',
      createdAt: now,
      updatedAt: now,
    );
  }

  Harvest copyWith({
    String? id,
    String? plotId,
    String? cropId,
    DateTime? date,
    double? quantity,
    String? unit,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Harvest(
      id: id ?? this.id,
      plotId: plotId ?? this.plotId,
      cropId: cropId ?? this.cropId,
      date: date ?? this.date,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class Revenue {
  final String id;
  final String harvestId;
  final DateTime date;
  final double amount;
  final String currency;
  final String? buyer;
  final String? receiptPhoto;
  final String notes;
  final DateTime createdAt;

  Revenue({
    required this.id,
    required this.harvestId,
    required this.date,
    required this.amount,
    required this.currency,
    this.buyer,
    this.receiptPhoto,
    required this.notes,
    required this.createdAt,
  });

  factory Revenue.empty() {
    return Revenue(
      id: const Uuid().v4(),
      harvestId: '',
      date: DateTime.now(),
      amount: 0,
      currency: 'EUR',
      notes: '',
      createdAt: DateTime.now(),
    );
  }
}

class Expense {
  final String id;
  final String harvestId;
  final String type; // seeds, fertilizer, treatment, labor, other
  final DateTime date;
  final double amount;
  final String currency;
  final String description;
  final String? receiptPhoto;
  final String notes;
  final DateTime createdAt;

  Expense({
    required this.id,
    required this.harvestId,
    required this.type,
    required this.date,
    required this.amount,
    required this.currency,
    required this.description,
    this.receiptPhoto,
    required this.notes,
    required this.createdAt,
  });

  factory Expense.empty() {
    return Expense(
      id: const Uuid().v4(),
      harvestId: '',
      type: 'other',
      date: DateTime.now(),
      amount: 0,
      currency: 'EUR',
      description: '',
      notes: '',
      createdAt: DateTime.now(),
    );
  }
}

class Profitability {
  final String id;
  final String harvestId;
  final double totalRevenue;
  final double totalExpense;
  final double netProfit;
  final double yieldPerHectare;
  final double profitMargin;
  final double roi;
  final DateTime calculatedAt;

  Profitability({
    required this.id,
    required this.harvestId,
    required this.totalRevenue,
    required this.totalExpense,
    required this.netProfit,
    required this.yieldPerHectare,
    required this.profitMargin,
    required this.roi,
    required this.calculatedAt,
  });

  factory Profitability.empty() {
    return Profitability(
      id: const Uuid().v4(),
      harvestId: '',
      totalRevenue: 0,
      totalExpense: 0,
      netProfit: 0,
      yieldPerHectare: 0,
      profitMargin: 0,
      roi: 0,
      calculatedAt: DateTime.now(),
    );
  }
}
