# OLA 4 - Opgave 1.1: Figur over omtale i bilannoncer
# Kør fra projektets rod eller fra mappen Opgave1.
# Bruger de allerede beregnede TRUE/FALSE-variable fra
# Regulær udtryk Opgave 1.1.R.
# Ingen ny scraping eller nye søgemønstre.

library(ggplot2)

# Indlæs data
mappe <- if (dir.exists("Opgave1")) "Opgave1" else "."

cars <- readRDS(file.path(mappe, "id4_biler_ren6.rds"))
cars <- cars[!is.na(cars$description), ]

# Variable og danske betegnelser
felter <- c(
  "finansiering", "garanti", "traek", "varmepumpe",
  "headup", "panorama", "nysynet", "ikke_ryger",
  "servicebog", "en_ejer"
)

navne <- c(
  "Finansiering", "Garanti", "Anhængertræk", "Varmepumpe",
  "Head-up-display", "Panoramatag", "Nysynet", "Ikke-ryger",
  "Servicebog", "Én ejer"
)

# Beregn antal og andel af annoncer med omtale
n <- nrow(cars)

stopifnot(n > 0, all(felter %in% names(cars)))

antal <- colSums(cars[, felter], na.rm = TRUE)

resultat <- data.frame(
  emne = navne,
  antal = as.integer(antal)
)

resultat$andel <- 100 * resultat$antal / n

# Sortér efter andel
resultat <- resultat[order(resultat$andel, decreasing = TRUE), ]

resultat$emne <- factor(
  resultat$emne,
  levels = rev(resultat$emne)
)

# Fremhæv finansiering og garanti
resultat$farve <- ifelse(
  resultat$emne %in% c("Finansiering", "Garanti"),
  "Fremhævet",
  "Øvrige"
)

# Vis procent og antal
resultat$etiket <- paste0(
  formatC(
    resultat$andel,
    format = "f",
    digits = 1,
    decimal.mark = ","
  ),
  " % (",
  format(resultat$antal, big.mark = ".", trim = TRUE),
  ")"
)

# Kontrollér resultater
print(
  resultat[, c("emne", "antal", "andel")],
  row.names = FALSE
)

# Visualisering
p <- ggplot(
  resultat,
  aes(x = andel, y = emne, fill = farve)
) +
  geom_col(width = 0.68) +
  geom_text(
    aes(label = etiket),
    hjust = -0.08,
    size = 3.8
  ) +
  scale_fill_manual(
    values = c(
      "Fremhævet" = "#294563",
      "Øvrige" = "#7998B4"
    ),
    guide = "none"
  ) +
  scale_x_continuous(
    breaks = seq(0, 100, 20),
    labels = function(x) paste0(x, " %"),
    limits = c(0, 100),
    expand = expansion(mult = c(0, 0))
  ) +
  labs(
    title = "Finansiering og garanti nævnes oftest",
    subtitle = paste(
      "Andel af",
      format(n, big.mark = "."),
      "annoncer med beskrivelse"
    ),
    x = "Andel af annoncer (%)",
    y = "Emne i annonceteksten",
    caption = "Kilde: Bilbasen.dk og egne beregninger (november 2026)."
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      colour = "#294563",
      size = 16
    ),
    plot.subtitle = element_text(
      size = 10,
      colour = "grey30"
    ),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    axis.text.y = element_text(
      colour = "#294563"
    ),
    axis.title.x = element_text(
      colour = "#294563",
      face = "bold"
    ),
    axis.title.y = element_text(
      colour = "#294563",
      face = "bold"
    ),
    axis.ticks = element_blank(),
    plot.caption = element_text(
      hjust = 0,
      size = 9,
      colour = "grey35"
    ),
    plot.caption.position = "plot"
  )

# Vis figuren
print(p)

# Gem figuren
ggsave(
  file.path(mappe, "figur_1_1_tekst.png"),
  plot = p,
  width = 9,
  height = 5.8,
  dpi = 300,
  bg = "white"
)