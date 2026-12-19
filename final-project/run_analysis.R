# GitHub: https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project
# RPubs: https://rpubs.com/NoelleMe/1483815
# YouTube: pending video URL

# Run from the project folder with Rscript run_analysis.R.
# Add --refresh to acquire fresh snapshots from the public endpoints.
source("R/01_acquire.R")
source("R/02_analyze.R")
source("R/03_figures.R")

refresh <- "--refresh" %in% commandArgs(trailingOnly = TRUE)
inputs <- read_sources(refresh = refresh)
data <- prepare_data(inputs)
results <- analyze(data)

dir.create("results", showWarnings = FALSE)
for (name in c("summary", "coverage", "monthly", "comparison", "elevators")) {
  write.csv(results[[name]], file.path("results", paste0(name, ".csv")), row.names = FALSE)
}
write.csv(data$rows, "results/joined_elevator_months.csv", row.names = FALSE)
figures <- list(coverage = coverage_plot, monthly = monthly_plot, interval = interval_plot)
for (name in names(figures)) {
  png(file.path("results", paste0(name, ".png")), width = 1440,
      height = if (name == "interval") 425 else 645, res = 175)
  figures[[name]](results)
  invisible(dev.off())
}

cat("Availability CSV rows:", nrow(inputs$availability), "\n")
cat("Station API rows:", data$station_rows, "\n")
cat("Distinct station IDs:", data$station_ids, "\n\n")
print(results$summary, row.names = FALSE)
cat("\n")
print(results$comparison, row.names = FALSE)
