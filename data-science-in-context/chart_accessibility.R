# DATA 607 - Data Science in Context
# When a Chart Is Hard to Read - Noelle Messaoudi
# Reconstructed companion example using the fictional values on slides 2-7.
# To install the packages, run once: install.packages(c("ggplot2", "colorspace"))

library(ggplot2)
library(colorspace)

# The example uses fictional clinic appointment wait times in days.
clinic_waits <- data.frame(
  month = factor(rep(c("Jan", "Feb", "Mar", "Apr"), 2),
                 levels = c("Jan", "Feb", "Mar", "Apr")),
  clinic = factor(rep(c("Clinic A", "Clinic B"), each = 4),
                  levels = c("Clinic A", "Clinic B")),
  wait_days = c(12, 18, 24, 30, 28, 25, 22, 18)
)

# Use the same y-axis limits and breaks in every graph.
base_plot <- ggplot(clinic_waits, aes(month, wait_days, group = clinic)) +
  scale_y_continuous(breaks = seq(0, 30, 10), limits = c(0, 35)) +
  labs(x = NULL, y = "Appointment wait (days)", color = NULL)

# Slide 2: intentionally difficult chart - color alone identifies the clinics.
before <- base_plot +
  geom_line(aes(color = clinic), linewidth = 0.4) +
  scale_color_manual(values = c("Clinic A" = "#FF0000", "Clinic B" = "#008000")) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom")

# Slide 3: simulate full deuteranopia with the Machado et al. (2009) model,
# implemented by colorspace. The simulation illustrates one type of CVD;
# it is not a prediction of how every person sees color.
simulated_palette <- setNames(
  deutan(c("#FF0000", "#008000"), severity = 1),
  c("Clinic A", "Clinic B")
)
simulated <- base_plot +
  geom_line(aes(color = clinic), linewidth = 0.4) +
  scale_color_manual(values = simulated_palette) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom")

# Slides 4-5: preserve the data but use redundant visual identifiers.
# Both clinics get a different shape AND line style. Direct labels let
# readers identify the series without repeatedly consulting a legend.
last_month <- subset(clinic_waits, month == "Apr")

after <- base_plot +
  aes(color = clinic, shape = clinic, linetype = clinic) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3.5) +
  geom_text(data = last_month, aes(label = clinic),
            hjust = -0.12, color = "#171F30", size = 4.5,
            show.legend = FALSE) +
  scale_color_manual(values = c("Clinic A" = "#005780", "Clinic B" = "#8C4500")) +
  scale_shape_manual(values = c("Clinic A" = 16, "Clinic B" = 17)) +
  scale_linetype_manual(values = c("Clinic A" = "solid", "Clinic B" = "dashed")) +
  scale_x_discrete(expand = expansion(add = c(0.6, 0.95))) +
  theme_minimal(base_size = 18) +
  theme(legend.position = "none", panel.grid.minor = element_blank(),
        panel.grid.major.x = element_blank())

print(before)
print(simulated)
print(after)

# Slide 6: a text alternative and exact data; include these in the
# surrounding report or accessible dashboard, not just inside a PNG.
summary_text <- paste(
  "Fictional clinic appointment wait times, January to April.",
  "Clinic A rises from 12 to 30 days; Clinic B falls from 28 to 18 days.",
  "In April, Clinic A has a 12-day longer wait."
)
cat(summary_text, "\n")
print(clinic_waits, row.names = FALSE)

# Slide 7: calculate the difference and check against the slide.
april_gap <- with(last_month, wait_days[clinic == "Clinic A"] -
                              wait_days[clinic == "Clinic B"])
stopifnot(april_gap == 12)
cat("April gap:", april_gap, "days\n")

# Save the figures if needed.
# ggsave("clinic_before.png", before, width = 8, height = 5, dpi = 180)
# ggsave("clinic_simulated.png", simulated, width = 8, height = 5, dpi = 180)
# ggsave("clinic_after.png", after, width = 8, height = 5, dpi = 180)

# References
# https://www.nei.nih.gov/eye-health-information/eye-conditions-and-diseases/color-blindness
# https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html
# https://www.w3.org/WAI/tutorials/images/complex/
# https://ggplot2.tidyverse.org/reference/scale_manual.html
