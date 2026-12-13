# Todo: 06.4-Confronting confounding.jl

Found while checking against the book's R code (December 2026); see `Check-06-against R.md`. All fixed.

- [x] **Bug fixed:** m6.13s (not a book model) used `b_CB * C + b_CY * C`, so `b_CB` and `b_CY` weren't identified; it now uses `b_CB * B`.
- [x] m6.16s regressed D on S twice and on A twice (`b_SW * S + b_SM * S`, `b_SA * A + b_AM * A`) without priors; it didn't converge (R-hat 1.32, b_SW -170 +- 460). It isn't a book model and is removed, with its plot.
- [x] m6.17s and m6.18s (not book models: the effect of W on D with each adjustment set of 6.30) had no priors on `a` and the slopes; they now use the priors of chapter 5, normal(0, 0.2) and normal(0, 0.5). A note explains what they show.
