# DATA 607, Week 10 — Noelle Messaoudi

## Assignment 10A: Sentiment Analysis

I reproduced the main sentiment analysis examples from Chapter 2 of *Text Mining with R* using Jane Austen's novels. I extended the analysis to State of the Union addresses (1790–2020) and added the Jockers-Rinker lexicon to compare four sentiment dictionaries.

- [Quarto source](10A_sentiment/sentiment_analysis.qmd)
- [Chapter 2 of Text Mining with R](https://www.tidytextmining.com/sentiment.html)
- RPubs report: pending publication.

### Rendering

I use R 4.1 or later, dplyr 1.1.1 or later, Quarto, and the R packages tidyverse, tidytext, janeaustenr, sotu, lexicon, textdata, and knitr. On the first run, load tidytext and run `get_sentiments("afinn")` and `get_sentiments("nrc")` in the R console, accepting the licenses if appropriate. Render the QMD to a self-contained HTML report and publish it to RPubs.

