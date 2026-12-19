# GitHub: https://github.com/NawelMe/DATA607-Fall-2026/tree/main/final-project
# RPubs: https://rpubs.com/NoelleMe/1483815
# YouTube: pending video URL

ink <- "#152730"
muted <- "#40535B"
teal <- "#006B62"
blue <- "#264974"
grid <- "#D4DFE1"
paper <- "#E7EFF1"

start_plot <- function(xlim, ylim, xlab, ylab) {
  par(mar = c(4.5, 5.0, 1, 1.2), mgp = c(2.65, 0.68, 0), las = 1,
      family = "sans", col = ink, col.axis = ink, col.lab = ink,
      cex.axis = 0.96, cex.lab = 1.02, xaxs = "i", yaxs = "i")
  plot(NA, xlim = xlim, ylim = ylim, xlab = xlab, ylab = ylab,
       axes = FALSE, frame.plot = FALSE)
}

coverage_plot <- function(results) {
  d <- results$coverage
  start_plot(c(0.4, 15.5), c(0, 219), "Month of 2025", "Elevator-month records")
  ticks <- seq(0, 200, by = 50)
  abline(h = ticks, col = grid)
  axis(2, at = ticks)
  axis(1, at = 1:12, labels = month.abb, tick = FALSE)
  for (i in seq_along(boroughs)) {
    these <- d[d$borough == boroughs[i], ]
    offset <- if (i == 1) -0.18 else 0.18
    x <- seq_len(nrow(these)) + offset
    color <- c(teal, blue)[i]
    rect(x - 0.15, 0, x + 0.15, these$recorded,
         col = paper, border = color, lwd = 0.9)
    rect(x - 0.15, 0, x + 0.15, these$used, col = color, border = color)
    text(12.65, mean(these$used), boroughs[i], pos = 4, col = color, font = 2)
  }
}

monthly_plot <- function(results) {
  d <- results$monthly
  start_plot(c(0.5, 15.5), c(95, 100), "Month of 2025", "Availability (%)")
  ticks <- 95:100
  abline(h = ticks, col = grid)
  axis(2, at = ticks)
  axis(1, at = 1:12, labels = month.abb, tick = FALSE)
  for (i in seq_along(boroughs)) {
    these <- d[d$borough == boroughs[i], ]
    color <- c(teal, blue)[i]
    lines(1:12, these$availability_pct, type = "o", lwd = 2.6,
          pch = c(16, 17)[i], lty = c(1, 2)[i], col = color)
    text(12.25, tail(these$availability_pct, 1), boroughs[i],
         pos = 4, col = color, font = 2)
  }
}

interval_plot <- function(results) {
  d <- results$comparison
  low <- min(0, d$ci_low_pp)
  high <- max(0, d$ci_high_pp)
  start_plot(c(low - 0.55, high + 0.55), c(0, 1.2),
             "Queens minus Manhattan (percentage points)", "")
  top <- 0.53
  abline(v = 0, lty = 2, col = muted, lwd = 1.6)
  axis(1)
  segments(d$ci_low_pp, top, d$ci_high_pp, top, col = teal, lwd = 3)
  segments(c(d$ci_low_pp, d$ci_high_pp), top - 0.08,
           c(d$ci_low_pp, d$ci_high_pp), top + 0.08, col = teal, lwd = 3)
  points(d$gap_pp, top, pch = 19, cex = 1.7, col = teal)
  text(d$gap_pp, top + 0.19, sprintf("%+.2f pp", d$gap_pp), col = teal, font = 2)
  text(0, 0.91, "No gap", col = muted)
}
