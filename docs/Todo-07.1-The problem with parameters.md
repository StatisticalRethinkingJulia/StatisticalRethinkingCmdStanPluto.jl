# Todo: 07.1-The problem with parameters.jl

Found while checking chapter 7 (December 2026).

- [x] `stan7_1` declared `real<lower = 0> log_sigma` and used it as the standard deviation (`brain ~ normal(mu, log_sigma)`). It now uses an unconstrained `log_sigma ~ normal(0, 1)` and `exp(log_sigma)`, as the book's m7.1 does, and the summary cell shows `exp(mean(log_sigma))` instead of `log(mean(log_sigma))`. Estimates: a = 0.53, bA = 0.17 (book: 0.53, 0.17). log_sigma = -1.42 is the posterior mean; the book's -1.71 is the `quap()` mode.
- [x] After this fix `stan7_1` and `stan7_1a` were the same model, and `stan7_1b` was that model written with a loop. Both are removed; the regression line and the R² cells use m7.1 (`ms7_1s`).
