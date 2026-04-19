# =============================================================================
# SCRIPT 1: INSTALLATION DES PACKAGES R NÉCESSAIRES
# =============================================================================
# Ce script installe tous les packages nécessaires pour le projet
# À exécuter UNE SEULE FOIS avant de commencer l'analyse
# =============================================================================

# Liste des packages nécessaires
packages_necessaires <- c(
  "readxl",        # Pour lire les fichiers Excel
  "writexl",       # Pour écrire des fichiers Excel
  "dplyr",         # Pour la manipulation de données
  "tidyr",         # Pour le nettoyage de données
  "ggplot2",       # Pour la création de graphiques
  "lubridate",     # Pour la manipulation des dates
  "scales",        # Pour le formatage des échelles
  "plotly",        # Pour les graphiques interactifs
  "RColorBrewer",  # Pour les palettes de couleurs
  "knitr",         # Pour la génération de rapports
  "rmarkdown",     # Pour les rapports R Markdown
  "DBI",           # Pour la connexion aux bases de données
  "odbc"           # Pour la connexion SQL Server
)

# Fonction pour installer les packages manquants
installer_packages <- function(packages) {
  for (pkg in packages) {
    if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
      cat("Installation du package:", pkg, "...\n")
      install.packages(pkg, dependencies = TRUE)
      library(pkg, character.only = TRUE)
      cat("✓", pkg, "installé avec succès!\n\n")
    } else {
      cat("✓", pkg, "est déjà installé\n")
    }
  }
}

# Exécuter l'installation
cat("=================================================================\n")
cat("INSTALLATION DES PACKAGES POUR LE PROJET VENTES CAMEROUN\n")
cat("=================================================================\n\n")

installer_packages(packages_necessaires)

cat("\n=================================================================\n")
cat("INSTALLATION TERMINÉE!\n")
cat("=================================================================\n")
cat("Tous les packages nécessaires sont maintenant installés.\n")
cat("Vous pouvez passer au script suivant: 02_importation_donnees.R\n")
