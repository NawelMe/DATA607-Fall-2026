# DATA 607, Week 9 — Noelle Messaoudi

## NY Times API

I used the NYT Books API to compare Hardcover Fiction best-seller lists from November 8, 2026 and November 9, 2025. The report includes the R code, data cleaning, tables, a chart, and conclusions.

- [Published report on RPubs](https://rpubs.com/NoelleMe/1473089)
- [Quarto source](nyt_books_api.qmd)
- [Approach](nyt_books_api_approach.qmd)
- [Saved JSON data](data/)

## Tidyverse CREATE

My vignette uses `tidyr::complete()` to add missing fish-station combinations and calculate detection proportions. It includes annotated code, summaries, and a plot using the built-in `fish_encounters` dataset.

- [Published Tidyverse vignette on RPubs](https://rpubs.com/NoelleMe/1473094)
- [Quarto source in this repository](vignettes/noelle_m_tidyr_complete.qmd)
- [Vignette in the shared class repository](https://github.com/DW8888/fall2027-data607-tidyverse-assignment/blob/main/noelle_m_tidyr_complete.qmd)
- [Merged class pull request #6](https://github.com/DW8888/fall2027-data607-tidyverse-assignment/pull/6)

## Tidyverse EXTEND

I extended Troy Tournat’s cherry blossom vignette using the same dataset. The extension uses `tidyr::complete()` to track missing bloom dates and compares annual averages for all sites reporting that season with averages for a fixed set of sites. It applies the same concern about missing records and denominators that motivated my CREATE vignette.

- [Troy Tournat’s original vignette](https://github.com/DW8888/fall2027-data607-tidyverse-assignment/blob/main/troy-tournat_vignette.qmd)
- [Extension Quarto source](https://github.com/NawelMe/fall2027-data607-tidyverse-assignment/blob/bcd9852746406efd826d4336c2a16d3013231ee2/Noelle_Messaoudi_Troy_Tournat_Extension.qmd)
- [Class pull request #35](https://github.com/DW8888/fall2027-data607-tidyverse-assignment/pull/35)
