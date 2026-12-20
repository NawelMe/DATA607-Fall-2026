GitHub: https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project
RPubs: https://rpubs.com/NoelleMe/1483815
Video presentation: https://youtu.be/u0DrCcPnaqI

GETTING AROUND NYC
Noelle Messaoudi | DATA 607

Open project.html in a web browser to preview the report. Knit project.Rmd to regenerate the report for submission. Open the presentation
in PowerPoint and use Presenter View for the timed speaker notes. The recorded
walkthrough includes English on-screen captions. Its transcript is included.

To reproduce the analysis, extract the ZIP and open the nyc_elevators folder
as your working directory. Use R 4.3 or later and an available Pandoc
installation. RStudio includes Pandoc.

Install the two direct R dependencies once:
  install.packages(c("jsonlite", "rmarkdown"))

From a terminal in the project folder:
  Rscript run_analysis.R
  Rscript -e 'rmarkdown::render("project.Rmd")'

In RStudio, source run_analysis.R or open project.Rmd and select Knit.
The first command writes the CSV outputs and chart images in results/.
The second renders the report from the same R functions and raw snapshots.

The raw CSV and JSON are included, so the commands above work offline once
R, packages, and Pandoc are installed. To re-download the two public sources:
  Rscript run_analysis.R --refresh

Refresh replaces the local snapshots. The station API is a current
directory, so keep the original snapshots to reproduce the submitted results.
The source endpoints are declared in R/01_acquire.R. The acquisition query
retrieves the complete 2025 elevator-only CSV and the full station directory.
The MTA assigns fixed IDs to stations and elevator assets.
The source snapshots were downloaded on November 17, 2026, New York time.

Source files
  R/01_acquire.R       Public endpoint queries and CSV and JSON readers
  R/02_analyze.R       Tidy join, validation, summaries, and cluster bootstrap
  R/03_figures.R       Coverage, monthly availability, and interval plots
  run_analysis.R      Command-line entry point for analysis and exports
  project.Rmd         Reproducible report
  report.css          Styles for the HTML report

The recording is a narrated demonstration with synthetic speech. Use the
presentation speaker notes for the separate 10-minute class presentation.
