# =============================================================================
# SCRIPT 3: ANALYSE EXPLORATOIRE DES DONNÉES (EDA)
# =============================================================================
# Ce script effectue une analyse exploratoire complète des ventes
# avec des statistiques descriptives et des visualisations
# =============================================================================

# Charger les packages
library(readxl)
library(dplyr)
library(ggplot2)
library(lubridate)
library(scales)

# ------------------------------------------------------------------------------
# ÉTAPE 1: Importer les données (si ce n'est pas déjà fait)
# ------------------------------------------------------------------------------
chemin_donnees <- "../data/"

clients <- read_excel(paste0(chemin_donnees, "01_Clients.xlsx"), sheet = "Clients", skip = 3)
produits <- read_excel(paste0(chemin_donnees, "02_Produits.xlsx"), sheet = "Produits", skip = 3)
ventes <- read_excel(paste0(chemin_donnees, "03_Ventes.xlsx"), sheet = "Ventes", skip = 3)

# Conversion des dates
ventes$Date_Vente <- as.Date(ventes$Date_Vente)
clients$Date_Inscription <- as.Date(clients$Date_Inscription)
produits$Date_Ajout <- as.Date(produits$Date_Ajout)

# ------------------------------------------------------------------------------
# ÉTAPE 2: Créer une table complète (jointures)
# ------------------------------------------------------------------------------
cat("=== CRÉATION DE LA TABLE COMPLÈTE ===\n")

ventes_complete <- ventes %>%
  left_join(clients, by = "ID_Client") %>%
  left_join(produits, by = "ID_Produit")

cat("✓ Table complète créée avec", nrow(ventes_complete), "lignes\n")

# ------------------------------------------------------------------------------
# ÉTAPE 3: KPIs PRINCIPAUX (Key Performance Indicators)
# ------------------------------------------------------------------------------
cat("\n=== KPIs PRINCIPAUX ===\n")

# CA Total
ca_total <- sum(ventes$Montant_Final)
cat("1. CHIFFRE D'AFFAIRES TOTAL:", format(ca_total, big.mark = " "), "FCFA\n")

# Nombre de ventes
nb_ventes <- nrow(ventes)
cat("2. NOMBRE DE VENTES:", nb_ventes, "\n")

# Panier moyen
panier_moyen <- ca_total / nb_ventes
cat("3. PANIER MOYEN:", round(panier_moyen, 0), "FCFA\n")

# Nombre de clients uniques
nb_clients <- n_distinct(ventes$ID_Client)
cat("4. CLIENTS UNIQUES:", nb_clients, "\n")

# Nombre de produits vendus
nb_produits_vendus <- n_distinct(ventes$ID_Produit)
cat("5. PRODUITS VENDUS:", nb_produits_vendus, "\n")

# Quantité totale vendue
qte_totale <- sum(ventes$Quantité)
cat("6. QUANTITÉ TOTALE VENDUE:", qte_totale, "unités\n")

# CA moyen par client
ca_par_client <- ca_total / nb_clients
cat("7. CA MOYEN PAR CLIENT:", round(ca_par_client, 0), "FCFA\n")

# ------------------------------------------------------------------------------
# ÉTAPE 4: ANALYSE TEMPORELLE
# ------------------------------------------------------------------------------
cat("\n=== ANALYSE TEMPORELLE ===\n")

# Extraire l'année et le mois
ventes_complete$Annee <- year(ventes_complete$Date_Vente)
ventes_complete$Mois <- month(ventes_complete$Date_Vente)
ventes_complete$Annee_Mois <- format(ventes_complete$Date_Vente, "%Y-%m")

# CA par année
ca_par_annee <- ventes_complete %>%
  group_by(Annee) %>%
  summarise(CA = sum(Montant_Final), .groups = 'drop')

cat("\nCA PAR ANNÉE:\n")
print(ca_par_annee)

# CA par mois (toutes années confondues)
ca_par_mois <- ventes_complete %>%
  group_by(Mois) %>%
  summarise(CA = sum(Montant_Final), .groups = 'drop') %>%
  arrange(Mois)

cat("\nCA PAR MOIS (moyenne sur les 2 années):\n")
print(ca_par_mois)

# ------------------------------------------------------------------------------
# ÉTAPE 5: ANALYSE PAR CATÉGORIE
# ------------------------------------------------------------------------------
cat("\n=== ANALYSE PAR CATÉGORIE DE PRODUIT ===\n")

ca_par_categorie <- ventes_complete %>%
  group_by(Catégorie) %>%
  summarise(
    CA = sum(Montant_Final),
    Quantité = sum(Quantité),
    Nombre_Ventes = n(),
    .groups = 'drop'
  ) %>%
  arrange(desc(CA))

cat("\n")
print(ca_par_categorie)

# ------------------------------------------------------------------------------
# ÉTAPE 6: ANALYSE PAR RÉGION
# ------------------------------------------------------------------------------
cat("\n=== ANALYSE PAR RÉGION ===\n")

ca_par_region <- ventes_complete %>%
  group_by(Région) %>%
  summarise(
    CA = sum(Montant_Final),
    Clients = n_distinct(ID_Client),
    .groups = 'drop'
  ) %>%
  arrange(desc(CA))

cat("\n")
print(ca_par_region)

# ------------------------------------------------------------------------------
# ÉTAPE 7: TOP 10 DES PRODUITS
# ------------------------------------------------------------------------------
cat("\n=== TOP 10 DES PRODUITS LES PLUS VENDUS ===\n")

top_produits <- ventes_complete %>%
  group_by(Nom_Produit) %>%
  summarise(
    CA = sum(Montant_Final),
    Quantité = sum(Quantité),
    .groups = 'drop'
  ) %>%
  arrange(desc(CA)) %>%
  head(10)

cat("\n")
print(top_produits)

# ------------------------------------------------------------------------------
# ÉTAPE 8: ANALYSE DES MODES DE PAIEMENT
# ------------------------------------------------------------------------------
cat("\n=== ANALYSE DES MODES DE PAIEMENT ===\n")

paiement_stats <- ventes %>%
  group_by(Mode_Paiement) %>%
  summarise(
    Nombre = n(),
    CA = sum(Montant_Final),
    Pourcentage = round(n() / nrow(ventes) * 100, 1),
    .groups = 'drop'
  ) %>%
  arrange(desc(Nombre))

cat("\n")
print(paiement_stats)

# ------------------------------------------------------------------------------
# ÉTAPE 9: SAUVEGARDER LES RÉSULTATS
# ------------------------------------------------------------------------------
cat("\n=== SAUVEGARDE DES RÉSULTATS ===\n")

# Créer une liste avec tous les résultats
resultats_analyse <- list(
  KPIs = data.frame(
    Indicateur = c("CA Total", "Nombre de Ventes", "Panier Moyen", 
                   "Clients Uniques", "Produits Vendus", "Quantité Totale"),
    Valeur = c(ca_total, nb_ventes, round(panier_moyen, 0), 
               nb_clients, nb_produits_vendus, qte_totale),
    Unite = c("FCFA", "", "FCFA", "", "", "unités")
  ),
  CA_par_Annee = ca_par_annee,
  CA_par_Categorie = ca_par_categorie,
  CA_par_Region = ca_par_region,
  Top_Produits = top_produits,
  Modes_Paiement = paiement_stats
)

# Sauvegarder en format RData (pour R)
save(resultats_analyse, file = "../data/resultats_analyse.RData")
cat("✓ Résultats sauvegardés dans 'resultats_analyse.RData'\n")

cat("\n=== ANALYSE EXPLORATOIRE TERMINÉE ===\n")
cat("Prochain script: 04_visualisations.R\n")
