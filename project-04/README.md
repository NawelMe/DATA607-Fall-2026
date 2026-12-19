# DATA 607 - Project 4: Spam / Ham Classification

**Noelle Messaoudi | Fall 2026**

This report builds a multinomial Naive Bayes spam classifier in R using the public SpamAssassin corpus. I compare word counts with and without HTML tags, evaluate on held-out messages and two separate archive collections, and examine which words drive the predictions.

## Reproduce the report

1. Install R, RStudio, and Quarto.
2. Install the required R packages if needed: `install.packages(c("tidyverse", "knitr", "scales"))`. The notebook requires dplyr 1.1.4 or newer.
3. Open `project4_spam_classifier.qmd` in RStudio and click **Render**. Internet access is needed the first time to download four archives from the [SpamAssassin public corpus](https://spamassassin.apache.org/old/publiccorpus/).
4. The report produces a self-contained HTML page. Publish the rendered report to RPubs or upload the HTML to the public repository.

The downloaded files stay in the local `corpus/` directory, excluded by `.gitignore`. No email data needs to be committed. Treat the messages as text only; do not send them or open their attachments.

## Submission links

- [Quarto source](project4_spam_classifier.qmd)
- [Rendered report on RPubs](https://rpubs.com/NoelleMe/1483781)
- [Video presentation on YouTube](https://youtu.be/J_q1sDTK20w)

## Video Presentation

[![Watch the Project 4 video presentation](https://img.youtube.com/vi/J_q1sDTK20w/hqdefault.jpg)](https://youtu.be/J_q1sDTK20w)

Click the thumbnail to watch the presentation on YouTube.
