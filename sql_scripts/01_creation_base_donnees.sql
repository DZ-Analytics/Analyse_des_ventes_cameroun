-- =============================================================================
-- SCRIPT SQL 1: CRÉATION DE LA BASE DE DONNÉES
-- =============================================================================
-- Ce script crée la base de données "Ventes_Cameroun" et configure
-- les paramètres de base
-- =============================================================================

-- ------------------------------------------------------------------------------
-- ÉTAPE 1: CRÉER LA BASE DE DONNÉES
-- ------------------------------------------------------------------------------

-- Vérifier si la base existe déjà et la supprimer (ATTENTION: perd toutes les données!)
-- USE master;
-- ALTER DATABASE Ventes_Cameroun SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
-- DROP DATABASE IF EXISTS Ventes_Cameroun;

-- Créer la nouvelle base de données
CREATE DATABASE Ventes_Cameroun;
GO

-- Utiliser la base de données
USE Ventes_Cameroun;
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 2: CONFIGURER LA BASE
-- ------------------------------------------------------------------------------

-- Vérifier la création
SELECT 
    name AS Nom_Base,
    database_id AS ID,
    create_date AS Date_Creation,
    collation_name AS Collation
FROM sys.databases 
WHERE name = 'Ventes_Cameroun';
GO

-- =============================================================================
-- EXPLICATION POUR DÉBUTANTS
-- =============================================================================
-- 
-- Ce script fait:
--   1. CREATE DATABASE: Crée une nouvelle base de données nommée "Ventes_Cameroun"
--   2. USE: Sélectionne cette base pour les opérations suivantes
--   3. GO: Sépare les batches (groupes de commandes)
--
-- Pour exécuter ce script:
--   1. Ouvrir SQL Server Management Studio (SSMS)
--   2. Se connecter à votre serveur SQL
--   3. Cliquer sur "Nouvelle requête"
--   4. Copier-coller ce script
--   5. Appuyer sur F5 ou cliquer sur "Exécuter"
--
-- Vérification:
--   - Dans l'Explorateur d'objets (à gauche), vous devriez voir apparaître
--     la base "Ventes_Cameroun" sous le dossier "Bases de données"
--
-- =============================================================================
