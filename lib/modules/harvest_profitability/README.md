# 🌾 Module 4: Harvest & Profitability (Récoltes et rentabilité)

**Membre responsable:** Membre 4  
**Fonctionnalité matérielle principale:** Caméra (photos de factures)

## Responsabilités

- Enregistrer une récolte (date, culture, parcelle, quantité)
- Enregistrer les recettes de ventes
- Enregistrer les dépenses (semences, engrais, traitements, main-d'œuvre, frais)
- Calculer le rendement estimé par hectare
- Calculer le bénéfice estimé
- Consulter l'historique des récoltes
- Comparer les résultats de différentes saisons

## Structure du module

```
harvest_profitability/
├── models/
│   ├── harvest_model.dart
│   ├── revenue_model.dart
│   ├── expense_model.dart
│   ├── profitability_model.dart
│   └── season_model.dart
├── services/
│   ├── harvest_service.dart
│   ├── profitability_calculator.dart
│   ├── ocr_service.dart
│   └── harvest_repository.dart
├── repositories/
│   └── harvest_repository.dart
├── providers/
│   ├── harvest_provider.dart
│   ├── profitability_provider.dart
│   └── season_provider.dart
├── screens/
│   ├── harvest_list_screen.dart
│   ├── harvest_form_screen.dart
│   ├── revenue_expense_screen.dart
│   ├── profitability_dashboard_screen.dart
│   ├── season_comparison_screen.dart
│   └── receipt_capture_screen.dart
├── widgets/
│   ├── harvest_card.dart
│   ├── revenue_card.dart
│   ├── expense_card.dart
│   ├── profitability_chart.dart
│   └── season_comparison_chart.dart
└── harvest_profitability_module.dart
```

## Modèles de données

### Harvest
- `id`: UUID
- `plotId`: Parcelle
- `cropId`: Culture
- `date`: Date de récolte
- `quantity`: Quantité récoltée
- `unit`: Unité (kg, tonnes, etc.)
- `notes`: Notes

### Revenue
- `id`: UUID
- `harvestId`: Récolte associée
- `date`: Date de vente
- `amount`: Montant reçu
- `currency`: Devise
- `buyer`: Acheteur
- `receiptPhoto`: Photo du reçu
- `notes`: Notes

### Expense
- `id`: UUID
- `harvestId`: Récolte associée
- `type`: Type (seeds, fertilizer, treatment, labor, other)
- `date`: Date de dépense
- `amount`: Montant
- `currency`: Devise
- `description`: Description
- `receiptPhoto`: Photo du reçu
- `notes`: Notes

### Profitability
- `id`: UUID
- `harvestId`: Récolte associée
- `totalRevenue`: Revenu total
- `totalExpense`: Dépense totale
- `netProfit`: Bénéfice net
- `yieldPerHectare`: Rendement par hectare
- `profitMargin`: Marge bénéficiaire (%)
- `roi`: Retour sur investissement (%)

## Services principaux

### HarvestService
- CRUD pour récoltes
- Associer revenus et dépenses
- Gérer les dates

### ProfitabilityCalculator
- Calculer rendement par hectare
- Calculer bénéfice net
- Calculer marge bénéficiaire
- Comparer saisons

### OCRService
- Reconnaître texte sur photos (optionnel)
- Extraire montants des reçus (optionnel)

### HarvestRepository
- Accès aux données récoltes
- Requêtes par culture, parcelle, saison

## Intégrations

- **Database (Drift)**: Stockage récoltes, revenus, dépenses
- **Camera**: Capture de reçus
- **Shared Models**: Plot, Crop
- **Charts**: Affichage de graphiques de rentabilité
