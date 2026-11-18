# Opgave 2 – SQL

## Kørselsrækkefølge
1. `opgave2_1_skema.sql` – opretter databasen `bilbasen` med tabellerne
   `forhandler`, `bil`, `pris` og viewet `seneste_pris` (køres i MySQL Workbench).
2. `opgave2_2_indsaet.R` – indsætter første kørsel fra `forhandler.rds`,
   `bil.rds` og `pris.rds`. Adgangskoden hentes fra `.Renviron` (`localpw`).
3. `opgave2_3_opdater.R` – sammenligner anden kørsel (`koersel2.rds`) med
   databasen og indsætter nye biler, nye priser og markerer solgte biler.

## Dumpfiler
- `opgave2_2_dump.sql` – databasen efter første kørsel (struktur + data).
- `opgave2_3_dump.sql` – databasen efter anden kørsel.

## Bemærk
`opgave2_3_opdater.R` skal køres på databasen, som den ser ud efter 2.2.
Køres scriptet igen på den opdaterede database, finder det ikke de samme
ændringer (2 nye biler, 3 prisændringer, 5 solgte). Skal forsøget gentages,
importeres `opgave2_2_dump.sql` først, og derefter køres `opgave2_3_opdater.R`.

## Kontrol
`opgave2_2_kontrol.sql` og `opgave2_3_kontrol.sql` viser antal rækker,
solgte biler og prishistorik.