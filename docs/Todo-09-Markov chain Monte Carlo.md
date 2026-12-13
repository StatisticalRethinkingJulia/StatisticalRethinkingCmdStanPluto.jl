# Todo: 09.1 - 09.5 (chapter 9)

Found while comparing the notebooks with the book's code boxes (December 2026).

- [x] The chapter 9 notebooks had no snippet labels. They now label 9.1 - 9.11, 9.13 - 9.16, 9.18 and 9.20 - 9.27.
- [x] 09.4 fitted the rugged model as `m8_3s` under the heading "Code 8.14". It is now m9.1 (`stan9_1`, `m9_1s`, `fit9_1s`, `post9_1s_df`).
- [x] Added to 09.4: 9.12 (m8.3 with `quap()`: a[1] = 0.89, a[2] = 1.05, as in the book), 9.17 (the settings and run time of each chain, read from CmdStan's output files, in place of R's `show()`) and 9.19 (`pairplot` of m9.1).
- [x] Added to 09.5: 9.28 (the Cauchy example, one chain, with a trace plot) and 9.29 - 9.30 (m5.8s and m5.8s2, the leg-length model with `br` constrained to be positive, with density plots of `bl` and `br`). The legs data are simulated with Julia's random numbers, so the estimates differ from the book's.
- [x] 09.1 - 09.5 used an `html"<style>…"` cell instead of `notebook_layout()` (09.4 too, though the Todo didn't list it). All five now use `notebook_layout()`, with the same margins.
- [x] Found while checking against the book's R code (see `Check-09-against R.md`): in 09.5 m9.3 (9.24) used `alpha ~ normal(0, 1)` and m9.4 (9.26) `alpha ~ normal(0, 100)`; they now use the book's `normal(1, 10)` and `normal(0, 1000)`. m9.3: sigma = 1.57 (R: 1.62).
- [x] 9.19: the support package's `pairplot` drew scatter plots on the diagonal. It now draws the plot as rethinking's `pairs()`: densities on the diagonal, scatter plots above it and correlations below it. 06.1 (6.11) asks for base R's `pairs()` instead: `pairplot(df5; diag = :name, lower = :scatter)`.
