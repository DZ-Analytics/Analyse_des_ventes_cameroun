# =============================================================================
# SCRIPT 5: CONNEXION R À MICROSOFT SQL SERVER
# =============================================================================
# Ce script montre comment connecter R à SQL Server pour:
# - Importer des données depuis SQL Server
# - Exporter des données vers SQL Server
# - Exécuter des requêtes SQL directement depuis R
# =============================================================================

# Charger les packages nécessaires
library(DBI)        # Interface de base de données
library(odbc)       # Connexion ODBC
library(readxl)     # Pour lire les fichiers Excel

# ------------------------------------------------------------------------------
# ÉTAPE 1: CONFIGURATION DE LA CONNEXION
# ------------------------------------------------------------------------------
cat("=== CONFIGURATION DE LA CONNEXION SQL SERVER ===\n\n")

# Méthode 1: Connexion avec DSN (Data Source Name)
# Vous devez d'abord créer un DSN dans Windows:
# Panneau de configuration → Outils d'administration → Sources de données ODBC

# conn <- dbConnect(odbc::odbc(), "Nom_de_votre_DSN")

# Méthode 2: Connexion directe avec les paramètres
cat("Méthode 2: Connexion directe (recommandée)\n")
cat("-------------------------------------------\n")

# REMPLACEZ ces valeurs par vos informations de connexion
config <- list(
  server = "VOTRE_SERVEUR_SQL",      # Ex: "localhost" ou "192.168.1.100"
  database = "Ventes_Cameroun",       # Nom de votre base de données
  uid = "votre_nom_utilisateur",      # Nom d'utilisateur SQL
  pwd = "votre_mot_de_passe"          # Mot de passe
)

# Créer la chaîne de connexion
connection_string <- paste0(
  "Driver={SQL Server};",
  "Server=", config$server, ";",
  "Database=", config$database, ";",
  "UID=", config$uid, ";",
  "PWD=", config$pwd, ";"
)

cat("Chaîne de connexion créée\n")
cat("(Les informations sensibles sont masquées)\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 2: ÉTABLIR LA CONNEXION
# ------------------------------------------------------------------------------
cat("=== CONNEXION À LA BASE DE DONNÉES ===\n\n")

cat("Code pour établir la connexion:\n")
cat("--------------------------------\n")
cat("conn <- dbConnect(\n")
cat("  odbc::odbc(),\n")
cat("  .connection_string = connection_string\n")
cat(")\n\n")

# Décommentez pour vous connecter:
# conn <- dbConnect(odbc::odbc(), .connection_string = connection_string)
# cat("✓ Connexion établie avec succès!\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 3: VÉRIFIER LA CONNEXION
# ------------------------------------------------------------------------------
cat("=== VÉRIFICATION DE LA CONNEXION ===\n\n")

cat("Pour vérifier la connexion, exécutez:\n")
cat("--------------------------------------\n")
cat("dbIsValid(conn)  # Retourne TRUE si connecté\n")
cat("dbListTables(conn)  # Liste les tables disponibles\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 4: IMPORTER DES DONNÉES DEPUIS SQL SERVER
# ------------------------------------------------------------------------------
cat("=== IMPORTER DES DONNÉES DEPUIS SQL SERVER ===\n\n")

cat("Méthode 1: Lire une table complète\n")
cat("-----------------------------------\n")
cat("clients_sql <- dbReadTable(conn, 'Clients')\n")
cat("produits_sql <- dbReadTable(conn, 'Produits')\n")
cat("ventes_sql <- dbReadTable(conn, 'Ventes')\n\n")

cat("Méthode 2: Exécuter une requête SQL\n")
cat("-----------------------------------\n")
cat("requete <- \"\n")
cat("  SELECT c.Nom, c.Ville, v.Date_Vente, v.Montant_Final\n")
cat("  FROM Ventes v\n")
cat("  JOIN Clients c ON v.ID_Client = c.ID_Client\n")
cat("  WHERE v.Montant_Final > 50000\n")
cat("\"\n\n")
cat("resultat <- dbGetQuery(conn, requete)\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 5: EXPORTER DES DONNÉES VERS SQL SERVER
# ------------------------------------------------------------------------------
cat("=== EXPORTER DES DONNÉES VERS SQL SERVER ===\n\n")

cat("Étape A: Lire les données Excel dans R\n")
cat("---------------------------------------\n")

# Lire les fichiers Excel
clients <- read_excel("../data/01_Clients.xlsx", sheet = "Clients", skip = 3)
produits <- read_excel("../data/02_Produits.xlsx", sheet = "Produits", skip = 3)
ventes <- read_excel("../data/03_Ventes.xlsx", sheet = "Ventes", skip = 3)

cat("✓ Données Excel chargées dans R\n\n")

cat("Étape B: Créer les tables dans SQL Server\n")
cat("------------------------------------------\n")
cat("dbWriteTable(conn, 'Clients', clients, overwrite = TRUE)\n")
cat("dbWriteTable(conn, 'Produits', produits, overwrite = TRUE)\n")
cat("dbWriteTable(conn, 'Ventes', ventes, overwrite = TRUE)\n\n")

cat("Paramètres importants:\n")
cat("  - overwrite = TRUE  : Remplace la table existante\n")
cat("  - append = TRUE     : Ajoute à la table existante\n")
cat("  - row.names = FALSE : N'inclut pas les noms de lignes\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 6: EXÉCUTER DES REQUÊTES SQL COMPLEXES
# ------------------------------------------------------------------------------
cat("=== EXEMPLES DE REQUÊTES SQL DEPUIS R ===\n\n")

cat("Exemple 1: CA total par catégorie\n")
cat("----------------------------------\n")
cat("requete_ca_categorie <- \"\n")
cat("SELECT \n")
cat("  p.Categorie,\n")
cat("  SUM(v.Montant_Final) as CA_Total,\n")
cat("  COUNT(*) as Nombre_Ventes\n")
cat("FROM Ventes v\n")
cat("JOIN Produits p ON v.ID_Produit = p.ID_Produit\n")
cat("GROUP BY p.Categorie\n")
cat("ORDER BY CA_Total DESC\n")
cat("\"\n\n")

cat("ca_categorie <- dbGetQuery(conn, requete_ca_categorie)\n\n")

cat("Exemple 2: Top 10 clients\n")
cat("--------------------------\n")
cat("requete_top_clients <- \"\n")
cat("SELECT TOP 10\n")
cat("  c.ID_Client,\n")
cat("  c.Nom,\n")
cat("  c.Prenom,\n")
cat("  SUM(v.Montant_Final) as CA_Client\n")
cat("FROM Ventes v\n")
cat("JOIN Clients c ON v.ID_Client = c.ID_Client\n")
cat("GROUP BY c.ID_Client, c.Nom, c.Prenom\n")
cat("ORDER BY CA_Client DESC\n")
cat("\"\n\n")

# ------------------------------------------------------------------------------
# ÉTAPE 7: FERMER LA CONNEXION
# ------------------------------------------------------------------------------
cat("=== FERMER LA CONNEXION ===\n\n")

cat("IMPORTANT: Toujours fermer la connexion à la fin!\n")
cat("-------------------------------------------------\n")
cat("dbDisconnect(conn)\n\n")

cat("Vérification:\n")
cat("dbIsValid(conn)  # Doit retourner FALSE\n\n")

# ------------------------------------------------------------------------------
# RÉSUMÉ
# ------------------------------------------------------------------------------
cat("=== RÉSUMÉ DES COMMANDES ESSENTIELLES ===\n\n")

cat("1. CONNEXION:\n")
cat("   conn <- dbConnect(odbc::odbc(), .connection_string = \"...\")\n\n")

cat("2. LIRE UNE TABLE:\n")
cat("   data <- dbReadTable(conn, 'NomTable')\n\n")

cat("3. EXÉCUTER UNE REQUÊTE:\n")
cat("   result <- dbGetQuery(conn, 'SELECT * FROM Table')\n\n")

cat("4. ÉCRIRE UNE TABLE:\n")
cat("   dbWriteTable(conn, 'NomTable', dataframe, overwrite = TRUE)\n\n")

cat("5. LISTER LES TABLES:\n")
cat("   dbListTables(conn)\n\n")

cat("6. FERMER LA CONNEXION:\n")
cat("   dbDisconnect(conn)\n\n")

cat("=================================================================\n")
cat("PROCHAIN SCRIPT: 06_export_powerbi.R\n")
cat("=================================================================\n")
