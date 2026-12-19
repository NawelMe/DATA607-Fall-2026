# DATA 607 – Build a Personalized Recommendation System

I extended my Week 3A Global Baseline Estimate using user-to-user collaborative filtering in R. I reused the original course movie ratings and the constructed Week 2 ratings, predicted up to three unrated titles per rater, and used leave-one-rating-out cross-validation to compare RMSE and MAE on identical held-out ratings.

- [Quarto notebook](personalized_recommender.qmd)
- [Original Week 3A report](https://rpubs.com/NoelleMe/1461068)
- [Original ratings data](../../week-03/)
- [Rendered report on RPubs](https://rpubs.com/NoelleMe/1483740)
- [Video presentation on YouTube](https://youtu.be/fk3quI0KLuw)

To reproduce the report, open the `.qmd` file in RStudio and click **Render**. The analysis uses base R and `knitr` (the usual R Quarto rendering engine). Exact CSV snapshots are embedded as a fallback for the original GitHub data URLs, so no extra files are needed.
