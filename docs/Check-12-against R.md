# Chapter 12 checked against the book's R code

December 2026. Every R code box of chapter 12 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 12-Monsters and mixtures.jl in Pluto. Numbers and figures were compared. **The difference found is fixed;** see `Todo-12-Monsters and mixtures.md`.

Notes on the R run: 12.32 needs the R package gtools, which isn't installed (12.33 depends on it); 12.28 adds to a plot started in 12.27.

| | Notebook | R |
|---|---|---|
| m12.1 a[1], a[2], phi, theta, da | -0.43, -0.33, 1.01, 3.01, -0.11 | -0.45, -0.31, 1.01, 3.01, -0.14 |
| m12.2 a[1], a[2], b[1], b[2] | 0.92, 0.99, 0.24, 0.27 | 0.90, 1.07, 0.25, 0.26 |
| m12.3 ap, al | -1.27, 0.01 | -1.28, 0.01 |
| 12.10 probability of drinking, rate of work | 0.226, 1.019 | 0.224, 1.015 |
| 12.15 log cumulative odds | -1.92 -1.27 -0.72 0.25 0.89 1.77 | -1.92 -1.27 -0.72 0.25 0.89 1.77 |
| m12.4 cutpoints | -1.92 -1.27 -0.72 0.25 0.89 1.77 | -1.92 -1.27 -0.72 0.25 0.89 1.77 |
| 12.19 cumulative probabilities | 0.128 0.220 0.328 0.562 0.709 0.854 | 0.128 0.220 0.328 0.562 0.709 0.854 |
| 12.20 - 12.23 probabilities and mean response | 0.13 0.09 0.11 0.23 0.15 0.15 0.15, 4.20; 0.08 0.06 0.08 0.21 0.16 0.18 0.22, 4.73 | the same |
| m12.5 bIC, bIA, bC, bI, bA | -1.23, -0.44, -0.34, -0.29, -0.47 | -1.23, -0.44, -0.34, -0.29, -0.47 |
| m12.6 bE, bC, bI, bA | -0.31, -0.96, -0.72, -0.70 | -0.31, -0.96, -0.72, -0.70 |
| m12.7 bE | -0.10 | -0.10 |

The monks of 12.7 were simulated with Julia's random numbers; the notebook now uses R's (`set.seed(365)`).

Figures 12.1 (12.1 - 12.4), 12.2 (12.5 - 12.6), 12.3 (12.8), 12.4 (12.13 - 12.15), 12.5 (12.25 - 12.29), 12.7 (the Dirichlet prior, 12.33) and 12.8 (12.36) show the same as the book.
