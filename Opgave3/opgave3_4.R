# Opgave 3.4 vores algoritme til at finde cirklende fly

library(dplyr)
library(ggplot2)
source("util.R")

# funktion: beregn alle mål for et track
maal <- function(track) {
  t <- beregnKursaendring(track)
  t$alt <- as.numeric(t$alt)
  
  # R² fra den lineære model i opgavens kode: lat ~ lng + crs + alt
  r2 <- tryCatch(summary(lm(lat ~ lng + crs + alt, data = t))$r.squared,
                 error = function(e) NA)
  
  data.frame(icao24 = t$icao24[1],
             callsign = trimws(t$callsign[1]),
             antal_punkter = nrow(t),
             sd_kursaendring = sd(t$kursaendring, na.rm = TRUE),
             netto_omgange = abs(sum(t$kursaendring, na.rm = TRUE)) / 360,   # højre og venstre udligner hinanden
             samlet_omgange = sum(abs(t$kursaendring), na.rm = TRUE) / 360,  # al drejning tæller
             r2_lm = r2)
}

# 1. dagens fly fra opgave 3.3 (isOff = 0)
mappe <- tail(sort(list.dirs("tracks_3_3", recursive = FALSE)), 1)
idag <- data.frame()
for (f in list.files(mappe, pattern = "^track_.*\\.rds$", full.names = TRUE)) {
  idag <- bind_rows(idag, maal(readRDS(f)))
}
idag$isOff <- 0

# 2. opgavens kendte cirklende fly (isOff = 1)
kendte <- data.frame()
for (f in list.files(pattern = "^circ.*\\.rds$")) {
  kendte <- bind_rows(kendte, maal(readRDS(f)))
}
kendte$isOff <- 1

# 3. saml og sammenlign de to grupper
alle <- bind_rows(idag, kendte)
alle |>
  group_by(isOff) |>
  summarise(antal = n(),
            median_sd = median(sd_kursaendring),
            median_netto = median(netto_omgange),
            median_samlet = median(samlet_omgange),
            min_samlet = min(samlet_omgange),
            max_samlet = max(samlet_omgange))

# 4. vores egen algoritme: mindst 2 omgange i alt og mindst 50 punkter
alle <- alle |>
  mutate(myOwnAlg = if_else(samlet_omgange >= 2 & antal_punkter >= 50, 1L, 0L))

alle |> filter(isOff == 0, myOwnAlg == 1) |> select(callsign, antal_punkter, samlet_omgange)
alle |> filter(isOff == 1) |> count(myOwnAlg)

# 5. Figur 5 – ruter for dagens fly, som vores algoritme markerer
markerede <- alle |> filter(isOff == 0, myOwnAlg == 1)
ruter <- data.frame()
for (i in markerede$icao24) {
  t <- readRDS(file.path(mappe, paste0("track_", i, ".rds")))
  t$callsign <- trimws(t$callsign)
  ruter <- bind_rows(ruter, t)
}
ruter <- ruter |>
  mutate(time = as.numeric(time),
         lat = as.numeric(lat),
         lng = as.numeric(lng)) |>
  arrange(callsign, time) |>                       # punkterne i tidsrækkefølge
  left_join(select(markerede, icao24, samlet_omgange), by = "icao24") |>
  mutate(titel = paste0(callsign, " – ", round(samlet_omgange, 1), " omgange"))

p5 <- ggplot(ruter, aes(x = lng, y = lat)) +
  geom_path(colour = "#2E6DB4") +
  geom_point(colour = "#B34747", size = 0.6) +     # hvert målepunkt fra OpenSky
  facet_wrap(~ titel, scales = "free") +           # hvert fly i sin egen skala
  labs(title = "Fly markeret som cirklende af vores egen metode",
       subtitle = "Samlet drejning (omgange) står over hvert panel",
       x = "Longitude", y = "Latitude",
       caption = "Kilde: OpenSky Network, /tracks/all, data fra 14.11.2026 kl. 18.48") +
  theme_minimal()
print(p5)
ggsave("3_4_ruter.png", p5, width = 9, height = 5, dpi = 300, bg = "white")


# 6. R² fra den lineære model  sammenlign de to grupper
alle |>
  group_by(isOff) |>
  summarise(median_r2 = median(r2_lm, na.rm = TRUE),
            min_r2 = min(r2_lm, na.rm = TRUE),
            max_r2 = max(r2_lm, na.rm = TRUE),
            mangler = sum(is.na(r2_lm)))

# 7. se R² for opgavens cirklende fly og tæl dagens fly under forskellige grænser
alle |> filter(isOff == 1) |> select(callsign, r2_lm) |> arrange(r2_lm)
sum(alle$r2_lm[alle$isOff == 0] < 0.9)
sum(alle$r2_lm[alle$isOff == 0] < 0.95)

# 8. den endelige tabel  som i opgaveteksten
alle <- alle |>
  mutate(sdcourse = if_else(sd_kursaendring > 10, 1L, 0L),   # metode 1: høj spredning i kursændring
         lmres    = if_else(r2_lm < 0.9, 1L, 0L))            # metode 2: lineær model passer dårligt

tabel <- alle |>
  select(icao = icao24, callsign, sdcourse, lmres, myOwnAlg, isOff)

# hvor mange fly markerer hver metode i hver gruppe?
tabel |>
  group_by(isOff) |>
  summarise(antal = n(),
            sdcourse = sum(sdcourse),
            lmres = sum(lmres),
            myOwnAlg = sum(myOwnAlg))

saveRDS(alle, "alle_3_4.rds")     # alle mål og alle tre metoder
saveRDS(tabel, "tabel_3_4.rds")   # den endelige tabel


# 9. Figur: de tre metoder sammenlignet
library(tidyr)

sammen <- tabel |>
  group_by(isOff) |>
  summarise(sdcourse = sum(sdcourse, na.rm = TRUE),
            lmres    = sum(lmres, na.rm = TRUE),
            myOwnAlg = sum(myOwnAlg, na.rm = TRUE)) |>
  pivot_longer(-isOff, names_to = "metode", values_to = "antal") |>
  mutate(n      = ifelse(isOff == 1, 9, 102),
         panel  = ifelse(isOff == 1,
                         "Fundet blandt 9 kendte cirklende fly\n(højere er bedre)",
                         "Markeret blandt dagens 102 fly\n(lavere er bedre)"),
         metode = factor(metode,
                         levels = c("sdcourse", "lmres", "myOwnAlg"),
                         labels = c("SD > 10°", "R² < 0,9", "Vores algoritme")),
         etiket = paste(antal, "af", n),
         vores  = metode == "Vores algoritme")

p <- ggplot(sammen, aes(x = metode, y = antal, fill = vores)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = etiket), vjust = -0.5, size = 4.5) +
  facet_wrap(~ panel, scales = "free_y") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2))) +   # plads til tallene
  scale_fill_manual(values = c("FALSE" = "#B0B7C3", "TRUE" = "#2E6DB4"), guide = "none") +
  labs(title = "Tre metoder sammenlignet",
       x = NULL, y = "Antal fly",
       caption = "Kilde: OpenSky Network, opgavens RDS-filer og egne beregninger") +
  theme_minimal(base_size = 13) +
  theme(plot.title = element_text(face = "bold"),
        strip.text = element_text(face = "bold", size = 12),
        panel.grid.major.x = element_blank())

print(p)
ggsave("3_4_metoder.png", p, width = 9, height = 4.5, dpi = 300, bg = "white")
