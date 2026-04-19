# Guide des Scripts R

## 📖 Ordre d'Exécution

Les scripts doivent être exécutés **dans l'ordre numéroté**:

```
01 → 02 → 03 → 04 → 05 → 06
```

---

## 🚀 Exécution Rapide

### Méthode 1: Un par un
```r
# Dans RStudio, exécutez:
source("01_installation_packages.R")
source("02_importation_donnees.R")
source("03_analyse_exploratoire.R")
source("04_visualisations.R")
source("05_connexion_sql_server.R")
source("06_export_powerbi.R")
```

### Méthode 2: Tout en une fois
```r
# Exécutez ce script maître:
for(i in 1:6) {
  script <- sprintf("%02d_*.R", i)
  file <- list.files(pattern = script)
  if(length(file) > 0) {
    cat("Exécution de:", file[1], "\n")
    source(file[1])
  }
}
```

---

## 📋 Description de Chaque Script

### 01_installation_packages.R
**Temps:** 5-10 minutes (première fois)

Installe automatiquement tous les packages nécessaires:
- `readxl` - Lecture Excel
- `dplyr` - Manipulation de données
- `ggplot2` - Visualisations
- `lubridate` - Dates
- `DBI` + `odbc` - Connexion SQL

**Résultat:** Tous les packages sont installés et chargés

---

### 02_importation_donnees.R
**Temps:** < 1 minute

Importe les 3 fichiers Excel et effectue les conversions:
- Conversion des dates
- Vérification des types
- Affichage des statistiques de base

**Résultat:** 3 dataframes créés (clients, produits, ventes)

---

### 03_analyse_exploratoire.R
**Temps:** < 1 minute

Effectue l'analyse complète:
- Calcule les KPIs principaux
- Analyse temporelle
- Analyse par catégorie et région
- Top produits et clients

**Résultat:** Fichier `resultats_analyse.RData` créé

---

### 04_visualisations.R
**Temps:** 2-3 minutes

Crée 7 graphiques professionnels:
1. Évolution du CA (courbe)
2. Répartition par catégorie (camembert)
3. Top 10 produits (barres)
4. CA par région (barres)
5. Modes de paiement (anneau)
6. Comparaison années (barres groupées)
7. Heatmap (carte de chaleur)

**Résultat:** 7 fichiers PNG dans `../images/`

---

### 05_connexion_sql_server.R
**Temps:** Variable (dépend de la connexion)

Configure et teste la connexion à SQL Server:
- Paramètres de connexion
- Import depuis SQL
- Export vers SQL
- Exemples de requêtes

**⚠️ Important:** Modifiez les paramètres de connexion avant d'exécuter!

---

### 06_export_powerbi.R
**Temps:** < 1 minute

Prépare les données pour Power BI:
- Crée la table des faits
- Crée les dimensions
- Génère les agrégations
- Exporte en Excel et CSV

**Résultat:** Fichier `../powerbi/donnees_powerbi.xlsx`

---

## ⚙️ Configuration Requise

### Avant d'exécuter
1. Installez R (4.0+)
2. Installez RStudio
3. Créez un projet RStudio dans ce dossier

### Structure attendue
```
Portfolio-Ventes-Cameroun/
├── data/              ← Données Excel
├── r_scripts/         ← Ces scripts
├── images/            ← Graphiques générés
├── powerbi/           ← Export Power BI
└── docs/              ← Documentation
```

---

## 🔧 Dépannage

### Problème: Package non trouvé
**Solution:** Réexécutez `01_installation_packages.R`

### Problème: Fichier Excel introuvable
**Solution:** Vérifiez que vous êtes dans le bon dossier de travail
```r
getwd()  # Voir le dossier actuel
setwd("chemin/vers/r_scripts")  # Changer de dossier
```

### Problème: Caractères spéciaux
**Solution:** Définissez l'encodage
```r
options(encoding = "UTF-8")
```

---

## 📊 Résultats Attendus

Après exécution complète, vous devriez avoir:

- ✅ 7 graphiques dans `../images/`
- ✅ Fichier Excel dans `../powerbi/`
- ✅ Fichier RData dans `../data/`
- ✅ Aucune erreur dans la console

---

## 💡 Conseils

1. **Exécutez toujours dans l'ordre** - Les scripts dépendent les uns des autres
2. **Lisez les messages** - Ils indiquent la progression
3. **Vérifiez les résultats** - Ouvrez les graphiques générés
4. **Modifiez et expérimentez** - C'est le meilleur moyen d'apprendre!

---

## 📚 Ressources

- [Documentation R](https://www.r-project.org/)
- [ggplot2](https://ggplot2.tidyverse.org/)
- [dplyr](https://dplyr.tidyverse.org/)
