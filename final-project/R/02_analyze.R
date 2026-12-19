# GitHub: https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project
# RPubs: https://rpubs.com/NoelleMe/1483815
# YouTube: pending video URL

boroughs <- c("Queens", "Manhattan")

prepare_data <- function(inputs) {
  assets <- inputs$availability
  stations <- inputs$stations[c("station_id", "complex_id", "stop_name", "borough")]
  # Keep one copy of each identical station identity across GTFS stop records.
  lookup <- unique(stations)
  stopifnot(!anyNA(lookup$station_id), !anyDuplicated(lookup$station_id))

  month <- as.Date(substr(assets$month, 1, 10))
  stopifnot(!anyNA(month))
  use <- format(month, "%Y") == "2025" &
    assets$equipment_type == "Elevator" & assets$borough %in% boroughs
  assets <- assets[use, ]
  station_index <- match(assets$station_mrn, lookup$station_id)
  station_borough <- c(Q = "Queens", M = "Manhattan")[lookup$borough[station_index]]
  stopifnot(!anyNA(station_index),
            all(assets$borough == station_borough),
            all(assets$station_complex_mrn == lookup$complex_id[station_index]))

  rows <- data.frame(
    month = month[use],
    borough = unname(station_borough),
    equipment = assets$equipment_code,
    station = lookup$stop_name[station_index],
    complex = lookup$complex_id[station_index],
    manager = assets$managed_by,
    available = as.numeric(assets[["_24_hour_hours_available"]]),
    eligible = as.numeric(assets[["_24_hour_total_hours"]]),
    published = as.numeric(assets[["_24_hour_availability"]])
  )
  key <- rows[c("equipment", "month")]
  tolerance <- 1e-6
  stopifnot(!anyNA(key), !anyDuplicated(key),
            !anyNA(rows[c("available", "eligible")]),
            all(rows$available >= -tolerance),
            all(rows$eligible >= 0),
            all(rows$available <= rows$eligible + tolerance),
            all(is.na(rows$published) == (rows$eligible == 0)))
  valid <- rows[rows$eligible > 0, ]
  stopifnot(all(abs(valid$available / valid$eligible - valid$published) < tolerance),
            !anyDuplicated(unique(rows[c("equipment", "complex")])$equipment),
            length(unique(rows$month)) == 12L)

  list(rows = rows, valid = valid, station_rows = nrow(stations),
       station_ids = nrow(lookup))
}

rate <- function(rows) {
  100 * sum(rows$available) / sum(rows$eligible)
}

analyze <- function(prepared, draws = 10000L, seed = 607L) {
  rows <- prepared$rows
  valid <- prepared$valid
  coverage <- aggregate(
    cbind(recorded = rep(1L, nrow(rows)), used = as.integer(rows$eligible > 0)),
    rows[c("borough", "month")], sum
  )
  monthly <- aggregate(cbind(available, eligible) ~ borough + month, valid, sum)
  monthly$availability_pct <- 100 * monthly$available / monthly$eligible
  complexes <- aggregate(cbind(available, eligible) ~ borough + complex, valid, sum)
  elevators <- aggregate(cbind(available, eligible) ~ borough + equipment, valid, sum)
  elevators$availability_pct <- 100 * elevators$available / elevators$eligible

  summary <- do.call(rbind, lapply(boroughs, function(borough) {
    observed <- rows[rows$borough == borough, ]
    measured <- valid[valid$borough == borough, ]
    elevator <- elevators[elevators$borough == borough, ]
    data.frame(
      borough = borough, recorded = nrow(observed), used = nrow(measured),
      zero_hours = sum(observed$eligible == 0),
      elevators = nrow(elevator),
      complexes = sum(complexes$borough == borough),
      available = sum(measured$available),
      eligible = sum(measured$eligible),
      availability_pct = rate(measured),
      equal_elevator_pct = mean(elevator$availability_pct),
      nyct_pct = rate(measured[measured$manager == "NYCT", ]),
      below_95 = sum(elevator$availability_pct < 95)
    )
  }))

  # Draw complexes within each borough. Each draw keeps its elevators and months.
  queens <- complexes[complexes$borough == "Queens", ]
  manhattan <- complexes[complexes$borough == "Manhattan", ]
  resampled_rate <- function(group) {
    index <- sample.int(nrow(group), replace = TRUE)
    rate(group[index, ])
  }
  set.seed(seed)
  boot <- replicate(draws, resampled_rate(queens) - resampled_rate(manhattan))
  interval <- unname(quantile(boot, c(0.025, 0.975)))
  paired <- reshape(monthly[c("month", "borough", "availability_pct")],
                    idvar = "month", timevar = "borough", direction = "wide")
  queens_months <- sum(paired$availability_pct.Queens > paired$availability_pct.Manhattan)

  list(summary = summary, coverage = coverage, monthly = monthly,
       complexes = complexes, elevators = elevators, boot = boot,
       comparison = data.frame(
         gap_pp = diff(rev(summary$availability_pct)),
         ci_low_pp = interval[1], ci_high_pp = interval[2],
         equal_elevator_gap_pp = diff(rev(summary$equal_elevator_pct)),
         nyct_gap_pp = diff(rev(summary$nyct_pct)),
         queens_higher_months = queens_months, draws = draws, seed = seed
       ))
}
