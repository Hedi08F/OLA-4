# OLA 4 – Dataindsamling og databaser

Projektet består af tre opgaver. Hver opgave ligger i sin egen mappe.

| Mappe | Indhold |
|---|---|
| `Opgave1` | Webscraping af VW ID.4 fra Bilbasen og AutoScout24 |
| `Opgave2` | MySQL-database til Bilbasen-data: skema, første kørsel og opdatering |
| `Opgave3` | OpenSky: find cirklende fly over Nordsøen og automatisk rapport |

Se `README.md` i hver mappe for kørselsrækkefølge.

## Sikkerhed
Adgangskoder og loginoplysninger ligger ikke i koden.
De hentes fra `.Renviron` eller fra separate filer, som står i `.gitignore`.
# OLA 4 – To supplerende figurer

Kopiér de to R-filer ind i de tilsvarende mapper i dit eksisterende OLA 4-projekt.
Kør fra projektets rod eller fra den relevante Opgave-mappe.

- `Opgave1/figur_1_1_tekst.R` bruger `id4_biler_ren6.rds` og de eksisterende logiske variable fra `Regulær udtryk Opgave 1.1.R`.
- `Opgave3/figur_3_4_metoder.R` bruger `tabel_3_4.rds`, som blev gemt af `opgave3_4.R`.

Begge figurer bruger mørkeblå (#294563) og lysere blå (#7998B4). Koden kræver ggplot2; anden figur bruger også dplyr og tidyr. Ingen scraping, API-kald eller databaseforbindelse. De oprindelige filer ændres ikke. PNG-filerne får nye navne.

Forventede kontroltal i den afleverede version: 1.462 annoncer med beskrivelse (finansiering 1.048, garanti 927); 9 kendte fly og 102 øvrige fly. Markeringer: SD 1/9 og 9/102; R² 3/9 og 18/102; egen regel 9/9 og 5/102.

R-koden er udarbejdet på grundlag af den uploadede ZIP og de gemte datasæts forventede struktur. Den er ikke kørt i R her. Kør koden i RStudio og kontrollér tallene før de nye PNG-filer indsættes i rapporten. Den nuværende rapportgrafik er fremstillet ud fra tidligere rapporterede tal; R-figurerne har samme indhold og farver, men kan afvige lidt grafisk.
