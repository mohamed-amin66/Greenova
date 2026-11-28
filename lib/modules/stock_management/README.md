# 📦 Module 5: Stock Management (Gestion du stock agricole)

**Membre responsable:** Membre 5  
**Fonctionnalité matérielle principale:** Caméra + Scanner QR/Code-barres

## Responsabilités

- Enregistrer semences, engrais et produits de traitement
- Ajouter et modifier les fiches des produits
- Enregistrer les entrées et sorties de stock
- Suivre les quantités disponibles
- Enregistrer les dates de péremption
- Déclencher des alertes pour stock faible ou date proche
- Associer les produits utilisés aux cultures/parcelles
- Consulter l'historique des mouvements

## Structure du module

```
stock_management/
├── models/
│   ├── product_model.dart
│   ├── stock_movement_model.dart
│   ├── stock_alert_model.dart
│   ├── stock_level_model.dart
│   └── product_category_model.dart
├── services/
│   ├── qr_scanner_service.dart
│   ├── stock_service.dart
│   ├── alert_service.dart
│   ├── stock_calculator.dart
│   └── stock_repository.dart
├── repositories/
│   └── stock_repository.dart
├── providers/
│   ├── stock_provider.dart
│   ├── product_provider.dart
│   └── alert_provider.dart
├── screens/
│   ├── stock_dashboard_screen.dart
│   ├── product_list_screen.dart
│   ├── product_form_screen.dart
│   ├── stock_movement_screen.dart
│   ├── qr_scanner_screen.dart
│   ├── alerts_screen.dart
│   └── stock_history_screen.dart
├── widgets/
│   ├── product_card.dart
│   ├── stock_level_indicator.dart
│   ├── movement_card.dart
│   ├── alert_badge.dart
│   └── qr_code_scanner_widget.dart
└── stock_management_module.dart
```

## Modèles de données

### Product
- `id`: UUID
- `name`: Nom du produit
- `category`: Catégorie (seeds, fertilizer, treatment)
- `description`: Description
- `unit`: Unité (kg, litres, etc.)
- `qrCode`: Code QR/code-barres
- `supplier`: Fournisseur
- `batchNumber`: Numéro de lot
- `purchaseDate`: Date d'achat
- `expiryDate`: Date d'expiration
- `minStockLevel`: Niveau minimum d'alerte
- `createdAt`: Date de création

### StockMovement
- `id`: UUID
- `productId`: Produit
- `type`: Type (entry, exit)
- `quantity`: Quantité
- `date`: Date du mouvement
- `reason`: Raison (purchase, usage, waste, adjustment)
- `plotId`: Parcelle associée (si applicable)
- `cropId`: Culture associée (si applicable)
- `notes`: Notes
- `photoPath`: Photo (optionnel)

### StockLevel
- `id`: UUID
- `productId`: Produit
- `currentQuantity`: Quantité actuelle
- `reserved`: Quantité réservée
- `available`: Quantité disponible
- `lastUpdated`: Dernière mise à jour

### StockAlert
- `id`: UUID
- `productId`: Produit
- `type`: Type (low_stock, expiration_soon, expired)
- `triggerValue`: Valeur déclencheur
- `createdAt`: Date de création
- `acknowledged`: Reconnu

## Services principaux

### QRScannerService
- Scanner QR/code-barres
- Reconnaître produits
- Enregistrer mouvements automatiquement

### StockService
- CRUD pour produits
- Enregistrer mouvements
- Mettre à jour niveaux

### AlertService
- Déclencher alertes
- Vérifier dates d'expiration
- Vérifier niveaux minimums
- Envoyer notifications locales

### StockCalculator
- Calculer stock disponible
- Projeter stock futur
- Calculer consommation moyenne

### StockRepository
- Accès aux données stock
- Requêtes par produit, catégorie, parcelle

## Intégrations

- **Database (Drift)**: Stockage produits et mouvements
- **Camera**: Capture de codes QR
- **Notifications**: Alertes stock faible/expiration
- **Shared Models**: Plot, Crop
