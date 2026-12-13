# Chapter 13 checked against the book's R code

December 2026. Every R code box of chapter 13 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 13-Models with memory.jl in Pluto. Numbers and figures were compared. **The difference found is fixed;** see `Todo-13-Models with memory.md`.

Notes on the R run: 13.20 reruns m13.3 from compiled Stan code with `stan(fit=...)`, which cmdstanr doesn't offer; 13.30 plots the ESS of m13.4 and m13.4nc, which this rethinking version doesn't report the same way.

| | Notebook | R |
|---|---|---|
| m13.2 a_bar, sigma | 1.35, 1.63 | 1.35, 1.62 |
| 13.4 WAIC m13.2, m13.1 | 200.0, 213.3 | 200.2, 213.9 |
| m13.3 a_pond[1], a_pond[3] | 1.66, -0.64 | 1.66, -0.64 |
| m13.4 b[1] - b[4] | -0.14, 0.39, -0.48, 0.28 | -0.13, 0.39, -0.48, 0.27 |
| m13.4 a[2] | 4.67 | 4.69 |
| 13.24 WAIC m13.5, m13.4 | 531.0, 532.0 | 531.4, 531.9 |
| 13.25 m13.6 sigma_b | 0.57 | 0.57 |
| m13.7 (devil's funnel) | R-hat 1.14, 526 divergent transitions | R-hat 1.17, divergent transitions |
| m13.7nc v, z | 0.00, -0.03 | -0.06, -0.02 |
| 13.36 - 13.38 average actor, L/N | 0.71 (0.45 - 0.89) | about 0.7 (0.45 - 0.9) |

The ponds of 13.8 and 13.11 were simulated with Julia's random numbers; the notebook now uses R's (`set.seed(5005)`).

Figures 13.1 (13.5), 13.2 (13.6), 13.3 (13.18), the coefficients of m13.4 (13.22), 13.5 (13.27), 13.6 (13.30), the posterior of a[5] (13.33) and 13.7 (13.37 - 13.39) show the same as the book.
