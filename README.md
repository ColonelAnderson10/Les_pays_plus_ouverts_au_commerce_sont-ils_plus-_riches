# Les pays plus ouverts au commerce sont-ils plus riches ?

Projet de session, POL-6078 : Outils numériques en sciences sociales (Université Laval), décembre 2026.

Analyse du lien entre l'ouverture commerciale (commerce en % du PIB) et le PIB par habitant en 2019, à partir des World Development Indicators de la Banque mondiale.

## Contenu

| Fichier | Rôle |
|---|---|
| `code/01_collecte.R` | Télécharge les données WDI (package `WDI`) et écrit `data/wdi_2019.csv` |
| `data/wdi_2019.csv` | Données utilisées (un pays par ligne) |
| `projet.Rmd` | Rapport : revue de littérature, démarche, statistiques, graphique, discussion |
| `projet.html` | Rapport rendu |
| `graphique/nuage_commerce_pib.png` | Nuage de points commerce / PIB par habitant |
| `references.bib` | Bibliographie (Zotero) |

## Reproduire

Les chemins des scripts sont écrits depuis le dossier parent de `projet_session/` :

```r
install.packages(c("WDI", "dplyr", "readr", "ggplot2", "rmarkdown"))
source("projet_session/code/01_collecte.R")
rmarkdown::render("projet_session/projet.Rmd")
```
