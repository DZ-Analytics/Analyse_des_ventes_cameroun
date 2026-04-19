# =============================================================================
# SCRIPT 2: IMPORTATION DES DONNÉES EXCEL DANS R
# =============================================================================
# Ce script montre comment importer les 3 bases de données Excel dans R
# et effectuer des vérifications de base
# =============================================================================

# Charger les packages nécessaires
library(readxl)    # Pour lire les fichiers Excel
library(dplyr)     # Pour la manipulation de données
library(lubridate) # Pour les dates

# ------------------------------------------------------------------------------
# ÉTAPE 1: Définir le chemin vers les données
# ------------------------------------------------------------------------------
# Modifier ce chemin selon l'emplacement de votre dossier sur votre ordinateur
# Exemple Windows: "C:/Users/VotreNom/Documents/Portfolio-Ventes-Cameroun/data/"
# Exemple Mac/Linux: "/Users/VotreNom/Documents/Portfolio-Ventes-Cameroun/data/"

chemin_donnees <- "../data/"  # Chemin relatif (si vous êtes dans r_scripts/)

# ------------------------------------------------------------------------------
# ÉTAPE 2: Importer les données Clients
# ------------------------------------------------------------------------------
cat("Importation de la base Clients...\n")

clients <- read_excel(
  path = paste0(chemin_donnees, "01_Clients.xlsx"),
  sheet = "Clients",           # Nom de la feuille Excel
  skip = 3,                    # Sauter les 3 premières lignes (titre)
  col_names = TRUE             # La ligne 4 contient les noms de colonnes
)

# Afficher un aperçu
cat("✓ Clients importés avec succès!\n")
cat("  Nombre de clients:", nrow(clients), "\n")
cat("  Nombre de colonnes:", ncol(clients), "\n")
cat("\nAperçu des 5 premiers clients:\n")
print(head(clients, 5))

# ------------------------------------------------------------------------------
# ÉTAPE 3: Importer les données Produits
# ------------------------------------------------------------------------------
cat("\n\nImportation de la base Produits...\n")

produits <- read_excel(
  path = paste0(chemin_donnees, "02_Produits.xlsx"),
  sheet = "Produits",
  skip = 3,
  col_names = TRUE
)

cat("✓ Produits importés avec succès!\n")
cat("  Nombre de produits:", nrow(produits), "\n")
cat("  Nombre de colonnes:", ncol(produits), "\n")
cat("\nAperçu des 5 premiers produits:\n")
print(head(produits, 5))

# ------------------------------------------------------------------------------
# ÉTAPE 4: Importer les données Ventes
# ------------------------------------------------------------------------------
cat("\n\nImportation de la base Ventes...\n")

ventes <- read_excel(
  path = paste0(chemin_donnees, "03_Ventes.xlsx"),
  sheet = "Ventes",
  skip = 3,
  col_names = TRUE
)

cat("✓ Ventes importées avec succès!\n")
cat("  Nombre de transactions:", nrow(ventes), "\n")
cat("  Nombre de colonnes:", ncol(ventes), "\n")
cat("\nAperçu des 5 premières ventes:\n")
print(head(ventes, 5))

# ------------------------------------------------------------------------------
# ÉTAPE 5: Vérification et conversion des types de données
# ------------------------------------------------------------------------------
cat("\n\n=== VÉRIFICATION DES TYPES DE DONNÉES ===\n")

# Convertir la date en format Date
ventes$Date_Vente <- as.Date(ventes$Date_Vente)
clients$Date_Inscription <- as.Date(clients$Date_Inscription)
produits$Date_Ajout <- as.Date(produits$Date_Ajout)

cat("✓ Dates converties au format Date\n")

# Vérifier les types
cat("\nTypes de données dans 'ventes':\n")
print(str(ventes))

# ------------------------------------------------------------------------------
# ÉTAPE 6: Statistiques de base
# ------------------------------------------------------------------------------
cat("\n\n=== STATISTIQUES DE BASE ===\n")

cat("\n1. PÉRIODE DES VENTES:\n")
cat("   Date de début:", min(ventes$Date_Vente), "\n")
cat("   Date de fin:", max(ventes$Date_Vente), "\n")
cat("   Nombre de jours:", as.numeric(max(ventes$Date_Vente) - min(ventes$Date_Vente)), "jours\n")

cat("\n2. CHIFFRE D'AFFAIRES TOTAL:\n")
ca_total <- sum(ventes$Montant_Final, na.rm = TRUE)
cat("   Total:", format(ca_total, big.mark = " ", scientific = FALSE), "FCFA\n")

cat("\n3. NOMBRE DE TRANSACTIONS:\n")
cat("   Total:", nrow(ventes), "ventes\n")
cat("   Panier moyen:", round(ca_total / nrow(ventes), 0), "FCFA\n")

cat("\n4. RÉPARTITION PAR MODE DE PAIEMENT:\n")
table_paiement <- table(ventes$Mode_Paiement)
print(table_paiement)

cat("\n\n=== IMPORTATION TERMINÉE ===\n")
cat("Les données sont prêtes pour l'analyse!\n")
cat("Prochain script: 03_analyse_exploratoire.R\n")
