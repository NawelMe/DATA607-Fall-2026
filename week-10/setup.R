# Run this script once in RStudio before rendering the two reports.
required <- c("tidyverse", "tidytext", "janeaustenr", "sotu", "lexicon",
              "textdata", "httr", "jsonlite", "knitr", "rmarkdown")
missing <- setdiff(required, rownames(installed.packages()))
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
if (getRversion() < "4.1.0") stop("Please update R to version 4.1 or newer.")
if (packageVersion("dplyr") < "1.1.1") {
  install.packages("dplyr", repos = "https://cloud.r-project.org")
}
# Run interactively and accept each lexicon's license if appropriate.
library(tidytext)
get_sentiments("afinn")
get_sentiments("nrc")
