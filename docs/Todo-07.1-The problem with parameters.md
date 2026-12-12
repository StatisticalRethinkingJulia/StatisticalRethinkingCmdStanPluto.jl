# Todo: 07.1-The problem with parameters.jl

Found while checking chapter 7 (December 2026).

- [ ] `stan7_1` declares `real<lower = 0> log_sigma` and uses it as the standard deviation (`brain ~ normal(mu, log_sigma)`). The book's m7.1 uses `exp(log_sigma)` with an unconstrained `log_sigma ~ normal(0, 1)`.
