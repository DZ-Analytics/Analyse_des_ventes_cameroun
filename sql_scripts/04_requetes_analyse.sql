-- =============================================================================
-- SCRIPT SQL 4: REQUÊTES D'ANALYSE
-- =============================================================================
-- Ce script contient les requêtes SQL les plus utiles pour analyser les ventes
-- Chaque requête est expliquée pour les débutants
-- =============================================================================

USE Ventes_Cameroun;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 1: CHIFFRE D'AFFAIRES TOTAL
-- ------------------------------------------------------------------------------
-- Calcule le CA total de toutes les ventes

SELECT 
    SUM(Montant_Final) AS CA_Total,
    COUNT(*) AS Nombre_Ventes,
    AVG(Montant_Final) AS Panier_Moyen
FROM Ventes;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 2: CA PAR CATÉGORIE DE PRODUIT
-- ------------------------------------------------------------------------------
-- Regroupe les ventes par catégorie de produit

SELECT 
    p.Categorie,
    COUNT(v.ID_Vente) AS Nombre_Ventes,
    SUM(v.Quantite) AS Quantite_Vendue,
    SUM(v.Montant_Final) AS CA_Total,
    AVG(v.Montant_Final) AS Panier_Moyen
FROM Ventes v
JOIN Produits p ON v.ID_Produit = p.ID_Produit
GROUP BY p.Categorie
ORDER BY CA_Total DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 3: CA PAR RÉGION
-- ------------------------------------------------------------------------------
-- Analyse les ventes par région du Cameroun

SELECT 
    c.Region,
    COUNT(DISTINCT v.ID_Client) AS Nombre_Clients,
    COUNT(v.ID_Vente) AS Nombre_Ventes,
    SUM(v.Montant_Final) AS CA_Total,
    SUM(v.Montant_Final) / COUNT(DISTINCT v.ID_Client) AS CA_Par_Client
FROM Ventes v
JOIN Clients c ON v.ID_Client = c.ID_Client
GROUP BY c.Region
ORDER BY CA_Total DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 4: TOP 10 DES PRODUITS LES PLUS VENDUS
-- ------------------------------------------------------------------------------
-- Classe les produits par chiffre d'affaires

SELECT TOP 10
    p.ID_Produit,
    p.Nom_Produit,
    p.Categorie,
    SUM(v.Quantite) AS Quantite_Vendue,
    SUM(v.Montant_Final) AS CA_Total,
    COUNT(v.ID_Vente) AS Nombre_Ventes
FROM Ventes v
JOIN Produits p ON v.ID_Produit = p.ID_Produit
GROUP BY p.ID_Produit, p.Nom_Produit, p.Categorie
ORDER BY CA_Total DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 5: TOP 10 DES MEILLEURS CLIENTS
-- ------------------------------------------------------------------------------
-- Identifie les clients les plus importants

SELECT TOP 10
    c.ID_Client,
    c.Nom + ' ' + c.Prenom AS Nom_Client,
    c.Ville,
    c.Region,
    COUNT(v.ID_Vente) AS Nombre_Achats,
    SUM(v.Montant_Final) AS CA_Total,
    AVG(v.Montant_Final) AS Panier_Moyen,
    MAX(v.Date_Vente) AS Dernier_Achat
FROM Ventes v
JOIN Clients c ON v.ID_Client = c.ID_Client
GROUP BY c.ID_Client, c.Nom, c.Prenom, c.Ville, c.Region
ORDER BY CA_Total DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 6: VENTES PAR MOIS
-- ------------------------------------------------------------------------------
-- Analyse l'évolution mensuelle des ventes

SELECT 
    YEAR(Date_Vente) AS Annee,
    MONTH(Date_Vente) AS Mois,
    DATENAME(MONTH, Date_Vente) AS Nom_Mois,
    COUNT(*) AS Nombre_Ventes,
    SUM(Montant_Final) AS CA_Total,
    AVG(Montant_Final) AS Panier_Moyen
FROM Ventes
GROUP BY YEAR(Date_Vente), MONTH(Date_Vente), DATENAME(MONTH, Date_Vente)
ORDER BY Annee, Mois;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 7: RÉPARTITION PAR MODE DE PAIEMENT
-- ------------------------------------------------------------------------------
-- Analyse les modes de paiement utilisés

SELECT 
    Mode_Paiement,
    COUNT(*) AS Nombre_Transactions,
    SUM(Montant_Final) AS CA_Total,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Ventes), 2) AS Pourcentage
FROM Ventes
GROUP BY Mode_Paiement
ORDER BY Nombre_Transactions DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 8: PRODUITS EN STOCK FAIBLE (À RÉAPPROVISIONNER)
-- ------------------------------------------------------------------------------
-- Identifie les produits dont le stock est sous le seuil d'alerte

SELECT 
    ID_Produit,
    Nom_Produit,
    Categorie,
    Stock_Disponible,
    Seuil_Alerte,
    (Stock_Disponible - Seuil_Alerte) AS Difference,
    Fournisseur
FROM Produits
WHERE Stock_Disponible <= Seuil_Alerte
ORDER BY Difference;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 9: MARGE BÉNÉFICIAIRE PAR PRODUIT
-- ------------------------------------------------------------------------------
-- Calcule la marge réalisée sur chaque vente

SELECT 
    v.ID_Vente,
    p.Nom_Produit,
    v.Quantite,
    p.Prix_Unitaire,
    p.Cout_Unitaire,
    (p.Prix_Unitaire - p.Cout_Unitaire) AS Marge_Unitaire,
    v.Quantite * (p.Prix_Unitaire - p.Cout_Unitaire) AS Marge_Totale,
    ROUND((p.Prix_Unitaire - p.Cout_Unitaire) * 100.0 / p.Prix_Unitaire, 2) AS Taux_Marge_Pct
FROM Ventes v
JOIN Produits p ON v.ID_Produit = p.ID_Produit
ORDER BY Marge_Totale DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 10: ANALYSE DES REMISES
-- ------------------------------------------------------------------------------
-- Analyse l'impact des remises sur les ventes

SELECT 
    Remise,
    COUNT(*) AS Nombre_Ventes,
    SUM(Montant_Total) AS CA_Avant_Remise,
    SUM(Montant_Final) AS CA_Apres_Remise,
    SUM(Montant_Total - Montant_Final) AS Montant_Remise_Total
FROM Ventes
GROUP BY Remise
ORDER BY Remise;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 11: PERFORMANCE DES VENDEURS
-- ------------------------------------------------------------------------------
-- Compare les performances des vendeurs

SELECT 
    Vendeur,
    COUNT(*) AS Nombre_Ventes,
    SUM(Montant_Final) AS CA_Total,
    AVG(Montant_Final) AS Panier_Moyen,
    SUM(Quantite) AS Quantite_Vendue
FROM Ventes
GROUP BY Vendeur
ORDER BY CA_Total DESC;
GO

-- ------------------------------------------------------------------------------
-- REQUÊTE 12: VENTES DÉTAILLÉES (Vue Complète)
-- ------------------------------------------------------------------------------
-- Crée une vue complète de toutes les ventes avec toutes les informations

SELECT 
    v.ID_Vente,
    v.Date_Vente,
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
JOIN Produits p ON v.ID_Produit = p.ID_Produit
ORDER BY v.Date_Vente DESC;
GO

-- =============================================================================
-- EXPLICATION DES CLAUSES SQL UTILISÉES
-- =============================================================================
-- 
-- SELECT        : Sélectionne les colonnes à afficher
-- FROM          : Spécifie la table source
-- JOIN          : Combine des tables basées sur une relation
-- ON            : Condition de jointure
-- WHERE         : Filtre les lignes selon une condition
-- GROUP BY      : Regroupe les lignes par valeurs identiques
-- HAVING        : Filtre les groupes (après GROUP BY)
-- ORDER BY      : Trie les résultats
-- ASC/DESC      : Ordre croissant / décroissant
-- COUNT()       : Compte le nombre de lignes
-- SUM()         : Calcule la somme
-- AVG()         : Calcule la moyenne
-- MAX()/MIN()   : Retourne la valeur max/min
-- ROUND()       : Arrondit un nombre
-- YEAR()/MONTH(): Extrait l'année/mois d'une date
-- DATENAME()    : Retourne le nom du mois
-- 
-- =============================================================================
