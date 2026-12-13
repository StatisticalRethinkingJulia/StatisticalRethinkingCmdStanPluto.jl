# Todo: 07.1-The problem with parameters.jl

Found while checking chapter 7 (December 2026).

- [x] `stan7_1` declared `real<lower = 0> log_sigma` and used it as the standard deviation (`brain ~ normal(mu, log_sigma)`). It now uses an unconstrained `log_sigma ~ normal(0, 1)` and `exp(log_sigma)`, as the book's m7.1 does, and the summary cell shows `exp(mean(log_sigma))` instead of `log(mean(log_sigma))`. Estimates: a = 0.53, bA = 0.17 (book: 0.53, 0.17). log_sigma = -1.42 is the posterior mean; the book's -1.71 is the `quap()` mode.
- [x] After this fix `stan7_1` and `stan7_1a` were the same model, and `stan7_1b` was that model written with a loop. Both are removed; the regression line and the R² cells use m7.1 (`ms7_1s`).
- [x] Found while checking against the book's R code (see `Check-07-against R.md`): Figure 7.3 sampled m7.1 - m7.6 with an estimated sigma, so m7.5 and m7.6 didn't reach R² = 1 and their bands didn't shrink. As in the book, the models are now fitted with `quap`, m7.6 has sigma fixed at 0.001, and the band is the 89% interval of mu: R² = 0.49, 0.54, 0.68, 0.81, 0.99, 1.0 (book: 0.51, 0.54, 0.69, 0.82, 0.99, 1).
- [x] `sppnames` spelled `:hapilis` (also in 07.1b); it is now `:habilis`.
