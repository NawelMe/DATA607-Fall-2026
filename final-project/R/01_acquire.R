# GitHub: https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project
# RPubs: https://rpubs.com/NoelleMe/1483815
# YouTube: pending video URL

# Run from the project folder. Use the snapshots unless a refresh is requested.
query_url <- function(dataset, format, parameters) {
  encoded <- vapply(parameters, URLencode, character(1), reserved = TRUE)
  query <- paste(paste0(names(encoded), "=", encoded), collapse = "&")
  paste0("https://data.ny.gov/resource/", dataset, ".", format, "?", query)
}

source_urls <- c(
  "availability_2025.csv" = query_url(
    "rc78-7x78", "csv",
    c("$where" = paste("month >= '2025-01-01T00:00:00'",
                       "AND month < '2026-01-01T00:00:00'",
                       "AND equipment_type = 'Elevator'"),
      "$order" = "month,equipment_code,station_mrn", "$limit" = "50000")
  ),
  "stations.json" = query_url(
    "39hk-dx4f", "json", c("$order" = "station_id", "$limit" = "50000")
  )
)

read_sources <- function(folder = "data", refresh = FALSE) {
  dir.create(folder, showWarnings = FALSE, recursive = TRUE)
  paths <- file.path(folder, names(source_urls))
  for (i in seq_along(paths)) {
    if (refresh || !file.exists(paths[i])) {
      temporary <- tempfile(tmpdir = folder)
      status <- download.file(source_urls[i], temporary, mode = "wb", quiet = TRUE)
      if (status != 0L || !file.rename(temporary, paths[i])) {
        unlink(temporary)
        stop("Download failed for ", names(source_urls)[i])
      }
    }
  }

  list(
    availability = read.csv(paths[1], check.names = FALSE, colClasses = "character",
                            na.strings = c("", "NA")),
    stations = jsonlite::fromJSON(paths[2])
  )
}
