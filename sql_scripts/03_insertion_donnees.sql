-- =============================================================================
-- SCRIPT SQL 3: INSERTION DES DONNÉES
-- =============================================================================
-- Ce script insère des données d'exemple dans les trois tables
-- En production, vous importeriez les données depuis les fichiers Excel
-- =============================================================================

USE Ventes_Cameroun;
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 1: INSÉRER LES CLIENTS
-- ------------------------------------------------------------------------------

INSERT INTO Clients (ID_Client, Nom, Prenom, Email, Telephone, Ville, Region, Date_Inscription, Type_Client)
VALUES 
('CLT1000', 'Nkoulou', 'Jean', 'jean.nkoulou@email.cm', '675123456', 'Douala', 'Littoral', '2022-03-15', 'Particulier'),
('CLT1001', 'Etoundi', 'Marie', 'marie.etoundi@email.cm', '676234567', 'Yaoundé', 'Centre', '2022-05-20', 'Particulier'),
('CLT1002', 'Fotso', 'Paul', 'paul.fotso@email.cm', '677345678', 'Bafoussam', 'Ouest', '2022-07-10', 'Entreprise'),
('CLT1003', 'Kamdem', 'Grace', 'grace.kamdem@email.cm', '678456789', 'Bamenda', 'Nord-Ouest', '2022-09-05', 'Particulier'),
('CLT1004', 'Tchinda', 'Emmanuel', 'emmanuel.tchinda@email.cm', '679567890', 'Garoua', 'Nord', '2022-11-12', 'Particulier'),
('CLT1005', 'Mba', 'Françoise', 'francoise.mba@email.cm', '680678901', 'Maroua', 'Extrême-Nord', '2023-01-08', 'Particulier'),
('CLT1006', 'Owona', 'Joseph', 'joseph.owona@email.cm', '681789012', 'Ngaoundéré', 'Adamaoua', '2023-02-14', 'Entreprise'),
('CLT1007', 'Njoya', 'Catherine', 'catherine.njoya@email.cm', '682890123', 'Bertoua', 'Est', '2023-04-22', 'Particulier'),
('CLT1008', 'Biya', 'Pierre', 'pierre.biya@email.cm', '683901234', 'Ebolowa', 'Sud', '2023-06-30', 'Particulier'),
('CLT1009', 'Muna', 'Agnes', 'agnes.muna@email.cm', '684012345', 'Buea', 'Sud-Ouest', '2023-08-18', 'Particulier');
GO

PRINT '10 clients insérés avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 2: INSÉRER LES PRODUITS
-- ------------------------------------------------------------------------------

INSERT INTO Produits (ID_Produit, Nom_Produit, Categorie, Prix_Unitaire, Cout_Unitaire, Stock_Disponible, Seuil_Alerte, Fournisseur, Date_Ajout)
VALUES 
('PRD001', 'Café Arabica 250g', 'Boissons', 3500, 2100, 150, 30, 'Café du Cameroun', '2023-01-15'),
('PRD002', 'Cacao en Poudre 500g', 'Boissons', 4200, 2500, 80, 20, 'Chocolaterie du Cameroun', '2023-01-20'),
('PRD003', 'Huile de Palme 1L', 'Alimentation', 2800, 1680, 200, 50, 'Socapalm', '2023-02-01'),
('PRD004', 'Bananes Plantain (kg)', 'Alimentation', 800, 480, 500, 100, 'Coopérative Agricole', '2023-02-10'),
('PRD005', 'Manioc Frais (kg)', 'Alimentation', 600, 360, 400, 80, 'Coopérative Agricole', '2023-02-15'),
('PRD006', 'Tissu Wax Authentique', 'Textile', 15000, 9000, 60, 15, 'CICAM', '2023-03-01'),
('PRD007', 'Pagne Traditionnel', 'Textile', 12000, 7200, 45, 10, 'CICAM', '2023-03-05'),
('PRD008', 'Bois de Construction (m³)', 'Matériaux', 85000, 51000, 25, 5, 'Rougier Cameroun', '2023-03-15'),
('PRD009', 'Ciment CPJ 42.5 (50kg)', 'Matériaux', 7200, 4320, 300, 60, 'Cimencam', '2023-04-01'),
('PRD010', 'Fer à Béton 12mm (barre)', 'Matériaux', 8500, 5100, 150, 30, 'Alucam', '2023-04-10');
GO

PRINT '10 produits insérés avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 3: INSÉRER LES VENTES
-- ------------------------------------------------------------------------------

INSERT INTO Ventes (ID_Vente, Date_Vente, ID_Client, ID_Produit, Quantite, Prix_Unitaire, Montant_Total, Remise, Montant_Final, Mode_Paiement, Vendeur)
VALUES 
('VTE202300001', '2023-05-10', 'CLT1000', 'PRD001', 5, 3500, 17500, '0%', 17500, 'Espèces', 'Kouam'),
('VTE202300002', '2023-05-12', 'CLT1001', 'PRD003', 10, 2800, 28000, '5%', 26600, 'Mobile Money', 'Mballa'),
('VTE202300003', '2023-05-15', 'CLT1002', 'PRD006', 3, 15000, 45000, '0%', 45000, 'Virement', 'Ngon'),
('VTE202300004', '2023-06-02', 'CLT1003', 'PRD009', 20, 7200, 144000, '10%', 129600, 'Carte Bancaire', 'Tchaptchet'),
('VTE202300005', '2023-06-08', 'CLT1000', 'PRD002', 2, 4200, 8400, '0%', 8400, 'Espèces', 'Kouam'),
('VTE202300006', '2023-06-20', 'CLT1004', 'PRD004', 50, 800, 40000, '0%', 40000, 'Mobile Money', 'Eboa'),
('VTE202300007', '2023-07-05', 'CLT1005', 'PRD007', 4, 12000, 48000, '5%', 45600, 'Chèque', 'Mballa'),
('VTE202300008', '2023-07-15', 'CLT1006', 'PRD008', 2, 85000, 170000, '0%', 170000, 'Virement', 'Ngon'),
('VTE202300009', '2023-08-01', 'CLT1007', 'PRD010', 15, 8500, 127500, '10%', 114750, 'Carte Bancaire', 'Tchaptchet'),
('VTE202300010', '2023-08-10', 'CLT1008', 'PRD005', 30, 600, 18000, '0%', 18000, 'Espèces', 'Eboa');
GO

PRINT '10 ventes insérées avec succès!';
GO

-- ------------------------------------------------------------------------------
-- ÉTAPE 4: VÉRIFIER LES DONNÉES INSÉRÉES
-- ------------------------------------------------------------------------------

-- Compter les enregistrements
SELECT 'Clients' AS Table_Name, COUNT(*) AS Nombre_Enregistrements FROM Clients
UNION ALL
SELECT 'Produits', COUNT(*) FROM Produits
UNION ALL
SELECT 'Ventes', COUNT(*) FROM Ventes;
GO

-- Afficher un aperçu des ventes avec jointures
SELECT 
    v.ID_Vente,
    v.Date_Vente,
    c.Nom + ' ' + c.Prenom AS Client,
    c.Ville,
    p.Nom_Produit,
    p.Categorie,
    v.Quantite,
    v.Montant_Final,
    v.Mode_Paiement
FROM Ventes v
JOIN Clients c ON v.ID_Client = c.ID_Client
JOIN Produits p ON v.ID_Produit = p.ID_Produit
ORDER BY v.Date_Vente;
GO

-- =============================================================================
-- EXPLICATION POUR DÉBUTANTS
-- =============================================================================
-- 
-- COMMANDE INSERT INTO:
--   INSERT INTO NomTable (colonne1, colonne2, ...)
--   VALUES (valeur1, valeur2, ...);
--
-- RÈGLES IMPORTANTES:
--   - L'ordre des valeurs doit correspondre à l'ordre des colonnes
--   - Les chaînes de caractères sont entre apostrophes simples: 'texte'
--   - Les dates sont au format: 'YYYY-MM-DD'
--   - Les nombres décimaux utilisent le point: 1234.56
--
-- IMPORT MASSIF (en production):
--   Pour importer les vraies données depuis Excel, utilisez:
--   - L'assistant d'importation de SQL Server
--   - Ou la commande: BULK INSERT
--   - Ou SSIS (SQL Server Integration Services)
--
-- =============================================================================
