# Chapter 11 checked against the book's R code

December 2026. Every R code box of chapter 11 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 11-God spiked the integers.jl in Pluto. Numbers and figures were compared. **The difference found is fixed;** see `Todo-11-God spiked the integers.md`.

Notes on the R run:
- The Stan code of 11.56 and 11.59 uses the old array syntax (`int career[N];`), which Stan 2.33 and later reject; it was run as `array[N] int career;`.
- 11.22 compares a model fitted by cmdstanr directly with m11.4; rethinking's `compare` can't do that with cmdstanr.

| | Notebook | R |
|---|---|---|
| 11.9 mean prior difference between treatments, b ~ N(0, 0.5) | 0.097 | 0.098 |
| m11.4 a[1], a[2], b[1] - b[4] | -0.44, 3.90, -0.04, 0.48, -0.39, 0.37 | -0.46, 3.94, -0.03, 0.49, -0.38, 0.38 |
| 11.15 proportions of actor 1 | 0.33 0.50 0.28 0.56 | 0.33 0.50 0.28 0.56 |
| 11.20 PSIS m11.5, m11.4 | 530.9, 532.0 | 530.3, 532.0 |
| 11.23 proportional odds of switching treatment | 0.92 | 0.93 |
| 11.26 PSIS m11.6 (aggregated) | 114.2 | 114.5 |
| 11.27 deviance aggregated, not aggregated | 11.79, 20.65 | 11.79, 20.65 |
| m11.7 a[1], a[2] | -0.22, -0.83 | -0.22, -0.83 |
| 11.30 diff_a, diff_p | 0.61, 0.14 | 0.61, 0.14 |
| m11.8 delta[1], delta[6] | 1.09, -2.20 | 1.09, -2.20 |
| 11.33 diff_a, diff_p | -0.10, -0.02 | -0.10, -0.02 |
| m11.10 a[1], a[2], b[1], b[2] | 3.32, 3.61, 0.38, 0.19 | 3.32, 3.61, 0.38, 0.19 |
| 11.46 PSIS m11.10, m11.9 | 85.8, 141.5 | 85.7, 141.9 |
| m11.11 b[1], b[2], g | 0.26, 0.28, 1.17 | 0.26, 0.29, 1.18 |
| m11.13 a[1], a[2], b | -2.15, -1.80, 0.14 | -2.13, -1.79, 0.13 |
| 11.58 change in probability | 0.04 | 0.04 |
| 11.62 - 11.63 probability of admission | 0.388 | 0.388 |

The careers of 11.55 were simulated with Julia's random numbers; the notebook now uses R's (`set.seed(34302)`). The data of 11.35, of the monasteries (11.50 - 11.54) and of the family incomes (11.59) are simulated in the book without a seed, so m11.12 and m11.14 differ: lambda_old, lambda_new = 1.22, 0.58 in the notebook and 1.53, 0.49 in this R run (both simulated with 1.5 and 0.5).

Figures 11.2 and 11.3 (11.5 - 11.8), 11.4 and 11.5 (11.12 - 11.17), 11.6 (11.31), 11.7 (11.33), 11.8 (11.38 - 11.44), 11.9 and 11.10 (11.47 - 11.49) show the same as the book.
