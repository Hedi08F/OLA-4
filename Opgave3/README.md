# Opgave 3 – OpenSky: cirklende fly over Nordsøen

## Kørselsrækkefølge
1. `opgave3_1.R` – henter fly over Nordsøen fra /states/all og laver barplot pr. land.
2. `opgave3_2.R` – sammenligner ét normalt fly med ét kendt cirklende fly.
3. `opgave3_3.R` – henter ruter for alle fly og beregner standardafvigelsen på kursændringen.
4. `opgave3_4.R` – sammenligner tre metoder og vores egen algoritme (≥ 2 omgange og ≥ 50 punkter).
5. `opgave3_5.R` – samlet script til automatisk kørsel med CSV-rapport og e-mail.

`util.R` indeholder fælles funktioner, som de andre scripts bruger.

## Det skal du selv have
- `credentials.json` med login til OpenSky.
- `gmail_creds` med app-adgangskode til Gmail (kun til e-mail i 3.5).

Begge filer står i `.gitignore` og ligger derfor ikke på GitHub.

## Indstillinger i opgave3_5.R
- `koer_api` – TRUE henter nye data, FALSE bruger gemte data (sparer credits).
- `send_mail` – TRUE sender rapporten som e-mail.

Hver kørsel gemmer resultaterne i en ny mappe under `rapporter/` med dato og tidspunkt.
