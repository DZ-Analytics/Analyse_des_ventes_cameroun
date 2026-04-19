-- =============================================================================
-- SCRIPT SQL 2: CRÉATION DES TABLES
-- =============================================================================
-- Ce script crée les trois tables principales:
--   - Clients
--   - Produits
--   - Ventes
-- =============================================================================

USE Ventes_Cameroun;
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 1: SUPPRIMER LES TABLES EXISTANTES (si elles existent)
-- ------------------------------------------------------------------------------

-- Supprimer les contraintes de clé étrangère d'abord
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_Ventes_Clients')
    ALTER TABLE Ventes DROP CONSTRAINT FK_Ventes_Clients;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_Ventes_Produits')
    ALTER TABLE Ventes DROP CONSTRAINT FK_Ventes_Produits;
GO

-- Supprimer les tables
DROP TABLE IF EXISTS Ventes;
DROP TABLE IF EXISTS Clients;
DROP TABLE IF EXISTS Produits;
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 2: CRÉER LA TABLE CLIENTS
-- ------------------------------------------------------------------------------

CREATE TABLE Clients (
    ID_Client VARCHAR(10) NOT NULL,
    Nom VARCHAR(50) NOT NULL,
    Prenom VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Telephone VARCHAR(15) NOT NULL,
    Ville VARCHAR(50) NOT NULL,
    Region VARCHAR(50) NOT NULL,
    Date_Inscription DATE NOT NULL,
    Type_Client VARCHAR(20) NOT NULL,
    
    -- Contrainte de clé primaire
    CONSTRAINT PK_Clients PRIMARY KEY (ID_Client),
    
    -- Contrainte d'unicité sur l'email
    CONSTRAINT UQ_Clients_Email UNIQUE (Email)
);
GO

-- Commentaires sur la table
EXEC sys.sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Table des clients du Cameroun',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE', @level1name = 'Clients';
GO

PRINT 'Table Clients créée avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 3: CRÉER LA TABLE PRODUITS
-- ------------------------------------------------------------------------------

CREATE TABLE Produits (
    ID_Produit VARCHAR(10) NOT NULL,
    Nom_Produit VARCHAR(100) NOT NULL,
    Categorie VARCHAR(50) NOT NULL,
    Prix_Unitaire DECIMAL(10, 2) NOT NULL,
    Cout_Unitaire DECIMAL(10, 2) NOT NULL,
    Stock_Disponible INT NOT NULL DEFAULT 0,
    Seuil_Alerte INT NOT NULL DEFAULT 10,
    Fournisseur VARCHAR(100) NOT NULL,
    Date_Ajout DATE NOT NULL,
    
    -- Contrainte de clé primaire
    CONSTRAINT PK_Produits PRIMARY KEY (ID_Produit),
    
    -- Contraintes de validation
    CONSTRAINT CHK_Prix_Positif CHECK (Prix_Unitaire > 0),
    CONSTRAINT CHK_Cout_Positif CHECK (Cout_Unitaire >= 0),
    CONSTRAINT CHK_Stock_Positif CHECK (Stock_Disponible >= 0)
);
GO

EXEC sys.sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Table des produits en vente',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE', @level1name = 'Produits';
GO

PRINT 'Table Produits créée avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 4: CRÉER LA TABLE VENTES
-- ------------------------------------------------------------------------------

CREATE TABLE Ventes (
    ID_Vente VARCHAR(15) NOT NULL,
    Date_Vente DATE NOT NULL,
    ID_Client VARCHAR(10) NOT NULL,
    ID_Produit VARCHAR(10) NOT NULL,
    Quantite INT NOT NULL,
    Prix_Unitaire DECIMAL(10, 2) NOT NULL,
    Montant_Total DECIMAL(12, 2) NOT NULL,
    Remise VARCHAR(10) NOT NULL DEFAULT '0%',
    Montant_Final DECIMAL(12, 2) NOT NULL,
    Mode_Paiement VARCHAR(30) NOT NULL,
    Vendeur VARCHAR(50) NOT NULL,
    
    -- Contrainte de clé primaire
    CONSTRAINT PK_Ventes PRIMARY KEY (ID_Vente),
    
    -- Contraintes de validation
    CONSTRAINT CHK_Quantite_Positive CHECK (Quantite > 0),
    CONSTRAINT CHK_PrixVente_Positif CHECK (Prix_Unitaire > 0),
    CONSTRAINT CHK_Montant_Positif CHECK (Montant_Total > 0),
    
    -- Clés étrangères
    CONSTRAINT FK_Ventes_Clients 
        FOREIGN KEY (ID_Client) REFERENCES Clients(ID_Client)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT FK_Ventes_Produits 
        FOREIGN KEY (ID_Produit) REFERENCES Produits(ID_Produit)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO

EXEC sys.sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Table des transactions de vente',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE', @level1name = 'Ventes';
GO

PRINT 'Table Ventes créée avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 5: VÉRIFIER LA CRÉATION DES TABLES
-- ------------------------------------------------------------------------------

SELECT 
    t.name AS Nom_Table,
    COUNT(c.name) AS Nombre_Colonnes
FROM sys.tables t
INNER JOIN sys.columns c ON t.object_id = c.object_id
WHERE t.name IN ('Clients', 'Produits', 'Ventes')
GROUP BY t.name
ORDER BY t.name;
GO

-- =============================================================================
-- EXPLICATION POUR DÉBUTANTS
-- =============================================================================
-- 
-- TYPES DE DONNÉES UTILISÉS:
--   - VARCHAR(n)    : Chaîne de caractères de longueur variable (max n)
--   - INT           : Nombre entier
--   - DECIMAL(p,s)  : Nombre décimal (p=précision totale, s=décimales)
--   - DATE          : Date (sans heure)
--
-- CONTRAINTES:
--   - PRIMARY KEY   : Clé primaire (identifiant unique)
--   - FOREIGN KEY   : Clé étrangère (référence une autre table)
--   - UNIQUE        : Valeurs uniques obligatoires
--   - CHECK         : Condition de validation
--   - NOT NULL      : Valeur obligatoire
--
-- RELATIONS ENTRE TABLES:
--   - Ventes → Clients (via ID_Client)
--   - Ventes → Produits (via ID_Produit)
--
-- =============================================================================
