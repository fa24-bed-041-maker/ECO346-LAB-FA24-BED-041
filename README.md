# ECO346 Lab Exam — FA24-BED-041

**Student ID:** FA24-BED-041  
**Focus Index (`k`):** 41  
**Focus Country (Assignment 3):** Chile (`CHL`)  
**Focus District (Assignment 4):** Gujranwala (`dist_code = 209`, Punjab)

---

## Repository Structure

```text
ECO346-LAB-FA24-BED-041/
├── code/
│   ├── assignment3.R
│   └── assignment4.R
├── figures/
│   ├── w1_solar_2018_vs_2023.svg
│   └── d2_fisher_5_vs_7.svg
└── README.md
```

---

## Part I: Assignment 3 — World Solar Share of Electricity

- **Focus Country (`k = 41`):** Chile (`CHL`)
- **Map Join Key:** `ISO_A3_EH` (fixes Natural Earth's `-99` assignment for France and Norway, mapping them to `FRA` and `NOR`)
- **Does Chile have a map unit after join?** Yes
- **Solar Share of Electricity (OWID):**
  - **2013:** `0.014%`
  - **2018:** `6.26%`
  - **2023:** `20.1%`
  - **Change (2013–2023):** `+20.1` percentage points
- **Africa's Share of Total Map Area:**
  - **Web Mercator (`EPSG:3857`):** `10.3%`
  - **Equal Earth (`+proj=eqearth`):** `22.2%`
- **Why Mercator distorts area:** Web Mercator preserves local angles/shapes but inflates area with distance from the equator (scaling with sec² of latitude), enlarging high-latitude regions like Europe while shrinking Africa's share relative to an equal-area projection.
- **Why not a diverging palette centered on zero:** Almost all countries experienced zero or positive growth in solar share between 2013 and 2023; a diverging palette wastes half the color ramp on virtually empty negative classes and obscures variation among positive values.
- **Generated Figure:** `figures/w1_solar_2018_vs_2023.svg`

---

## Part II: Assignment 4 — Pakistan District Food Insecurity (PSLM 2019–20)

- **Focus District (`k = 41`):** Gujranwala (`dist_code = 209`, Punjab / `pslm_prov = 2`)
- **Households in `hh_valid`:** `351` (raw total `n_households = 368`) — **Fewer than 50 HH?** No
- **Districts with `< 50` HH nationally:** `7` (out of `126` matched districts; `133` total map units)
- **Weighted Food Insecurity Share (`fies_raw > 3`):**
  - **Gujranwala:** `9.72%`
  - **Punjab (Province Average):** `12.73%`
  - **Difference (District − Province):** `-3.01` percentage points
- **5-Class Classification Breaks & Gujranwala's Class:**
  - **Quantile (5 classes):** `0.66 | 6.37 | 9.72 | 14.33 | 21.06 | 58.78` → Class **`2`**
  - **Fisher-Jenks (5 classes):** `0.66 | 7.69 | 15.06 | 23.45 | 34.82 | 58.78` → Class **`2`**
- **D2 — 7-Class Fisher-Jenks Comparison:**
  - **7-class breaks:** `0.66 | 5.02 | 10.65 | 16.97 | 24.6 | 34.82 | 45.48 | 58.78` → Gujranwala Class **`2`**
- **Generated Figure:** `figures/d2_fisher_5_vs_7.svg`
