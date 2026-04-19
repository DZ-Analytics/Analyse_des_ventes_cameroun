# Guide des Scripts SQL Server

## 📖 Ordre d'Exécution

Les scripts doivent être exécutés **dans l'ordre numéroté**:

```
01 → 02 → 03 → 04 → 05
```

---

## 🚀 Exécution Rapide

### Dans SQL Server Management Studio (SSMS):

1. Ouvrez SSMS
2. Connectez-vous à votre serveur
3. Ouvrez chaque fichier `.sql`
4. Appuyez sur **F5** (ou cliquez sur "Exécuter")

---

## 📋 Description de Chaque Script

### 01_creation_base_donnees.sql
**Objectif:** Créer la base de données

**Ce que fait le script:**
- Crée la base `Ventes_Cameroun`
- Configure les paramètres de base
- Vérifie la création

**Vérification:**
```sql
SELECT name FROM sys.databases WHERE name = 'Ventes_Cameroun';
```

---

### 02_creation_tables.sql
**Objectif:** Créer les tables avec leurs relations

**Tables créées:**

| Table | Description | Clé Primaire |
|-------|-------------|--------------|
| `Clients` | Informations clients | `ID_Client` |
| `Produits` | Catalogue produits | `ID_Produit` |
| `Ventes` | Transactions | `ID_Vente` |

**Relations:**
- `Ventes.ID_Client` → `Clients.ID_Client`
- `Ventes.ID_Produit` → `Produits.ID_Produit`

**Contraintes:**
- Clés primaires et étrangères
- Contraintes CHECK (valeurs positives)
- Contraintes UNIQUE (email)

**Vérification:**
```sql
-- Voir les tables
SELECT * FROM INFORMATION_SCHEMA.TABLES;

-- Voir les colonnes d'une table
SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Clients';
```

---

### 03_insertion_donnees.sql
**Objectif:** Insérer des données de test

**Données insérées:**
- 10 clients
- 10 produits
- 10 ventes

**⚠️ Important:** En production, vous importeriez les vraies données depuis Excel.

**Vérification:**
```sql
-- Compter les enregistrements
SELECT 'Clients' AS Table_Name, COUNT(*) FROM Clients
UNION ALL
SELECT 'Produits', COUNT(*) FROM Produits
UNION ALL
SELECT 'Ventes', COUNT(*) FROM Ventes;
```

---

### 04_requetes_analyse.sql
**Objectif:** Requêtes d'analyse avec explications

**12 requêtes incluses:**

| # | Requête | Description |
|---|---------|-------------|
| 1 | CA Total | KPIs globaux |
| 2 | CA par Catégorie | Analyse par type de produit |
| 3 | CA par Région | Analyse géographique |
| 4 | Top 10 Produits | Meilleurs produits |
| 5 | Top 10 Clients | Meilleurs clients |
| 6 | Ventes par Mois | Analyse temporelle |
| 7 | Modes de Paiement | Répartition des paiements |
| 8 | Stock Faible | Produits à réapprovisionner |
| 9 | Marge par Produit | Rentabilité |
| 10 | Analyse Remises | Impact des remises |
| 11 | Performance Vendeurs | Comparatif vendeurs |
| 12 | Vue Complète | Toutes les informations |

**Utilisation:**
- Sélectionnez une requête
- Appuyez sur F5
- Analysez les résultats

---

### 05_vues_et_procedures.sql
**Objectif:** Créer des vues et procédures stockées

**Vues créées:**

| Vue | Description |
|-----|-------------|
| `Vue_Ventes_Completes` | Toutes les ventes avec jointures |
| `Vue_KPIs_Mensuels` | KPIs agrégés par mois |
| `Vue_Performance_Categorie` | Performance par catégorie |

**Procédures stockées:**

| Procédure | Paramètres | Description |
|-----------|------------|-------------|
| `SP_Ventes_Par_Periode` | @DateDebut, @DateFin | Ventes dans une période |
| `SP_CA_Par_Client` | @IDClient (optionnel) | CA par client |
| `SP_Produits_Stock_Faible` | - | Produits à réapprovisionner |
| `SP_Tableau_De_Bord` | - | KPIs pour dashboard |

**Utilisation des procédures:**
```sql
-- Ventes du mois de mai 2023
EXEC SP_Ventes_Par_Periode '2023-05-01', '2023-05-31';

-- CA de tous les clients
EXEC SP_CA_Par_Client NULL;

-- CA d'un client spécifique
EXEC SP_CA_Par_Client 'CLT1000';

-- Produits en stock faible
EXEC SP_Produits_Stock_Faible;

-- Tableau de bord
EXEC SP_Tableau_De_Bord;
```

---

## 🔧 Import des Données Excel (Production)

### Méthode 1: Assistant Importation SSMS
1. Clic droit sur la base → Tâches → Importer des données
2. Source: Microsoft Excel
3. Fichier: `01_Clients.xlsx`
4. Destination: SQL Server Native Client
5. Suivez l'assistant

### Méthode 2: OPENROWSET
```sql
-- Nécessite de configurer ad hoc distributed queries
SELECT * INTO Clients_Temp
FROM OPENROWSET('Microsoft.ACE.OLEDB.12.0',
    'Excel 12.0;Database=C:\Chemin\01_Clients.xlsx',
    'SELECT * FROM [Clients$]');
```

### Méthode 3: Power Query (Recommandé)
1. SSMS → Base de données → Tâches → Importer des données
2. Choisir "Flat File Source" pour CSV
3. Ou utiliser Power Query pour Excel direct

---

## ⚙️ Configuration Requise

### SQL Server
- SQL Server 2016+ (Express suffit)
- SQL Server Management Studio (SSMS)

### Droits nécessaires
- CREATE DATABASE
- CREATE TABLE
- INSERT, SELECT, UPDATE

---

## 🔍 Commandes Utiles

### Voir la structure d'une table
```sql
-- Colonnes
EXEC sp_help 'Clients';

-- Contraintes
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE TABLE_NAME = 'Clients';

-- Indexes
EXEC sp_helpindex 'Clients';
```

### Sauvegarder la base
```sql
BACKUP DATABASE Ventes_Cameroun
TO DISK = 'C:\Backup\Ventes_Cameroun.bak';
```

### Restaurer la base
```sql
RESTORE DATABASE Ventes_Cameroun
FROM DISK = 'C:\Backup\Ventes_Cameroun.bak';
```

---

## 🛠️ Dépannage

### Erreur: "Database already exists"
**Solution:** Supprimez d'abord la base existante
```sql
DROP DATABASE IF EXISTS Ventes_Cameroun;
```

### Erreur: "Foreign key constraint violated"
**Solution:** Supprimez d'abord les données de `Ventes`
```sql
DELETE FROM Ventes;
DELETE FROM Clients;
DELETE FROM Produits;
```

### Erreur: "Cannot drop table because it is referenced"
**Solution:** Supprimez d'abord les contraintes de clé étrangère
```sql
-- Voir les contraintes
SELECT * FROM sys.foreign_keys;

-- Supprimer une contrainte
ALTER TABLE Ventes DROP CONSTRAINT FK_Ventes_Clients;
```

---

## 📊 Schéma de la Base

```
┌─────────────────┐         ┌─────────────────┐
│    Clients      │         │    Produits     │
├─────────────────┤         ├─────────────────┤
│ PK ID_Client    │         │ PK ID_Produit   │
│    Nom          │         │    Nom_Produit  │
│    Prenom       │         │    Categorie    │
│    Email        │         │    Prix_Unitaire│
│    Telephone    │         │    Cout_Unitaire│
│    Ville        │         │    Stock_Disp   │
│    Region       │         │    Fournisseur  │
│    ...          │         │    ...          │
└────────┬────────┘         └────────┬────────┘
         │                           │
         │      ┌─────────────────┐  │
         └──────┤     Ventes      ├──┘
                ├─────────────────┤
                │ PK ID_Vente     │
                │ FK ID_Client    │
                │ FK ID_Produit   │
                │    Date_Vente   │
                │    Quantite     │
                │    Montant_Final│
                │    ...          │
                └─────────────────┘
```

---

## 💡 Bonnes Pratiques

1. **Toujours sauvegarder** avant les modifications majeures
2. **Utiliser des transactions** pour les opérations critiques
3. **Indexer les colonnes** fréquemment recherchées
4. **Documenter** les procédures stockées
5. **Tester** les requêtes sur un sous-ensemble de données

---

## 📚 Ressources

- [Documentation SQL Server](https://docs.microsoft.com/fr-fr/sql/)
- [T-SQL Reference](https://docs.microsoft.com/fr-fr/sql/t-sql/)
- [SSMS Documentation](https://docs.microsoft.com/fr-fr/sql/ssms/)
