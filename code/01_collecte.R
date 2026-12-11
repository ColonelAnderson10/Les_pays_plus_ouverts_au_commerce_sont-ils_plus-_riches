# Collecte des données : World Development Indicators (Banque mondiale)
# À lancer depuis la racine du dépôt : source("projet_session/code/01_collecte.R")

# install.packages(c("WDI", "dplyr", "readr"))  # une seule fois
library(WDI)
library(dplyr)
library(readr)

annee <- 2019  # dernière année avant la pandémie

wdi <- WDI(
  country   = "all",
  indicator = c(commerce_pib = "NE.TRD.GNFS.ZS",   # commerce (% du PIB)
                pib_hab      = "NY.GDP.PCAP.KD"),  # PIB par habitant ($ US constants)
  start     = annee,
  end       = annee,
  extra     = TRUE                                 # ajoute la région, le revenu, etc.
)

# On garde seulement les pays (pas les agrégats comme « Monde » ou « Europe »)
donnees <- wdi |>
  filter(region != "Aggregates") |>
  select(pays = country, iso3c, region, income, annee = year, commerce_pib, pib_hab) |>
  filter(!is.na(commerce_pib), !is.na(pib_hab))

dir.create("projet_session/data", showWarnings = FALSE)
write_csv(donnees, "projet_session/data/wdi_2019.csv")

cat("Pays conservés :", nrow(donnees), "\n")
