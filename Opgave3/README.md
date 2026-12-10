# Opgave 3 – OpenSky: cirklende fly over Nordsøen

## Kørselsrækkefølge
Alle scripts køres med mappen `Opgave3` som working directory, fordi de bruger
`source("util.R")` og relative stier til data.

1. `opgave3_1.R` – henter fly over Nordsøen fra /states/all og laver barplot pr. land.
2. `opgave3_2.R` – sammenligner ét normalt fly med ét kendt cirklende fly.
3. `opgave3_3.R` – henter ruter for alle fly og beregner standardafvigelsen på kursændringen.
4. `opgave3_4.R` – sammenligner tre metoder og vores egen algoritme (≥ 2 omgange og ≥ 50 punkter).
5. `opgave3_5.R` – samlet script til automatisk kørsel med CSV-rapport og e-mail.

`util.R` indeholder fælles funktioner, som de andre scripts bruger.

`figur_3_4_metoder.R` laver figur 3.4a (`figur_3_4_metoder.png`) ud fra `tabel_3_4.rds`.

Øvrige scripts: `GetPLanes.R`, `collData.R` og `getCircI.R` er udleveret kode og egne forsøg,
og `explore.R` undersøger datastrukturen. De bruges ikke af `opgave3_1.R`–`opgave3_5.R`.

## Det skal du selv have
- `credentials.json` med login til OpenSky.
- `gmail_creds` med app-adgangskode til Gmail (kun til e-mail i 3.5).

Begge filer står i `.gitignore` og ligger derfor ikke på GitHub.

## Indstillinger i opgave3_5.R
- `koer_api` – TRUE henter nye data, FALSE bruger gemte data (sparer credits).
- `send_mail` – TRUE sender rapporten som e-mail.

Hver kørsel gemmer resultaterne i en ny mappe under `rapporter/` med dato og tidspunkt.
`rapporter/20261114_204218` er testkørslen med 20 fly fra rapporten.
`tracks_3_3/` indeholder de hentede ruter fra opgave 3.3, som opgave 3.4 bruger.

## Automatisk kørsel (Windows Opgavestyring)
`OLA4 overvaagning.xml` er den eksporterede opgave fra Windows Opgavestyring (Task Scheduler).
Den starter `Rscript.exe` med argumentet `opgave3_5.R`.

Feltet "Start i" (`WorkingDirectory`) skal pege på mappen `Opgave3` på din egen computer,
fx `C:\...\OLA-4\Opgave3`. I den eksporterede fil peger det på projektmappen fra vores testmaskine,
så stien skal rettes efter import. Ellers finder R ikke `util.R`.

Stien til `Rscript.exe` må ikke indeholde mellemrum. Brug Windows' korte sti,
fx `C:\PROGRA~1\R\R-46~1.1\bin\x64\Rscript.exe`.
