# =============================================================================
# SCRIPT 4: CRÉATION DES VISUALISATIONS AVEC GGPLOT2
# =============================================================================
# Ce script crée les meilleurs graphiques pour présenter les KPIs
# Tous les graphiques sont sauvegardés dans le dossier images/
# =============================================================================

# Charger les packages
library(readxl)
library(dplyr)
library(ggplot2)
library(lubridate)
library(scales)

# Créer le dossier de sortie pour les graphiques
if (!dir.exists("../images")) {
  dir.create("../images")
}

# ------------------------------------------------------------------------------
# ÉTAPE 1: Importer les données
# ------------------------------------------------------------------------------
chemin_donnees <- "../data/"

clients <- read_excel(paste0(chemin_donnees, "01_Clients.xlsx"), sheet = "Clients", skip = 3)
produits <- read_excel(paste0(chemin_donnees, "02_Produits.xlsx"), sheet = "Produits", skip = 3)
ventes <- read_excel(paste0(chemin_donnees, "03_Ventes.xlsx"), sheet = "Ventes", skip = 3)

ventes$Date_Vente <- as.Date(ventes$Date_Vente)

# Table complète
ventes_complete <- ventes %>%
  left_join(clients, by = "ID_Client") %>%
  left_join(produits, by = "ID_Produit")

# Ajouter les colonnes temporelles
ventes_complete$Annee <- year(ventes_complete$Date_Vente)
ventes_complete$Mois <- month(ventes_complete$Date_Vente, label = TRUE, abbr = TRUE)
ventes_complete$Annee_Mois <- format(ventes_complete$Date_Vente, "%Y-%m")

# ------------------------------------------------------------------------------
# GRAPHIQUE 1: ÉVOLUTION DU CA PAR MOIS (Série temporelle)
# ------------------------------------------------------------------------------
cat("Création du graphique 1: Évolution du CA...\n")

ca_mensuel <- ventes_complete %>%
  group_by(Annee_Mois) %>%
  summarise(CA = sum(Montant_Final) / 1000000, .groups = 'drop')  # En millions

g1 <- ggplot(ca_mensuel, aes(x = Annee_Mois, y = CA, group = 1)) +
  geom_line(color = "#1F4E79", size = 1.2) +
  geom_point(color = "#1F4E79", size = 3) +
  labs(
    title = "Évolution du Chiffre d'Affaires",
    subtitle = "Période: Janvier 2023 - Décembre 2024",
    x = "Mois",
    y = "CA (Millions FCFA)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.text.x = element_text(angle = 45, hjust = 1),
    axis.title = element_text(size = 12),
    panel.grid.minor = element_blank()
  )

ggsave("../images/01_evolution_ca.png", g1, width = 12, height = 6, dpi = 300)
cat("✓ Graphique 1 sauvegardé: 01_evolution_ca.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 2: RÉPARTITION DU CA PAR CATÉGORIE (Camembert)
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 2: Répartition par catégorie...\n")

ca_categorie <- ventes_complete %>%
  group_by(Catégorie) %>%
  summarise(CA = sum(Montant_Final), .groups = 'drop') %>%
  mutate(Pourcentage = CA / sum(CA) * 100) %>%
  arrange(desc(CA))

g2 <- ggplot(ca_categorie, aes(x = "", y = CA, fill = Catégorie)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  geom_text(aes(label = paste0(round(Pourcentage, 1), "%")), 
            position = position_stack(vjust = 0.5), size = 4) +
  scale_fill_brewer(palette = "Set3") +
  labs(
    title = "Répartition du CA par Catégorie de Produit",
    subtitle = "En pourcentage du chiffre d'affaires total"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    legend.position = "right"
  )

ggsave("../images/02_repartition_categorie.png", g2, width = 10, height = 8, dpi = 300)
cat("✓ Graphique 2 sauvegardé: 02_repartition_categorie.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 3: TOP 10 PRODUITS (Barres horizontales)
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 3: Top 10 produits...\n")

top10_produits <- ventes_complete %>%
  group_by(Nom_Produit) %>%
  summarise(CA = sum(Montant_Final) / 1000, .groups = 'drop') %>%  # En milliers
  arrange(desc(CA)) %>%
  head(10)

g3 <- ggplot(top10_produits, aes(x = reorder(Nom_Produit, CA), y = CA)) +
  geom_bar(stat = "identity", fill = "#2E75B6") +
  geom_text(aes(label = paste0(round(CA, 0), "k")), hjust = -0.1, size = 3.5) +
  coord_flip() +
  labs(
    title = "Top 10 des Produits les Plus Vendus",
    subtitle = "Chiffre d'affaires en milliers de FCFA",
    x = "Produit",
    y = "CA (Milliers FCFA)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.title = element_text(size = 12),
    panel.grid.minor = element_blank()
  )

ggsave("../images/03_top10_produits.png", g3, width = 12, height = 8, dpi = 300)
cat("✓ Graphique 3 sauvegardé: 03_top10_produits.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 4: CA PAR RÉGION (Barres verticales)
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 4: CA par région...\n")

ca_region <- ventes_complete %>%
  group_by(Région) %>%
  summarise(CA = sum(Montant_Final) / 1000000, .groups = 'drop') %>%  # En millions
  arrange(desc(CA))

g4 <- ggplot(ca_region, aes(x = reorder(Région, -CA), y = CA, fill = CA)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(CA, 1), "M")), vjust = -0.5, size = 4) +
  scale_fill_gradient(low = "#9DC3E6", high = "#1F4E79") +
  labs(
    title = "Chiffre d'Affaires par Région",
    subtitle = "En millions de FCFA",
    x = "Région",
    y = "CA (Millions FCFA)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.text.x = element_text(angle = 45, hjust = 1),
    axis.title = element_text(size = 12),
    legend.position = "none"
  )

ggsave("../images/04_ca_par_region.png", g4, width = 12, height = 6, dpi = 300)
cat("✓ Graphique 4 sauvegardé: 04_ca_par_region.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 5: MODES DE PAIEMENT (Barres avec pourcentages)
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 5: Modes de paiement...\n")

paiement_data <- ventes %>%
  group_by(Mode_Paiement) %>%
  summarise(Nombre = n(), .groups = 'drop') %>%
  mutate(Pourcentage = Nombre / sum(Nombre) * 100) %>%
  arrange(desc(Nombre))

g5 <- ggplot(paiement_data, aes(x = reorder(Mode_Paiement, -Nombre), y = Nombre, fill = Mode_Paiement)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Pourcentage, 1), "%")), vjust = -0.5, size = 4) +
  scale_fill_brewer(palette = "Pastel1") +
  labs(
    title = "Répartition des Modes de Paiement",
    subtitle = "Nombre de transactions par mode de paiement",
    x = "Mode de Paiement",
    y = "Nombre de Transactions"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.title = element_text(size = 12),
    legend.position = "none"
  )

ggsave("../images/05_modes_paiement.png", g5, width = 10, height = 6, dpi = 300)
cat("✓ Graphique 5 sauvegardé: 05_modes_paiement.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 6: COMPARAISON CA 2023 vs 2024
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 6: Comparaison annuelle...\n")

ca_annee_mois <- ventes_complete %>%
  group_by(Annee, Mois) %>%
  summarise(CA = sum(Montant_Final) / 1000000, .groups = 'drop')

g6 <- ggplot(ca_annee_mois, aes(x = Mois, y = CA, fill = factor(Annee))) +
  geom_bar(stat = "identity", position = "dodge") +
  scale_fill_manual(values = c("2023" = "#5B9BD5", "2024" = "#1F4E79"), name = "Année") +
  labs(
    title = "Comparaison du CA: 2023 vs 2024",
    subtitle = "Chiffre d'affaires mensuel en millions de FCFA",
    x = "Mois",
    y = "CA (Millions FCFA)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.title = element_text(size = 12),
    legend.position = "top"
  )

ggsave("../images/06_comparaison_annees.png", g6, width = 12, height = 6, dpi = 300)
cat("✓ Graphique 6 sauvegardé: 06_comparaison_annees.png\n")

# ------------------------------------------------------------------------------
# GRAPHIQUE 7: HEATMAP DES VENTES PAR MOIS ET CATÉGORIE
# ------------------------------------------------------------------------------
cat("\nCréation du graphique 7: Heatmap des ventes...\n")

heatmap_data <- ventes_complete %>%
  group_by(Mois, Catégorie) %>%
  summarise(CA = sum(Montant_Final) / 1000000, .groups = 'drop')

g7 <- ggplot(heatmap_data, aes(x = Mois, y = Catégorie, fill = CA)) +
  geom_tile() +
  scale_fill_gradient(low = "white", high = "#1F4E79", name = "CA (M FCFA)") +
  geom_text(aes(label = round(CA, 1)), size = 3) +
  labs(
    title = "Heatmap des Ventes par Mois et Catégorie",
    subtitle = "Chiffre d'affaires en millions de FCFA",
    x = "Mois",
    y = "Catégorie"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
    plot.subtitle = element_text(hjust = 0.5, size = 12),
    axis.title = element_text(size = 12)
  )

ggsave("../images/07_heatmap_ventes.png", g7, width = 14, height = 8, dpi = 300)
cat("✓ Graphique 7 sauvegardé: 07_heatmap_ventes.png\n")

# ------------------------------------------------------------------------------
# FIN
# ------------------------------------------------------------------------------
cat("\n=== TOUS LES GRAPHIQUES SONT CRÉÉS ===\n")
cat("Les graphiques sont sauvegardés dans le dossier 'images/'\n")
cat("\nListe des graphiques créés:\n")
cat("  1. 01_evolution_ca.png - Évolution temporelle du CA\n")
cat("  2. 02_repartition_categorie.png - Répartition par catégorie\n")
cat("  3. 03_top10_produits.png - Top 10 des produits\n")
cat("  4. 04_ca_par_region.png - CA par région\n")
cat("  5. 05_modes_paiement.png - Modes de paiement\n")
cat("  6. 06_comparaison_annees.png - Comparaison 2023 vs 2024\n")
cat("  7. 07_heatmap_ventes.png - Heatmap des ventes\n")
