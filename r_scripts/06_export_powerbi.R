# =============================================================================
# SCRIPT 6: PRÉPARATION DES DONNÉES POUR POWER BI
# =============================================================================
# Ce script prépare et exporte les données dans un format optimal
# pour l'importation dans Power BI
# =============================================================================

# Charger les packages
library(readxl)
library(dplyr)
library(lubridate)
library(writexl)

# ------------------------------------------------------------------------------
# ÉTAPE 1: IMPORTER TOUTES LES DONNÉES
# ------------------------------------------------------------------------------
cat("=== IMPORTATION DES DONNÉES ===\n\n")

chemin_donnees <- "../data/"

clients <- read_excel(paste0(chemin_donnees, "01_Clients.xlsx"), sheet = "Clients", skip = 3)
produits <- read_excel(paste0(chemin_donnees, "02_Produits.xlsx"), sheet = "Produits", skip = 3)
ventes <- read_excel(paste0(chemin_donnees, "03_Ventes.xlsx"), sheet = "Ventes", skip = 3)

# Conversion des dates
ventes$Date_Vente <- as.Date(ventes$Date_Vente)
clients$Date_Inscription <- as.Date(clients$Date_Inscription)
produits$Date_Ajout <- as.Date(produits$Date_Ajout)

cat("✓ Données importées avec succès\n")

# ------------------------------------------------------------------------------
# ÉTAPE 2: CRÉER LA TABLE DES FAITS (Ventes détaillées)
# ------------------------------------------------------------------------------
cat("\n=== CRÉATION DE LA TABLE DES FAITS ===\n\n")

# Joindre toutes les tables pour créer une vue complète
table_faits <- ventes %>%
  left_join(clients, by = "ID_Client") %>%
  left_join(produits, by = "ID_Produit") %>%
  mutate(
    # Ajouter des colonnes calculées pour l'analyse temporelle
    Annee = year(Date_Vente),
    Mois = month(Date_Vente),
    Nom_Mois = month(Date_Vente, label = TRUE, abbr = FALSE),
    Trimestre = quarter(Date_Vente),
    Jour_Semaine = wday(Date_Vente, label = TRUE, abbr = FALSE),
    Semaine = week(Date_Vente),
    
    # Calculer la marge bénéficiaire
    Marge = Montant_Final - (Quantité * Coût_Unitaire),
    
    # Calculer le taux de remise
    Taux_Remise = as.numeric(gsub("%", "", Remise)),
    
    # Catégoriser le montant
    Categorie_Montant = case_when(
      Montant_Final < 10000 ~ "Petit",
      Montant_Final < 50000 ~ "Moyen",
      Montant_Final < 100000 ~ "Grand",
      TRUE ~ "Très Grand"
    )
  )

cat("✓ Table des faits créée\n")
cat("  Nombre de lignes:", nrow(table_faits), "\n")
cat("  Nombre de colonnes:", ncol(table_faits), "\n")

# ------------------------------------------------------------------------------
# ÉTAPE 3: CRÉER LES TABLES DIMENSIONS
# ------------------------------------------------------------------------------
cat("\n=== CRÉATION DES TABLES DIMENSIONS ===\n\n")

# Table Dimension Temps
dim_temps <- ventes %>%
  select(Date_Vente) %>%
  distinct() %>%
  arrange(Date_Vente) %>%
  mutate(
    ID_Date = as.integer(format(Date_Vente, "%Y%m%d")),
    Annee = year(Date_Vente),
    Mois = month(Date_Vente),
    Nom_Mois = month(Date_Vente, label = TRUE, abbr = FALSE),
    Trimestre = quarter(Date_Vente),
    Nom_Trimestre = paste0("T", Trimestre, "-", Annee),
    Jour = day(Date_Vente),
    Jour_Semaine = wday(Date_Vente, label = TRUE, abbr = FALSE),
    Semaine = week(Date_Vente),
    Est_Weekend = ifelse(Jour_Semaine %in% c("Sam", "Dim"), "Oui", "Non")
  )

cat("✓ Dimension Temps créée\n")

# Table Dimension Client (enrichie)
dim_client <- clients %>%
  mutate(
    Anciennete_Jours = as.numeric(Sys.Date() - Date_Inscription),
    Categorie_Client = case_when(
      Anciennete_Jours < 365 ~ "Nouveau",
      Anciennete_Jours < 730 ~ "Régulier",
      TRUE ~ "Fidèle"
    )
  )

cat("✓ Dimension Client créée\n")

# Table Dimension Produit (enrichie)
dim_produit <- produits %>%
  mutate(
    Marge_Unitaire = Prix_Unitaire - Coût_Unitaire,
    Taux_Marge = round(Marge_Unitaire / Prix_Unitaire * 100, 2),
    Statut_Stock = case_when(
      Stock_Disponible <= Seuil_Alerte ~ "Stock Faible",
      Stock_Disponible <= Seuil_Alerte * 2 ~ "Stock Moyen",
      TRUE ~ "Stock Élevé"
    )
  )

cat("✓ Dimension Produit créée\n")

# ------------------------------------------------------------------------------
# ÉTAPE 4: CRÉER DES TABLES D'AGRÉGATION
# ------------------------------------------------------------------------------
cat("\n=== CRÉATION DES TABLES D'AGRÉGATION ===\n\n")

# Agrégation par mois
agregat_mensuel <- table_faits %>%
  group_by(Annee, Nom_Mois, Mois) %>%
  summarise(
    CA_Total = sum(Montant_Final),
    Quantite_Totale = sum(Quantité),
    Nombre_Ventes = n(),
    Panier_Moyen = mean(Montant_Final),
    Marge_Totale = sum(Marge, na.rm = TRUE),
    .groups = 'drop'
  ) %>%
  arrange(Annee, Mois)

cat("✓ Agrégation mensuelle créée\n")

# Agrégation par catégorie et région
agregat_cat_region <- table_faits %>%
  group_by(Catégorie, Région) %>%
  summarise(
    CA_Total = sum(Montant_Final),
    Quantite_Totale = sum(Quantité),
    Nombre_Ventes = n(),
    .groups = 'drop'
  )

cat("✓ Agrégation catégorie/région créée\n")

# Top clients
top_clients <- table_faits %>%
  group_by(ID_Client, Nom, Prenom, Ville, Région) %>%
  summarise(
    CA_Total = sum(Montant_Final),
    Nombre_Achats = n(),
    Quantite_Totale = sum(Quantité),
    Dernier_Achat = max(Date_Vente),
    .groups = 'drop'
  ) %>%
  arrange(desc(CA_Total))

cat("✓ Table top clients créée\n")

# ------------------------------------------------------------------------------
# ÉTAPE 5: EXPORTER VERS EXCEL (pour Power BI)
# ------------------------------------------------------------------------------
cat("\n=== EXPORT VERS EXCEL ===\n\n")

# Créer un fichier Excel avec plusieurs feuilles
powerbi_data <- list(
  "Table_Faits" = table_faits,
  "Dim_Temps" = dim_temps,
  "Dim_Client" = dim_client,
  "Dim_Produit" = dim_produit,
  "Agregat_Mensuel" = agregat_mensuel,
  "Agregat_Cat_Region" = agregat_cat_region,
  "Top_Clients" = top_clients
)

# Sauvegarder
write_xlsx(powerbi_data, path = "../powerbi/donnees_powerbi.xlsx")

cat("✓ Fichier Excel créé: powerbi/donnees_powerbi.xlsx\n")
cat("  Contient 7 feuilles:\n")
cat("    - Table_Faits: Données détaillées des ventes\n")
cat("    - Dim_Temps: Dimension temporelle\n")
cat("    - Dim_Client: Dimension client enrichie\n")
cat("    - Dim_Produit: Dimension produit enrichie\n")
cat("    - Agregat_Mensuel: Données agrégées par mois\n")
cat("    - Agregat_Cat_Region: Données par catégorie et région\n")
cat("    - Top_Clients: Classement des meilleurs clients\n")

# ------------------------------------------------------------------------------
# ÉTAPE 6: EXPORTER VERS CSV (alternative)
# ------------------------------------------------------------------------------
cat("\n=== EXPORT VERS CSV ===\n\n")

# Créer un dossier pour les CSV
if (!dir.exists("../powerbi/csv_export")) {
  dir.create("../powerbi/csv_export")
}

# Exporter chaque table en CSV
write.csv(table_faits, "../powerbi/csv_export/table_faits.csv", row.names = FALSE)
write.csv(dim_temps, "../powerbi/csv_export/dim_temps.csv", row.names = FALSE)
write.csv(dim_client, "../powerbi/csv_export/dim_client.csv", row.names = FALSE)
write.csv(dim_produit, "../powerbi/csv_export/dim_produit.csv", row.names = FALSE)
write.csv(agregat_mensuel, "../powerbi/csv_export/agregat_mensuel.csv", row.names = FALSE)

cat("✓ Fichiers CSV exportés dans powerbi/csv_export/\n")

# ------------------------------------------------------------------------------
# ÉTAPE 7: CRÉER UN FICHIER DE MÉTADONNÉES
# ------------------------------------------------------------------------------
cat("\n=== CRÉATION DES MÉTADONNÉES ===\n\n")

metadata <- data.frame(
  Table = c("Table_Faits", "Dim_Temps", "Dim_Client", "Dim_Produit", 
            "Agregat_Mensuel", "Agregat_Cat_Region", "Top_Clients"),
  Description = c(
    "Données de vente détaillées avec toutes les jointures",
    "Dimension temporelle pour l'analyse par période",
    "Informations clients avec catégorisation",
    "Informations produits avec marges",
    "Données agrégées par mois et année",
    "Données agrégées par catégorie et région",
    "Classement des clients par chiffre d'affaires"
  ),
  Nombre_Lignes = c(
    nrow(table_faits), nrow(dim_temps), nrow(dim_client), nrow(dim_produit),
    nrow(agregat_mensuel), nrow(agregat_cat_region), nrow(top_clients)
  ),
  Nombre_Colonnes = c(
    ncol(table_faits), ncol(dim_temps), ncol(dim_client), ncol(dim_produit),
    ncol(agregat_mensuel), ncol(agregat_cat_region), ncol(top_clients)
  )
)

write.csv(metadata, "../powerbi/metadata.csv", row.names = FALSE)

cat("✓ Fichier de métadonnées créé: powerbi/metadata.csv\n")

# ------------------------------------------------------------------------------
# RÉSUMÉ
# ------------------------------------------------------------------------------
cat("\n=================================================================\n")
cat("EXPORTATION TERMINÉE AVEC SUCCÈS!\n")
cat("=================================================================\n\n")

cat("Fichiers créés pour Power BI:\n")
cat("-----------------------------\n")
cat("1. powerbi/donnees_powerbi.xlsx (fichier principal)\n")
cat("2. powerbi/csv_export/ (dossier avec fichiers CSV)\n")
cat("3. powerbi/metadata.csv (description des tables)\n\n")

cat("Prochaine étape:\n")
cat("----------------\n")
cat("Ouvrir Power BI Desktop et importer 'donnees_powerbi.xlsx'\n")
cat("Voir le guide dans: docs/guide_powerbi.md\n")
