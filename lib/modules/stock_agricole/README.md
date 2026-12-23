# Module 5 — Stock agricole

Le module suit les produits agricoles, les entrées et sorties et le niveau disponible. Chaque produit possède une quantité totale calculée à partir des mouvements enregistrés.

## Fonctionnalités

- Créer et modifier une fiche produit : nom, catégorie, description, unité, seuil bas et fournisseur.
- Enregistrer une entrée (achat/réception/ajustement) ou une sortie (utilisation/perte/ajustement), avec sa date et une note facultative.
- Ajouter une date de péremption à une entrée quand elle est connue.
- Rejeter une sortie supérieure au stock disponible.
- Consulter l'historique des mouvements, filtré par produit et par entrées/sorties, ainsi que les alertes de stock bas et de péremption.
- Fonctionner hors ligne avec le stockage local JSON commun.

## Données

`Product` décrit un article et son seuil d'alerte. `StockMovement` conserve chaque variation : le niveau courant est calculé à partir de l'historique des entrées et sorties. Les données sont enregistrées dans `greenova_stock.json` par `LocalJsonStore`.

## Limites actuelles

Les quantités expirant encore en stock sont estimées en consommant les entrées les plus anciennes en premier. Cette approximation ne sait pas quelle entrée a réellement été utilisée. Le scan QR/code-barres et les photos de justificatifs restent à intégrer. Le QR prévu identifiera un produit et ouvrira sa fiche de stock, sans prétendre représenter le contenu d'une boîte précise. Les associations parcelle/culture sont prévues dans le modèle de mouvement mais les choix ne sont pas encore branchés à des données de parcelles partagées.
