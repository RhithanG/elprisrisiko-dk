# Prisrisiko for en dansk spotkøber

Hvordan ændrer spotudgiften sig fra ét leveringsdøgn til det næste, og hvor godt rammer en tærskel baseret på de foregående 250 dage? Analysen følger DK1 og DK2 fra 1. januar 2023 til 30. september 2025.

- Den historiske 95-percentil for en daglig prisstigning var 361,58 DKK/MWh i DK1 og 398,24 i DK2. Normalmodellen med nul middelændring gav højere tærskler i begge områder.
- På 753 nye prognosedage oversteg prisændringen den rullende historiske grænse 45 gange i DK1 (5,98 %) og 39 gange i DK2 (5,18 %). I begge områder lå tre overskridelser i træk 10.–12. december 2024.
- Den største 30-dages volatilitet indtraf 15. december 2024 i begge områder. Mandag havde den højeste historiske 95-percentil for ændringen fra dagen før.
- DK1 og DK2 afveg med mere end 100 DKK/MWh i 3.482 af 24.095 timer (14,45 %). DK1 havde flere negative timer end DK2 i alle tre observerede årsperioder.

![Rullende standardafvigelse af daglige prisændringer i DK1 og DK2](figurer/volatilitet.png)

## Følg beregningen

Start i [den kørte notebook](elprisrisiko.ipynb). Den går fra API og tidskontrol gennem [SQL](analyse.sql) til backtest og konklusion. [Notatet](notat.pdf) samler resultaterne på én side. Datakilden er [Energinets Elspotprices](https://api.energidataservice.dk/dataset/Elspotprices). CSV, SQLite og figurer er med i projektet.

## Kør selv

Brug Python 3.12 i et separat miljø. Åbn en terminal i projektmappen og kør:

```sh
python -m pip install -r requirements.txt
python -m pip install jupyterlab
python -m jupyterlab elprisrisiko.ipynb
```

Vælg **Restart Kernel and Run All Cells**. CSV-filen genbruges. Hvis den mangler, hentes samme periode fra API'et. Tabellen i SQLite og de tre PNG-figurer gendannes. Kravfilen fastlægger de direkte analysepakker. JupyterLab er brugerfladen.
