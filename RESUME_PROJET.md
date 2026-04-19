# Résumé du Projet Portfolio Ventes Cameroun

## 📋 Vue d'Ensemble

Ce projet est un **portfolio complet** démontrant la maîtrise de trois outils d'analyse de données : **R**, **Microsoft SQL Server** et **Power BI**, appliqués à un cas concret de ventes au Cameroun.

---

## 📊 Contenu du Projet

### 1. Bases de Données (Excel)

| Fichier | Description | Enregistrements |
|---------|-------------|-----------------|
| `01_Clients.xlsx` | Clients du Cameroun | 50 |
| `02_Produits.xlsx` | Catalogue produits | 25 |
| `03_Ventes.xlsx` | Transactions de vente | 200 |

### 2. Scripts R (6 fichiers)

| Script | Objectif |
|--------|----------|
| `01_installation_packages.R` | Installe automatiquement tous les packages nécessaires |
| `02_importation_donnees.R` | Importe les données Excel dans R |
| `03_analyse_exploratoire.R` | Effectue l'analyse statistique et calcule les KPIs |
| `04_visualisations.R` | Crée 7 graphiques professionnels avec ggplot2 |
| `05_connexion_sql_server.R` | Connecte R à SQL Server (import/export) |
| `06_export_powerbi.R` | Prépare et exporte les données pour Power BI |

### 3. Scripts SQL (5 fichiers)

| Script | Objectif |
|--------|----------|
| `01_creation_base_donnees.sql` | Crée la base de données "Ventes_Cameroun" |
| `02_creation_tables.sql` | Crée les tables Clients, Produits, Ventes |
| `03_insertion_donnees.sql` | Insère les données de test |
| `04_requetes_analyse.sql` | 12 requêtes d'analyse avec explications |
| `05_vues_et_procedures.sql` | Crée des vues et procédures stockées |

### 4. Fichiers Power BI

| Fichier | Description |
|---------|-------------|
| `donnees_powerbi.xlsx` | Données préparées avec 7 feuilles |
| `csv_export/` | Export alternatif en CSV |
| `metadata.csv` | Description des tables |

### 5. Graphiques (7 images)

1. Évolution du CA dans le temps
2. Répartition par catégorie (camembert)
3. Top 10 des produits
4. CA par région
5. Modes de paiement
6. Comparaison 2023 vs 2024
7. Heatmap des ventes

---

## 🎯 KPIs Calculés

| Indicateur | Valeur |
|------------|--------|
| Chiffre d'Affaires Total | ~246 millions FCFA |
| Nombre de Ventes | 200 |
| Panier Moyen | ~1.2 million FCFA |
| Clients Uniques | 50 |
| Produits Vendus | 25 |
| Période couverte | Jan 2023 - Déc 2024 |

---

## 🚀 Comment Utiliser ce Projet

### Pour les Débutants
1. Lisez `docs/guide_complet_debutants.md`
2. Suivez les étapes dans l'ordre
3. Exécutez les scripts un par un

### Pour les Utilisateurs Intermédiaires
1. Commencez par les scripts R (02 à 04)
2. Importez les données dans SQL Server
3. Créez votre dashboard Power BI

### Pour les Experts
1. Adaptez les données à votre contexte
2. Modifiez les requêtes SQL selon vos besoins
3. Ajoutez des visualisations personnalisées

---

## 🔗 Flux de Données

```
Excel (Sources)
    │
    ├──▶ R (Analyse + Graphiques)
    │
    ├──▶ SQL Server (Stockage + Requêtes)
    │
    └──▶ Power BI (Dashboard)
```

---

## 📚 Documentation

- `README.md` - Documentation principale
- `docs/guide_complet_debutants.md` - Guide pas à pas pour débutants
- `docs/guide_powerbi.md` - Guide détaillé Power BI
- Commentaires dans chaque script

---

## 💻 Technologies

- **R** (readxl, dplyr, ggplot2, DBI)
- **SQL Server** (T-SQL, vues, procédures stockées)
- **Power BI** (DAX, modélisation, visualisations)
- **Excel** (données sources)

---

## 📝 Licence

MIT License - Voir fichier LICENSE

---

## 👤 Auteur

[Votre Nom] - [Votre Email] - [LinkedIn]

---

**Projet créé pour démontrer les compétences en analyse de données**
