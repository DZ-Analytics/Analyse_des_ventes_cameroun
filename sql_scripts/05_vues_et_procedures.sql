-- =============================================================================
-- SCRIPT SQL 5: VUES ET PROCÉDURES STOCKÉES
-- =============================================================================
-- Ce script crée des vues et procédures stockées pour faciliter l'analyse
-- =============================================================================

USE Ventes_Cameroun;
GO

-- ------------------------------------------------------------------------------
-- PARTIE 1: CRÉATION DES VUES
-- ------------------------------------------------------------------------------
-- Les vues sont des requêtes enregistrées qui peuvent être appelées comme des tables

-- Vue 1: Vue complète des ventes
CREATE OR ALTER VIEW Vue_Ventes_Completes AS
SELECT 
    v.ID_Vente,
    v.Date_Vente,
    YEAR(v.Date_Vente) AS Annee,
    MONTH(v.Date_Vente) AS Mois,
    DATENAME(MONTH, v.Date_Vente) AS Nom_Mois,
    c.ID_Client,
    c.Nom + ' ' + c.Prenom AS Nom_Client,
    c.Ville,
    c.Region,
    p.ID_Produit,
    p.Nom_Produit,
    p.Categorie,
    v.Quantite,
    v.Prix_Unitaire,
    v.Montant_Total,
    v.Remise,
    v.Montant_Final,
    v.Mode_Paiement,
    v.Vendeur,
    (p.Prix_Unitaire - p.Cout_Unitaire) * v.Quantite AS Marge
FROM Ventes v
JOIN Clients c ON v.ID_Client = c.ID_Client
JOIN Produits p ON v.ID_Produit = p.ID_Produit;
GO

PRINT 'Vue Vue_Ventes_Completes créée!';
GO

-- Vue 2: KPIs mensuels
CREATE OR ALTER VIEW Vue_KPIs_Mensuels AS
SELECT 
    YEAR(Date_Vente) AS Annee,
    MONTH(Date_Vente) AS Mois,
    DATENAME(MONTH, Date_Vente) AS Nom_Mois,
    COUNT(*) AS Nombre_Ventes,
    SUM(Montant_Final) AS CA_Total,
    AVG(Montant_Final) AS Panier_Moyen,
    SUM(Quantite) AS Quantite_Totale,
    COUNT(DISTINCT ID_Client) AS Clients_Uniques
FROM Ventes
GROUP BY YEAR(Date_Vente), MONTH(Date_Vente), DATENAME(MONTH, Date_Vente);
GO

PRINT 'Vue Vue_KPIs_Mensuels créée!';
GO

-- Vue 3: Performance par catégorie
CREATE OR ALTER VIEW Vue_Performance_Categorie AS
SELECT 
    p.Categorie,
    COUNT(v.ID_Vente) AS Nombre_Ventes,
    SUM(v.Quantite) AS Quantite_Vendue,
    SUM(v.Montant_Final) AS CA_Total,
    AVG(v.Montant_Final) AS Panier_Moyen,
    SUM((p.Prix_Unitaire - p.Cout_Unitaire) * v.Quantite) AS Marge_Totale
FROM Ventes v
JOIN Produits p ON v.ID_Produit = p.ID_Produit
GROUP BY p.Categorie;
GO

PRINT 'Vue Vue_Performance_Categorie créée!';
GO

-- ------------------------------------------------------------------------------
-- PARTIE 2: CRÉATION DES PROCÉDURES STOCKÉES
-- ------------------------------------------------------------------------------
-- Les procédures stockées sont des programmes SQL réutilisables

-- Procédure 1: Obtenir les ventes par période
CREATE OR ALTER PROCEDURE SP_Ventes_Par_Periode
    @DateDebut DATE,
    @DateFin DATE
AS
BEGIN
    SELECT 
        v.ID_Vente,
        v.Date_Vente,
        c.Nom + ' ' + c.Prenom AS Client,
        p.Nom_Produit,
        v.Quantite,
        v.Montant_Final
    FROM Ventes v
    JOIN Clients c ON v.ID_Client = c.ID_Client
    JOIN Produits p ON v.ID_Produit = p.ID_Produit
    WHERE v.Date_Vente BETWEEN @DateDebut AND @DateFin
    ORDER BY v.Date_Vente;
END;
GO

PRINT 'Procédure SP_Ventes_Par_Periode créée!';
GO

-- Procédure 2: Obtenir le CA par client
CREATE OR ALTER PROCEDURE SP_CA_Par_Client
    @IDClient VARCHAR(10) = NULL  -- NULL = tous les clients
AS
BEGIN
    SELECT 
        c.ID_Client,
        c.Nom + ' ' + c.Prenom AS Nom_Client,
        c.Ville,
        COUNT(v.ID_Vente) AS Nombre_Achats,
        SUM(v.Montant_Final) AS CA_Total,
        AVG(v.Montant_Final) AS Panier_Moyen
    FROM Clients c
    LEFT JOIN Ventes v ON c.ID_Client = v.ID_Client
    WHERE (@IDClient IS NULL OR c.ID_Client = @IDClient)
    GROUP BY c.ID_Client, c.Nom, c.Prenom, c.Ville
    ORDER BY CA_Total DESC;
END;
GO

PRINT 'Procédure SP_CA_Par_Client créée!';
GO

-- Procédure 3: Produits à réapprovisionner
CREATE OR ALTER PROCEDURE SP_Produits_Stock_Faible
AS
BEGIN
    SELECT 
        ID_Produit,
        Nom_Produit,
        Categorie,
        Stock_Disponible,
        Seuil_Alerte,
        (Stock_Disponible - Seuil_Alerte) AS Difference,
        Fournisseur,
        CASE 
            WHEN Stock_Disponible = 0 THEN 'RUPTURE'
            WHEN Stock_Disponible <= Seuil_Alerte / 2 THEN 'CRITIQUE'
            ELSE 'FAIBLE'
        END AS Niveau_Alerte
    FROM Produits
    WHERE Stock_Disponible <= Seuil_Alerte
    ORDER BY Stock_Disponible;
END;
GO

PRINT 'Procédure SP_Produits_Stock_Faible créée!';
GO

-- Procédure 4: Tableau de bord (KPIs)
CREATE OR ALTER PROCEDURE SP_Tableau_De_Bord
AS
BEGIN
    -- Section 1: KPIs globaux
    SELECT 
        'CA Total' AS Indicateur,
        CAST(SUM(Montant_Final) AS VARCHAR) AS Valeur,
        'FCFA' AS Unite
    FROM Ventes
    
    UNION ALL
    
    SELECT 
        'Nombre de Ventes',
        CAST(COUNT(*) AS VARCHAR),
        ''
    FROM Ventes
    
    UNION ALL
    
    SELECT 
        'Panier Moyen',
        CAST(CAST(AVG(Montant_Final) AS INT) AS VARCHAR),
        'FCFA'
    FROM Ventes
    
    UNION ALL
    
    SELECT 
        'Clients Uniques',
        CAST(COUNT(DISTINCT ID_Client) AS VARCHAR),
        ''
    FROM Ventes
    
    UNION ALL
    
    SELECT 
        'Produits Vendus',
        CAST(COUNT(DISTINCT ID_Produit) AS VARCHAR),
        ''
    FROM Ventes;
END;
GO

PRINT 'Procédure SP_Tableau_De_Bord créée!';
GO

-- ------------------------------------------------------------------------------
-- PARTIE 3: TESTER LES VUES ET PROCÉDURES
-- ------------------------------------------------------------------------------

-- Tester la vue des ventes complètes
PRINT 'Test de Vue_Ventes_Completes:';
SELECT TOP 5 * FROM Vue_Ventes_Completes;
GO

-- Tester la vue des KPIs mensuels
PRINT 'Test de Vue_KPIs_Mensuels:';
SELECT * FROM Vue_KPIs_Mensuels;
GO

-- Tester la procédure des ventes par période
PRINT 'Test de SP_Ventes_Par_Periode:';
EXEC SP_Ventes_Par_Periode '2023-05-01', '2023-06-30';
GO

-- Tester la procédure du CA par client
PRINT 'Test de SP_CA_Par_Client (tous les clients):';
EXEC SP_CA_Par_Client NULL;
GO

-- Tester la procédure des produits en stock faible
PRINT 'Test de SP_Produits_Stock_Faible:';
EXEC SP_Produits_Stock_Faible;
GO

-- Tester le tableau de bord
PRINT 'Test de SP_Tableau_De_Bord:';
EXEC SP_Tableau_De_Bord;
GO

-- =============================================================================
-- EXPLICATION POUR DÉBUTANTS
-- =============================================================================
-- 
-- VUES (VIEW):
--   - Une vue est une requête enregistrée qui fonctionne comme une table
--   - Avantages: simplifie les requêtes complexes, sécurité (masque les données)
--   - Syntaxe: CREATE VIEW NomVue AS SELECT ...
--   - Utilisation: SELECT * FROM NomVue
--
-- PROCÉDURES STOCKÉES (STORED PROCEDURE):
--   - Un programme SQL enregistré dans la base de données
--   - Avantages: réutilisable, plus rapide, sécurisé
--   - Syntaxe: CREATE PROCEDURE NomProc @Param1 Type AS BEGIN ... END
--   - Utilisation: EXEC NomProc ValeurParam
--
-- DIFFÉRENCE CLÉ:
--   - Vue: retourne toujours le même résultat (peut être filtré avec WHERE)
--   - Procédure: peut avoir des paramètres et faire des opérations complexes
--
-- =============================================================================
