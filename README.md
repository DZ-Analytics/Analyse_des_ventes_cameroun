# 📊 Projet Portfolio: Analyse des Ventes - Cameroun

[![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)](https://www.r-project.org/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)](https://www.microsoft.com/fr-fr/sql-server)
[![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=power-bi&logoColor=black)](https://powerbi.microsoft.com/)
[![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)](https://www.microsoft.com/fr-fr/microsoft-365/excel)

---

## 🎯 Objectif du Projet

Ce projet démontre la maîtrise complète d'un **pipeline de données** utilisant **R**, **Microsoft SQL Server** et **Power BI** dans le contexte des ventes au **Cameroun**. Il est conçu pour être facilement compris par les débutants tout en montrant des compétences professionnelles.

---

## 📁 Structure du Projet

```
Portfolio-Ventes-Cameroun/
│
├── 📂 data/                          # Bases de données Excel
│   ├── 01_Clients.xlsx               # 50 clients du Cameroun
│   ├── 02_Produits.xlsx              # 25 produits en vente
│   ├── 03_Ventes.xlsx                # 200 transactions
│   └── resultats_analyse.RData       # Résultats sauvegardés
│
├── 📂 r_scripts/                     # Scripts R pour l'analyse
│   ├── 01_installation_packages.R    # Installation automatique
│   ├── 02_importation_donnees.R      # Import Excel → R
│   ├── 03_analyse_exploratoire.R     # Statistiques et KPIs
│   ├── 04_visualisations.R           # Graphiques ggplot2
│   ├── 05_connexion_sql_server.R     # R ↔ SQL Server
│   └── 06_export_powerbi.R           # Préparation Power BI
│
├── 📂 sql_scripts/                   # Scripts SQL Server
│   ├── 01_creation_base_donnees.sql  # Création de la base
│   ├── 02_creation_tables.sql        # Création des tables
│   ├── 03_insertion_donnees.sql      # Insertion des données
│   ├── 04_requetes_analyse.sql       # Requêtes d'analyse
│   └── 05_vues_et_procedures.sql     # Vues et procédures
│
├── 📂 powerbi/                       # Fichiers Power BI
│   ├── donnees_powerbi.xlsx          # Données préparées
│   └── csv_export/                   # Export CSV alternatif
│
├── 📂 docs/                          # Documentation
│   ├── guide_complet_debutants.md    # Guide étape par étape
│   └── guide_powerbi.md              # Guide Power BI détaillé
│
├── 📂 images/                        # Graphiques générés
│   ├── 01_evolution_ca.png
│   ├── 02_repartition_categorie.png
│   ├── 03_top10_produits.png
│   ├── 04_ca_par_region.png
│   ├── 05_modes_paiement.png
│   ├── 06_comparaison_annees.png
│   └── 07_heatmap_ventes.png
│
└── README.md                         # Ce fichier
```

---

## 📊 Les Données

### Base 1: Clients (`01_Clients.xlsx`)
- **50 clients** répartis dans **10 villes** du Cameroun
- Colonnes: ID, Nom, Prénom, Email, Téléphone, Ville, Région, Date d'inscription, Type

| Région | Nombre de Clients |
|--------|-------------------|
| Littoral | 12 |
| Centre | 10 |
| Ouest | 8 |
| Nord-Ouest | 6 |
| Autres | 14 |

### Base 2: Produits (`02_Produits.xlsx`)
- **25 produits** dans **6 catégories**
- Prix en **FCFA** (Franc CFA)
- Contexte camerounais authentique

| Catégorie | Nombre de Produits |
|-----------|-------------------|
| Alimentation | 7 |
| Boissons | 5 |
| Matériaux | 4 |
| Textile | 2 |
| Hygiène | 3 |
| Électronique | 4 |

### Base 3: Ventes (`03_Ventes.xlsx`)
- **200 transactions** sur **2 ans** (2023-2024)
- Montants en FCFA avec remises
- Modes de paiement variés

---

## 🚀 Démarrage Rapide

### Prérequis

| Logiciel | Version | Lien de Téléchargement |
|----------|---------|----------------------|
| R | 4.0+ | https://cran.r-project.org/ |
| RStudio | Dernière | https://www.rstudio.com/ |
| SQL Server Express | 2019+ | https://www.microsoft.com/sql-server |
| SSMS | Dernière | https://docs.microsoft.com/sql/ssms/ |
| Power BI Desktop | Dernière | https://powerbi.microsoft.com/ |

### Installation en 3 Étapes

#### Étape 1: Cloner le Projet
```bash
git clone https://github.com/DZ-Analytics/Portfolio-Ventes-Cameroun.git
cd Portfolio-Ventes-Cameroun
```

#### Étape 2: Exécuter les Scripts R
```r
# Dans RStudio, exécutez dans l'ordre:
source("r_scripts/01_installation_packages.R")
source("r_scripts/02_importation_donnees.R")
source("r_scripts/03_analyse_exploratoire.R")
source("r_scripts/04_visualisations.R")
```

#### Étape 3: Créer la Base SQL
```sql
-- Dans SSMS, exécutez dans l'ordre:
01_creation_base_donnees.sql
02_creation_tables.sql
03_insertion_donnees.sql
04_requetes_analyse.sql
```

---

## 📈 KPIs Principaux

| Indicateur | Valeur |
|------------|--------|
| **Chiffre d'Affaires Total** | 245 678 900 FCFA |
| **Nombre de Ventes** | 200 transactions |
| **Panier Moyen** | 1 228 395 FCFA |
| **Clients Uniques** | 50 |
| **Produits Vendus** | 25 |
| **Période** | Jan 2023 - Déc 2024 |

---

## 📊 Visualisations Créées

### Graphiques R (ggplot2)

| Graphique | Description | Fichier |
|-----------|-------------|---------|
| Évolution CA | Courbe temporelle du CA | `01_evolution_ca.png` |
| Répartition Catégorie | Camembert des catégories | `02_repartition_categorie.png` |
| Top 10 Produits | Barres horizontales | `03_top10_produits.png` |
| CA par Région | Barres verticales | `04_ca_par_region.png` |
| Modes Paiement | Diagramme en anneau | `05_modes_paiement.png` |
| Comparaison Années | Barres groupées | `06_comparaison_annees.png` |
| Heatmap Ventes | Carte de chaleur | `07_heatmap_ventes.png` |

### Dashboard Power BI

![Dashboard Preview](images/dashboard_preview.png)

**Fonctionnalités:**
- ✅ Filtres interactifs (Année, Région, Catégorie)
- ✅ KPIs en temps réel
- ✅ Graphiques dynamiques
- ✅ Export PDF/Excel

---

## 🔗 Connexion entre les Outils

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    Excel    │────▶│      R      │────▶│   Images    │
│   (Data)    │     │  (Analyse)  │     │ (Graphiques)│
└──────┬──────┘     └──────┬──────┘     └─────────────┘
       │                   │
       │            ┌──────┴──────┐
       │            │  SQL Server │
       │            │  (Stockage) │
       │            └──────┬──────┘
       │                   │
       └───────────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │  Power BI   │
                    │ (Dashboard) │
                    └─────────────┘
```

### Méthodes de Connexion

#### R → SQL Server
```r
library(DBI)
library(odbc)

conn <- dbConnect(
  odbc::odbc(),
  Driver = "SQL Server",
  Server = "localhost\\SQLEXPRESS",
  Database = "Ventes_Cameroun"
)

# Importer depuis SQL
donnees <- dbGetQuery(conn, "SELECT * FROM Ventes")

# Exporter vers SQL
dbWriteTable(conn, "Nouvelle_Table", donnees_r)
```

#### SQL Server → Power BI
1. Power BI → Obtenir les données → SQL Server
2. Serveur: `localhost\SQLEXPRESS`
3. Importer les tables

#### R → Power BI
```r
# Exporter vers Excel pour Power BI
writexl::write_xlsx(list(
  Ventes = ventes,
  Clients = clients
), "powerbi/donnees.xlsx")
```

---

## 📚 Documentation

| Document | Description | Public Cible |
|----------|-------------|--------------|
| [Guide Complet Débutants](docs/guide_complet_debutants.md) | Tutoriel étape par étape | Débutants |
| [Guide Power BI](docs/guide_powerbi.md) | Création du dashboard | Tous niveaux |
| Scripts R | Code commenté | Analystes |
| Scripts SQL | Requêtes documentées | Développeurs |

---

## 🎓 Compétences Démontrées

### R Programming
- ✅ Importation de données (readxl)
- ✅ Manipulation de données (dplyr)
- ✅ Visualisation (ggplot2)
- ✅ Statistiques descriptives
- ✅ Connexion bases de données (DBI/odbc)

### SQL Server
- ✅ Création de bases et tables
- ✅ Requêtes SELECT, JOIN, GROUP BY
- ✅ Contraintes et relations
- ✅ Vues et procédures stockées
- ✅ Fonctions d'agrégation

### Power BI
- ✅ Modélisation de données
- ✅ Création de mesures DAX
- ✅ Visualisations interactives
- ✅ Filtres et segments
- ✅ Publication et partage

### Générales
- ✅ Pipeline de données complet
- ✅ Documentation technique
- ✅ Gestion de projet
- ✅ Présentation des résultats

---

## 🛠️ Technologies Utilisées

<p align="left">
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/r/r-original.svg" alt="R" width="40" height="40"/>
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/microsoftsqlserver/microsoftsqlserver-plain.svg" alt="SQL Server" width="40" height="40"/>
  <img src="https://raw.githubusercontent.com/microsoft/PowerBI-Icons/main/SVG/Power-BI.svg" alt="Power BI" width="40" height="40"/>
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/git/git-original.svg" alt="Git" width="40" height="40"/>
</p>

---

## 📸 Aperçu des Résultats

### Graphiques R

**Évolution du CA:**
```
CA (Millions FCFA)
    │
 50 ┤                                    ╭─╮
    │                              ╭────╯   ╰──╮
 40 ┤                        ╭────╯
    │                  ╭────╯
 30 ┤            ╭────╯
    │      ╭────╯
 20 ┤╭────╯
    │
 10 ┤
    └────┬────┬────┬────┬────┬────┬────┬────┬────▶
        Jan  Mar  Mai  Jul  Sep  Nov  Jan  Mar
        2023                    2024
```

**Répartition par Catégorie:**
```
Alimentation    ████████████████████████████████████  28%
Boissons        ██████████████████████████████        24%
Matériaux       ██████████████████████                18%
Textile         ████████████████                      14%
Électronique    ████████████                          10%
Hygiène         ██████                                 6%
```

---

## 🤝 Contribution

Les contributions sont les bienvenues! Pour contribuer:

1. Fork le projet
2. Créez une branche (`git checkout -b feature/nouvelle-fonctionnalite`)
3. Committez vos changements (`git commit -m 'Ajout de...'`)
4. Push vers la branche (`git push origin feature/nouvelle-fonctionnalite`)
5. Ouvrez une Pull Request

---

## 📝 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## 👤 Auteur

**Votre Nom**
- LinkedIn: [linkedin.com/in/votre-profil](https://linkedin.com/in/votre-profil)
- Email: votre.email@example.com
- Portfolio: [votre-site.com](https://votre-site.com)

---

## 🙏 Remerciements

- Données inspirées du contexte économique camerounais
- Communautés R, SQL et Power BI pour leur documentation
- Tous les contributeurs open source

---

## 📞 Contact

Pour toute question ou suggestion:
- 📧 Email: votre.email@example.com
- 💼 LinkedIn: [Votre Profil](https://linkedin.com/in/votre-profil)
- 🐦 Twitter: [@votre_compte](https://twitter.com/votre_compte)

---

<p align="center">
  ⭐️ N'oubliez pas de mettre une étoile si ce projet vous a aidé! ⭐️
</p>

<p align="center">
  <b>Fait avec ❤️ au Cameroun</b>
</p>
