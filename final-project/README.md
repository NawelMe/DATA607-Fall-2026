# Getting Around NYC: Subway elevator reliability in Queens and Manhattan (2025)

**Noelle Messaoudi | CUNY SPS DATA 607, Fall 2026 | Instructor Darwhin Gomez**

## Project links

- [GitHub project](https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project)
- [RPubs report](https://rpubs.com/NoelleMe/1483815)
- [Video presentation (YouTube)](https://youtu.be/u0DrCcPnaqI)

## Research question

What was the difference (Queens minus Manhattan) in the percentage of eligible subway elevator-hours that elevators were working in 2025?

The observed rates were 98.31% in Queens and 97.07% in Manhattan, a difference of 1.24 percentage points. The original R station-complex bootstrap (10,000 resamples; seed 607) reported a 95% percentile interval of 0.05 to 2.68 percentage points. The gap fell to 1.16 percentage points with equal elevator weights and to 0.29 points when I restricted the analysis to NYCT-managed elevators. For third-party-managed elevators, availability was 97.91% in Queens and 92.34% in Manhattan. I treat these comparisons as descriptive. They do not establish a causal effect of management or borough. The bootstrap interval is exploratory and describes variation in the mix of observed 2025 station complexes.

## Reproduce the analysis

Download or clone the repository and open the `final-project` folder in RStudio. The two archived snapshots in `data/` correspond to the original analysis. Install dependencies once:

```r
install.packages(c("jsonlite", "rmarkdown"))
```

From the project folder, run:

```sh
Rscript run_analysis.R
Rscript -e 'rmarkdown::render("project.Rmd")'
```

Or open `project.Rmd` in RStudio and click Knit. Use R 4.3+ and Pandoc. The source snapshots enable offline analysis once dependencies are installed. `Rscript run_analysis.R --refresh` retrieves new snapshots, which may differ from the original.

- [Original proposal, revised in response to feedback](Proposal.txt)
- [R Markdown report](project.Rmd)
- [Analysis entry point](run_analysis.R)
- [Acquisition](R/01_acquire.R), [analysis](R/02_analyze.R), [figures](R/03_figures.R)
- [Saved results](results/)
- [Presentation and speaker notes](NYC_Elevator_Presentation.pptx)
- [Recorded walkthrough transcript](Walkthrough_Transcript.txt)
- [Detailed reproduction notes](README.txt)

Data sources: [MTA Elevator and Escalator Availability](https://data.ny.gov/d/rc78-7x78) and [MTA Subway Stations](https://data.ny.gov/d/39hk-dx4f).
