# DATA 607, Week 10 — Noelle Messaoudi

## Assignment 10A — Sentiment Analysis

I reproduced the main Chapter 2 examples from *Text Mining with R* using Jane Austen's novels. I extended the analysis to State of the Union addresses (1790–2020) and added the Jockers-Rinker lexicon to compare four sentiment dictionaries.

- [Quarto source](10A_sentiment/sentiment_analysis.qmd)
- [Chapter 2](https://www.tidytextmining.com/sentiment.html)
- [Original code](https://github.com/juliasilge/tidy-text-mining/blob/main/02-sentiment-analysis.Rmd)
- [Published report on RPubs](https://rpubs.com/NoelleMe/1483422)
- [Video presentation: Watch on YouTube](https://youtu.be/1255u5oK4Mg)

## Assignment 10B — Nobel Prize API

I used R and the Nobel Prize Laureates API to retrieve JSON data, organize it into tidy tables, and answer four questions about prize categories, sharing, birthplace versus affiliation country, and age at award.

- [Quarto source](10B_nobel/nobel_prize_api.qmd)
- [Nobel Prize API documentation](https://nobelprize.readme.io/reference/getting-started)
- [API endpoint](https://api.nobelprize.org/2.1/laureates)
- [Published report on RPubs](https://rpubs.com/NoelleMe/1483424)

## How to run both reports

1. Open the Week 10 folder in [RStudio](https://posit.co/download/rstudio-desktop/) with [Quarto](https://quarto.org/docs/get-started/).
2. Open and run [setup.R](setup.R) in the R console. Review the AFINN and NRC license prompts and accept them if appropriate.
3. Open each QMD and click **Render**. The Nobel report requires internet access on its first run and automatically creates a local JSON cache in `10B_nobel/data/pages/`. The ZIP does not include the already-downloaded API pages.
4. In RStudio, choose **Publish → RPubs** for each rendered HTML report. Both QMD files use self-contained HTML.
5. Both published reports are linked above.

- [My RPubs profile (NoelleMe)](https://rpubs.com/NoelleMe)
- [My Week 10 GitHub folder](https://github.com/NawelMe/DATA607-Fall-2026/tree/main/week-10)

The QMD files are my submission sources. Both rendered reports are available on RPubs.
