# Guide Power BI - Projet Ventes Cameroun

## 📊 Introduction

Ce guide vous explique étape par étape comment créer un tableau de bord Power BI professionnel avec vos données de ventes.

---

## Étape 1: Installation de Power BI Desktop

### 1.1 Téléchargement
1. Rendez-vous sur: https://powerbi.microsoft.com/fr-fr/desktop/
2. Cliquez sur **"Télécharger gratuitement"**
3. Choisissez **"Power BI Desktop"**
4. Installez le logiciel en suivant les instructions

### 1.2 Vérification
- Ouvrez Power BI Desktop
- Vous devriez voir l'écran d'accueil avec des modèles

---

## Étape 2: Importation des Données

### 2.1 Ouvrir Power BI Desktop
1. Lancez Power BI Desktop
2. Cliquez sur **"Obtenir les données"** (Get Data)

### 2.2 Choisir le Type de Fichier
1. Sélectionnez **"Excel"** dans la liste
2. Cliquez sur **"Connecter"**
3. Naviguez vers: `powerbi/donnees_powerbi.xlsx`
4. Cliquez sur **"Ouvrir"**

### 2.3 Sélectionner les Tables
1. Une fenêtre "Navigateur" s'ouvre
2. Cochez les feuilles suivantes:
   - ✅ **Table_Faits** (données principales)
   - ✅ **Dim_Temps** (dimension temporelle)
   - ✅ **Dim_Client** (informations clients)
   - ✅ **Dim_Produit** (informations produits)
3. Cliquez sur **"Charger"** (Load)

### 2.4 Vérifier l'Importation
- Dans le volet droit "Champs", vous devriez voir vos 4 tables
- Cliquez sur les flèches pour voir les colonnes

---

## Étape 3: Créer les Relations (Modèle de Données)

### 3.1 Ouvrir la Vue de Modèle
1. Cliquez sur l'icône **"Modèle"** (Model) en bas à gauche
2. Vous voyez vos tables sous forme de boîtes

### 3.2 Créer les Relations

#### Relation 1: Table_Faits → Dim_Temps
1. Cliquez sur **Date_Vente** dans Table_Faits
2. Glissez vers **Date_Vente** dans Dim_Temps
3. Une ligne apparaît = relation créée!

#### Relation 2: Table_Faits → Dim_Client
1. Cliquez sur **ID_Client** dans Table_Faits
2. Glissez vers **ID_Client** dans Dim_Client

#### Relation 3: Table_Faits → Dim_Produit
1. Cliquez sur **ID_Produit** dans Table_Faits
2. Glissez vers **ID_Produit** dans Dim_Produit

### 3.3 Vérifier les Relations
- Vous devriez avoir 3 lignes connectant vos tables
- Table_Faits est au centre (table des faits)
- Les dimensions entourent la table des faits

---

## Étape 4: Créer les Mesures DAX (KPIs)

### 4.1 Ouvrir le Volet de Mesures
1. Cliquez sur **Table_Faits** dans le volet Champs
2. Cliquez sur **"Tableau"** (Table tools) dans le ruban
3. Cliquez sur **"Nouvelle mesure"** (New measure)

### 4.2 Créer les Mesures Principales

#### Mesure 1: Chiffre d'Affaires Total
```dax
CA Total = SUM(Table_Faits[Montant_Final])
```

#### Mesure 2: Nombre de Ventes
```dax
Nombre de Ventes = COUNTROWS(Table_Faits)
```

#### Mesure 3: Panier Moyen
```dax
Panier Moyen = AVERAGE(Table_Faits[Montant_Final])
```

#### Mesure 4: Quantité Vendue
```dax
Quantité Vendue = SUM(Table_Faits[Quantité])
```

#### Mesure 5: Nombre de Clients Uniques
```dax
Clients Uniques = DISTINCTCOUNT(Table_Faits[ID_Client])
```

#### Mesure 6: Marge Totale
```dax
Marge Totale = SUMX(Table_Faits, Table_Faits[Quantité] * (RELATED(Dim_Produit[Prix_Unitaire]) - RELATED(Dim_Produit[Coût_Unitaire])))
```

#### Mesure 7: CA Année Précédente
```dax
CA Année Précédente = CALCULATE([CA Total], SAMEPERIODLASTYEAR(Dim_Temps[Date_Vente]))
```

#### Mesure 8: Évolution %
```dax
Évolution % = DIVIDE([CA Total] - [CA Année Précédente], [CA Année Précédente], 0)
```

---

## Étape 5: Créer les Visualisations

### 5.1 Passer en Vue Rapport
1. Cliquez sur l'icône **"Rapport"** (Report) en bas

### 5.2 Créer les KPI Cards (En-tête)

#### KPI 1: CA Total
1. Dans le volet Visualisations, cliquez sur **"Carte"** (Card)
2. Dans Champs, cochez **CA Total**
3. Dans Format → Titre: "Chiffre d'Affaires"
4. Dans Format → Appel de données: Couleur = vert

#### KPI 2: Nombre de Ventes
1. Ajoutez une autre carte
2. Cochez **Nombre de Ventes**
3. Titre: "Nombre de Ventes"

#### KPI 3: Panier Moyen
1. Ajoutez une carte
2. Cochez **Panier Moyen**
3. Titre: "Panier Moyen"

#### KPI 4: Clients Uniques
1. Ajoutez une carte
2. Cochez **Clients Uniques**
3. Titre: "Clients Uniques"

### 5.3 Graphique 1: Évolution du CA (Courbe)
1. Cliquez sur **"Graphique en courbes"** (Line chart)
2. Axe X: **Dim_Temps[Annee_Mois]**
3. Valeurs Y: **CA Total**
4. Titre: "Évolution du Chiffre d'Affaires"
5. Format: Couleur de ligne = bleu foncé

### 5.4 Graphique 2: Répartition par Catégorie (Camembert)
1. Cliquez sur **"Graphique en camembert"** (Pie chart)
2. Légende: **Dim_Produit[Catégorie]**
3. Valeurs: **CA Total**
4. Titre: "Répartition par Catégorie"

### 5.5 Graphique 3: CA par Région (Barres)
1. Cliquez sur **"Graphique à barres groupées"** (Stacked bar chart)
2. Axe Y: **Dim_Client[Région]**
3. Valeurs X: **CA Total**
4. Titre: "Chiffre d'Affaires par Région"

### 5.6 Graphique 4: Top 10 Produits
1. Cliquez sur **"Graphique à barres"**
2. Axe Y: **Dim_Produit[Nom_Produit]**
3. Valeurs X: **CA Total**
4. Filtre: Top N → 10 premiers
5. Titre: "Top 10 Produits"

### 5.7 Graphique 5: Modes de Paiement
1. Cliquez sur **"Anneau"** (Donut chart)
2. Légende: **Table_Faits[Mode_Paiement]**
3. Valeurs: **Nombre de Ventes**
4. Titre: "Modes de Paiement"

### 5.8 Tableau: Détails des Ventes
1. Cliquez sur **"Table"** (Table)
2. Ajoutez les champs:
   - Date_Vente
   - Nom_Client
   - Nom_Produit
   - Quantité
   - Montant_Final
3. Titre: "Détails des Ventes"

---

## Étape 6: Ajouter des Filtres (Slicers)

### 6.1 Filtre par Année
1. Cliquez sur **"Segmentation de données"** (Slicer)
2. Champ: **Dim_Temps[Annee]**
3. Style: Liste verticale

### 6.2 Filtre par Région
1. Ajoutez un autre slicer
2. Champ: **Dim_Client[Région]**
3. Style: Boutons

### 6.3 Filtre par Catégorie
1. Ajoutez un slicer
2. Champ: **Dim_Produit[Catégorie]**
3. Style: Liste déroulante

---

## Étape 7: Mise en Page et Design

### 7.1 Disposition Recommandée
```
┌─────────────────────────────────────────────────────────────┐
│  [CA Total]  [Nbre Ventes]  [Panier Moyen]  [Clients]      │
├──────────────────┬──────────────────┬───────────────────────┤
│                  │                  │                       │
│  Évolution CA    │   Camembert      │   Barres Régions      │
│  (Courbe)        │   Catégories     │                       │
│                  │                  │                       │
├──────────────────┴──────────────────┴───────────────────────┤
│                                                             │
│  [Filtres: Année] [Région] [Catégorie]                     │
├─────────────────────────────────────────────────────────────┤
│  Top 10 Produits (Barres)                                   │
├─────────────────────────────────────────────────────────────┤
│  Tableau des Ventes                                         │
└─────────────────────────────────────────────────────────────┘
```

### 7.2 Appliquer un Thème
1. Cliquez sur **"Vue"** (View) → **"Thèmes"**
2. Choisissez un thème professionnel (ex: "City Park")

### 7.3 Ajuster les Tailles
- KPI Cards: Largeur = 200px, Hauteur = 100px
- Graphiques: Largeur = 400px, Hauteur = 300px
- Tableau: Largeur = pleine page

---

## Étape 8: Ajouter des Fonctionnalités Avancées

### 8.1 Info-bulles (Tooltips)
1. Sélectionnez un graphique
2. Format → Info-bulles
3. Activez "Info-bulle de rapport"
4. Créez une page dédiée aux info-bulles

### 8.2 Navigation entre Pages
1. Créez plusieurs pages:
   - Page 1: Vue d'ensemble
   - Page 2: Analyse Clients
   - Page 3: Analyse Produits
2. Ajoutez des boutons de navigation

### 8.3 Signets (Bookmarks)
1. Affichage → Signets
2. Créez des signets pour différentes vues
3. Ajoutez des boutons pour basculer entre vues

---

## Étape 9: Publier sur Power BI Service

### 9.1 Créer un Compte
1. Allez sur: https://app.powerbi.com
2. Créez un compte gratuit avec votre email

### 9.2 Publier le Rapport
1. Dans Power BI Desktop: **Accueil** → **Publier**
2. Connectez-vous avec votre compte
3. Choisissez un espace de travail
4. Cliquez sur **Sélectionner**

### 9.3 Partager le Rapport
1. Dans Power BI Service, ouvrez votre rapport
2. Cliquez sur **Partager**
3. Entrez les emails des destinataires

---

## Étape 10: Rafraîchissement Automatique des Données

### 10.1 Configurer la Gateway
1. Téléchargez: Power BI Gateway
2. Installez sur un ordinateur toujours allumé
3. Connectez-vous avec votre compte

### 10.2 Programmer le Rafraîchissement
1. Dans Power BI Service, cliquez sur votre dataset
2. Paramètres → Planification du rafraîchissement
3. Activez et définissez la fréquence (ex: quotidien à 8h)

---

## 🎯 Conseils pour un Bon Dashboard

### DO's ✅
- Gardez-le simple et lisible
- Utilisez des couleurs cohérentes
- Mettez les KPIs les plus importants en haut
- Ajoutez des filtres pour l'interactivité
- Testez avec des utilisateurs

### DON'Ts ❌
- Ne surchargez pas de graphiques
- Évitez les couleurs trop vives
- Ne mettez pas trop de texte
- Évitez les graphiques 3D (difficiles à lire)

---

## 📚 Ressources Complémentaires

- Documentation Microsoft: https://docs.microsoft.com/fr-fr/power-bi/
- Communauté Power BI: https://community.powerbi.com/
- Tutoriels YouTube: Recherchez "Power BI tutorial français"

---

## ❓ Dépannage

### Problème: Les données ne s'affichent pas
**Solution**: Vérifiez les relations dans la vue Modèle

### Problème: Les filtres ne fonctionnent pas
**Solution**: Assurez-vous que les relations sont correctement configurées

### Problème: Les mesures DAX retournent des erreurs
**Solution**: Vérifiez la syntaxe et les noms de colonnes

---

**Félicitations! Votre tableau de bord Power BI est prêt! 🎉**
