# Guide Complet pour Débutants

## 🎯 Objectif de ce Guide

Ce guide vous accompagne étape par étape dans la compréhension et l'utilisation de ce projet, **même si vous n'avez jamais utilisé R, SQL Server ou Power BI**.

---

## 📚 Table des Matières

1. [Comprendre le Projet](#1-comprendre-le-projet)
2. [Installation des Logiciels](#2-installation-des-logiciels)
3. [Guide R (Étapes Détaillées)](#3-guide-r-étapes-détaillées)
4. [Guide SQL Server](#4-guide-sql-server)
5. [Guide Power BI](#5-guide-power-bi)
6. [Connecter les 3 Outils](#6-connecter-les-3-outils)
7. [Exercices Pratiques](#7-exercices-pratiques)

---

## 1. Comprendre le Projet

### 1.1 Qu'est-ce que ce Projet?

Ce projet est un **système complet d'analyse des ventes** pour une entreprise au Cameroun. Il comprend:

- **3 bases de données Excel** avec des données réalistes
- **Scripts R** pour l'analyse statistique et les graphiques
- **Scripts SQL** pour la gestion de base de données
- **Un tableau de bord Power BI** pour la visualisation

### 1.2 Les 3 Bases de Données

| Base | Contenu | Nombre d'Enregistrements |
|------|---------|-------------------------|
| **Clients** | Informations sur les clients (nom, ville, téléphone...) | 50 clients |
| **Produits** | Catalogue produits (prix, stock, catégorie...) | 25 produits |
| **Ventes** | Transactions de vente (date, quantité, montant...) | 200 ventes |

### 1.3 Architecture du Projet

```
┌─────────────────────────────────────────────────────────────┐
│                    DONNÉES EXCEL                            │
│         (Clients, Produits, Ventes)                         │
└───────────────────────┬─────────────────────────────────────┘
                        │
        ┌───────────────┼───────────────┐
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│      R       │ │  SQL Server  │ │   Power BI   │
│   (Analyse)  │ │  (Stockage)  │ │ (Dashboard)  │
└──────────────┘ └──────────────┘ └──────────────┘
        │               │               │
        └───────────────┴───────────────┘
                        │
                        ▼
              ┌─────────────────┐
              │   RAPPORTS &    │
              │  VISUALISATIONS │
              └─────────────────┘
```

---

## 2. Installation des Logiciels

### 2.1 R et RStudio (GRATUIT)

#### Étape A: Télécharger R
1. Allez sur: https://cran.r-project.org/
2. Cliquez sur **"Download R for Windows"** (ou Mac/Linux)
3. Téléchargez et installez

#### Étape B: Télécharger RStudio
1. Allez sur: https://www.rstudio.com/products/rstudio/download/
2. Téléchargez **RStudio Desktop** (version gratuite)
3. Installez le logiciel

#### Étape C: Vérifier l'Installation
1. Ouvrez RStudio
2. Dans la console (fenêtre en bas), tapez:
   ```r
   print("Hello World!")
   ```
3. Appuyez sur Entrée
4. Vous devriez voir: `[1] "Hello World!"`

### 2.2 Microsoft SQL Server (GRATUIT - Express)

#### Étape A: Télécharger SQL Server
1. Allez sur: https://www.microsoft.com/fr-fr/sql-server/sql-server-downloads
2. Téléchargez **SQL Server 2022 Express**
3. Choisissez l'installation **"Base"** (plus légère)

#### Étape B: Télécharger SSMS
1. Allez sur: https://docs.microsoft.com/fr-fr/sql/ssms/download-sql-server-management-studio-ssms
2. Téléchargez **SQL Server Management Studio (SSMS)**
3. Installez le logiciel

#### Étape C: Vérifier l'Installation
1. Ouvrez SSMS
2. Serveur: `(local)\SQLEXPRESS`
3. Authentification: `Authentification Windows`
4. Cliquez sur **"Connecter"**

### 2.3 Power BI Desktop (GRATUIT)

1. Allez sur: https://powerbi.microsoft.com/fr-fr/desktop/
2. Cliquez sur **"Télécharger gratuitement"**
3. Installez le logiciel

---

## 3. Guide R (Étapes Détaillées)

### 3.1 Ouvrir le Projet dans RStudio

1. Ouvrez RStudio
2. Fichier → Ouvrir le projet... (ou dossier)
3. Naviguez vers `Portfolio-Ventes-Cameroun/r_scripts/`

### 3.2 Exécuter les Scripts (Dans l'Ordre)

#### Script 1: Installation des Packages
```r
# Ce script installe automatiquement tous les packages nécessaires
# Copiez-collez ce code dans la console R:

source("01_installation_packages.R")
```

**Ce que fait ce script:**
- Installe `readxl` pour lire les Excel
- Installe `dplyr` pour manipuler les données
- Installe `ggplot2` pour les graphiques
- Et 8 autres packages utiles

**Temps d'exécution:** 5-10 minutes (première fois)

#### Script 2: Importation des Données
```r
source("02_importation_donnees.R")
```

**Ce que fait ce script:**
- Lit les 3 fichiers Excel
- Convertit les dates au bon format
- Affiche un résumé des données

**Résultat attendu:**
```
✓ Clients importés avec succès!
  Nombre de clients: 50
✓ Produits importés avec succès!
  Nombre de produits: 25
✓ Ventes importées avec succès!
  Nombre de transactions: 200
```

#### Script 3: Analyse Exploratoire
```r
source("03_analyse_exploratoire.R")
```

**Ce que fait ce script:**
- Calcule les KPIs (CA total, panier moyen...)
- Analyse les ventes par période
- Analyse par catégorie et région
- Identifie les top produits et clients

**Résultat attendu:**
```
=== KPIs PRINCIPAUX ===
1. CHIFFRE D'AFFAIRES TOTAL: 245 678 900 FCFA
2. NOMBRE DE VENTES: 200
3. PANIER MOYEN: 1 228 395 FCFA
...
```

#### Script 4: Visualisations
```r
source("04_visualisations.R")
```

**Ce que fait ce script:**
- Crée 7 graphiques professionnels
- Les sauvegarde dans le dossier `images/`

**Graphiques créés:**
1. Évolution du CA dans le temps
2. Répartition par catégorie (camembert)
3. Top 10 produits (barres)
4. CA par région
5. Modes de paiement
6. Comparaison 2023 vs 2024
7. Heatmap des ventes

#### Script 5: Connexion SQL Server
```r
# Ouvrez le script et modifiez les informations de connexion
# Puis exécutez:
source("05_connexion_sql_server.R")
```

#### Script 6: Export Power BI
```r
source("06_export_powerbi.R")
```

**Ce que fait ce script:**
- Prépare les données pour Power BI
- Crée le fichier `donnees_powerbi.xlsx`

### 3.3 Comprendre le Code R (Pour Débutants)

#### Les Bases de R

```r
# Ceci est un commentaire (ignoré par R)

# Créer une variable
ma_variable <- 10

# Afficher une valeur
print(ma_variable)

# Faire des calculs
resultat <- 10 + 5
print(resultat)  # Affiche 15
```

#### Lire un Fichier Excel

```r
# Charger le package
library(readxl)

# Lire le fichier
donnees <- read_excel("chemin/vers/fichier.xlsx")

# Afficher les 5 premières lignes
head(donnees, 5)
```

#### Filtrer des Données

```r
# Ne garder que les ventes supérieures à 10000
ventes_importantes <- donnees %>% 
  filter(Montant > 10000)

# Calculer le total par catégorie
total_par_categorie <- donnees %>%
  group_by(Categorie) %>%
  summarise(Total = sum(Montant))
```

#### Créer un Graphique Simple

```r
library(ggplot2)

# Graphique en barres
ggplot(donnees, aes(x = Categorie, y = Montant)) +
  geom_bar(stat = "identity", fill = "blue")
```

---

## 4. Guide SQL Server

### 4.1 Créer la Base de Données

1. Ouvrez **SQL Server Management Studio (SSMS)**
2. Connectez-vous à votre serveur
3. Cliquez sur **"Nouvelle requête"**
4. Copiez-collez le contenu de `01_creation_base_donnees.sql`
5. Appuyez sur **F5** (ou cliquez sur "Exécuter")

### 4.2 Créer les Tables

1. Ouvrez `02_creation_tables.sql`
2. Copiez-collez dans une nouvelle requête
3. Appuyez sur **F5**

**Vérification:**
```sql
-- Tapez cette commande pour voir vos tables
SELECT * FROM INFORMATION_SCHEMA.TABLES;
```

### 4.3 Insérer les Données

1. Ouvrez `03_insertion_donnees.sql`
2. Exécutez le script

### 4.4 Exécuter des Requêtes d'Analyse

1. Ouvrez `04_requetes_analyse.sql`
2. Exécutez les requêtes une par une (sélectionnez la requête + F5)

### 4.5 Comprendre le SQL (Pour Débutants)

#### SELECT - Récupérer des Données
```sql
-- Récupérer toutes les colonnes
SELECT * FROM Clients;

-- Récupérer certaines colonnes
SELECT Nom, Prenom, Ville FROM Clients;

-- Filtrer avec WHERE
SELECT * FROM Clients WHERE Ville = 'Douala';
```

#### JOIN - Combiner des Tables
```sql
-- Joindre Ventes et Clients
SELECT 
    v.ID_Vente,
    c.Nom,
    v.Montant_Final
FROM Ventes v
JOIN Clients c ON v.ID_Client = c.ID_Client;
```

#### GROUP BY - Agréger
```sql
-- Total par ville
SELECT 
    Ville,
    COUNT(*) AS Nombre_Clients
FROM Clients
GROUP BY Ville;
```

---

## 5. Guide Power BI

Voir le fichier détaillé: `guide_powerbi.md`

### Résumé Rapide

1. **Ouvrir Power BI Desktop**
2. **Obtenir les données** → Excel → `donnees_powerbi.xlsx`
3. **Créer les relations** dans la vue Modèle
4. **Créer les mesures DAX** (KPIs)
5. **Ajouter les visualisations**
6. **Publier** sur Power BI Service

---

## 6. Connecter les 3 Outils

### 6.1 R → SQL Server

```r
library(DBI)
library(odbc)

# Se connecter
conn <- dbConnect(
  odbc::odbc(),
  Driver = "SQL Server",
  Server = "localhost\\SQLEXPRESS",
  Database = "Ventes_Cameroun",
  Trusted_Connection = "Yes"
)

# Envoyer des données vers SQL
dbWriteTable(conn, "Clients", donnees_clients, overwrite = TRUE)

# Récupérer des données
donnees_sql <- dbGetQuery(conn, "SELECT * FROM Ventes")

# Fermer la connexion
dbDisconnect(conn)
```

### 6.2 SQL Server → Power BI

1. Dans Power BI: **Obtenir les données** → **SQL Server**
2. Serveur: `localhost\SQLEXPRESS`
3. Base de données: `Ventes_Cameroun`
4. Cliquez sur **OK**
5. Sélectionnez les tables

### 6.3 R → Power BI

1. Dans R: Exécutez `06_export_powerbi.R`
2. Dans Power BI: Importez `donnees_powerbi.xlsx`

---

## 7. Exercices Pratiques

### Exercice 1: Modifier les Données
1. Ouvrez `01_Clients.xlsx`
2. Ajoutez 5 nouveaux clients
3. Réexécutez les scripts R
4. Observez les changements dans les graphiques

### Exercice 2: Nouvelle Requête SQL
Écrivez une requête qui affiche:
- Les ventes du mois de juillet 2023
- Trier par montant décroissant

**Solution:**
```sql
SELECT * FROM Ventes 
WHERE Date_Vente BETWEEN '2023-07-01' AND '2023-07-31'
ORDER BY Montant_Final DESC;
```

### Exercice 3: Nouveau Graphique R
Créez un graphique montrant le CA par vendeur.

**Solution:**
```r
ggplot(ventes, aes(x = Vendeur, y = Montant_Final)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "CA par Vendeur")
```

---

## 📞 Besoin d'Aide?

### Ressources en Ligne
- **R**: https://www.r-project.org/ (documentation officielle)
- **SQL Server**: https://docs.microsoft.com/fr-fr/sql/
- **Power BI**: https://docs.microsoft.com/fr-fr/power-bi/

### Communautés
- Stack Overflow (posez vos questions)
- Reddit r/rstats, r/SQL, r/PowerBI

---

## ✅ Checklist de Validation

Avant de dire que le projet est terminé, vérifiez:

- [ ] Les 3 fichiers Excel sont créés
- [ ] Les scripts R s'exécutent sans erreur
- [ ] Les graphiques sont générés dans `images/`
- [ ] La base SQL Server est créée avec les 3 tables
- [ ] Les requêtes SQL retournent des résultats
- [ ] Le fichier Power BI affiche des visualisations
- [ ] Le README est complet

---

**🎉 Félicitations! Vous avez terminé le guide pour débutants!**

Maintenant, explorez, modifiez, et faites ce projet VÔTRE!
