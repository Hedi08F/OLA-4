# Opgave 1 – Webscraping

## Kørselsrækkefølge
Alle scripts køres med mappen `Opgave1` som working directory, fordi filerne læses og gemmes med relative stier.

1. `OLA 4 opgave 1.1 Bilbasen.R` – scraper VW ID.4 (el, uden leasing) fra Bilbasen
   med chromote og rvest, inkl. forhandleroplysninger fra hver bilside.
2. `Regulær udtryk Opgave 1.1.R` – renser data med regulære udtryk
   (pris og km som tal, udstyr markeret), fjerner solgte og helt nye biler og gemmer `id4_biler_ren6.rds`.
3. `OLA 4 Opgave 1.2 (Rettet).R` – scraper samme serie fra AutoScout24 (Tyskland)
   og sammenligner priserne med Danmark ud fra `id4_biler_ren6.rds`.
4. `OPGAVE 1.3 - POWER.R` – scraper Powers kampagneside med chromote
   (scroll og indsamling efter hvert scroll) og gemmer `power.csv`.
5. `figur_1_1_tekst.R` – laver figur 1.1c (`figur_1_1_tekst.png`) ud fra `id4_biler_ren6.rds`.

## Data
- `id4_raa.rds` – rå data fra Bilbasen.
- `id4_biler*.rds` – biler fra Bilbasen; `ren` betyder renset data.
- `id4_forhandlere_2026-11-13.rds` – forhandleroplysninger.
- `autoscout_raa.rds` og `autoscout_id4_2026-11-15.rds` – biler fra AutoScout24.
- `power.csv` – 22 produkttilbud fra Power (produkt, pris og førpris).

## Bemærk
Scrapingen fra Bilbasen tager ca. to timer, fordi alle bilsider åbnes.
De gemte RDS-filer bruges derfor i stedet for at køre scrapingen igen.
Opgave 2 bygger på data fra denne kørsel.
