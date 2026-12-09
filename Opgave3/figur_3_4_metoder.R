# OLA 4 - Opgave 3.4: Sammenligning af tre metoder
# Kør fra projektets rod eller fra mappen Opgave3.
# Bruger den gemte tabel fra opgave3_4.R.
# Ingen nye API-kald.

library(dplyr)
library(tidyr)
library(ggplot2)

# Indlæs data
mappe <- if (dir.exists("Opgave3")) "Opgave3" else "."

tabel <- readRDS(file.path(mappe, "tabel_3_4.rds"))

stopifnot(all(tabel$isOff %in% c(0, 1)))

# isOff = 1: Kendte cirklende fly
# isOff = 0: Dagens fly, hvor facit er ukendt

# Beregn antal og andel markerede fly
sammen <- tabel |>
  group_by(isOff) |>
  summarise(
    n = n(),
    sdcourse = sum(sdcourse == 1, na.rm = TRUE),
    lmres = sum(lmres == 1, na.rm = TRUE),
    myOwnAlg = sum(myOwnAlg == 1, na.rm = TRUE),
    .groups = "drop"
  ) |>
  pivot_longer(
    c(sdcourse, lmres, myOwnAlg),
    names_to = "metode",
    values_to = "antal"
  ) |>
  mutate(
    andel = 100 * antal / n,
    gruppe = if_else(
      isOff == 1,
      paste0("Kendte cirklende fly\nFacit kendt (n = ", n, ")"),
      paste0("Dagens fly\nFacit ukendt (n = ", n, ")")
    ),
    metode = factor(
      metode,
      levels = c("myOwnAlg", "lmres", "sdcourse"),
      labels = c("Vores regel*", "R² < 0,9", "SD > 10°")
    ),
    farve = if_else(
      metode == "Vores regel*", "Vores", "Øvrige"
    ),
    etiket = paste(antal, "af", n)
  )

# Vis kendte cirklende fly i venstre panel
sammen$gruppe <- factor(
  sammen$gruppe,
  levels = unique(sammen$gruppe[order(-sammen$isOff)])
)

# Kontrollér resultater
print(sammen[, c("gruppe", "metode", "antal", "n")])

# Visualisering
# Begge paneler har samme procentskala.
# Markeringer blandt dagens fly er ikke nødvendigvis falske alarmer.

p <- ggplot(
  sammen,
  aes(x = andel, y = metode, fill = farve)
) +
  geom_col(width = 0.58) +
  geom_text(
    aes(label = etiket),
    hjust = -0.08,
    size = 3.7
  ) +
  facet_wrap(~ gruppe, nrow = 1) +
  scale_fill_manual(
    values = c(
      "Vores" = "#294563",
      "Øvrige" = "#7998B4"
    ),
    guide = "none"
  ) +
  scale_x_continuous(
    breaks = seq(0, 100, 25),
    labels = function(x) paste0(x, " %"),
    limits = c(0, 124),
    expand = expansion(mult = c(0, 0))
  ) +
  labs(
    title = "Vores regel finder alle ni kendte cirklende fly",
    subtitle = paste(
      "* Mindst 720° samlet absolut kursændring og mindst 50 målepunkter.",
      "Markeringer blandt dagens fly er ikke dokumenterede falske alarmer.",
      sep = "\n"
    ),
    x = "Andel af markerede fly (%)",
    y = "Metode",
    caption = "Kilde: OpenSky Network, opgavens RDS-filer og egne beregninger."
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
    strip.text = element_text(
      face = "bold",
      colour = "#294563"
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
  file.path(mappe, "figur_3_4_metoder.png"),
  plot = p,
  width = 9,
  height = 4.5,
  dpi = 300,
  bg = "white"
)