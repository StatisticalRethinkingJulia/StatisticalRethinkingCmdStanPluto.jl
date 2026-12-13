# Chapter 14 checked against the book's R code

December 2026. Every R code box of chapter 14 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 14-Adventures in covariance.jl in Pluto. Numbers and figures were compared. **The differences found are fixed;** see `Todo-14-Adventures in covariance.md`.

Not checked in R: the R packages ellipse (14.9, 14.15, 14.17, 14.34), dagitty (14.29) and ape (14.47 - 14.54, the phylogenetic regressions m14.10 and m14.11) aren't installed here. 14.20 plots the ESS, which this rethinking version doesn't report the same way.

| | Notebook | R |
|---|---|---|
| m14.1 a, b | 3.65, -1.13 | 3.65, -1.13 |
| m14.4 bEW | 0.40 | 0.40 |
| m14.5 bEW, bQW | 0.64, -0.41 | 0.64, -0.40 |
| m14.6 bQE, bEW | 0.59, -0.05 | 0.59, -0.05 |
| m14.4x, m14.6x bEW (14.28 data) | -0.11, 0.29 | -0.11, 0.29 |
| m14.7 Rho_gr[1,2] | -0.41 | -0.40 |
| m14.7 Rho_d[1,2], sigma_d | 0.88, 1.10 | 0.88, 1.10 |
| m14.9 bG, bM | 0.12, 0.89 | 0.12, 0.89 |

The data of 14.7, 14.10, 14.23 and 14.28 were simulated with Julia's random numbers; the notebook now uses R's.

Figures 14.2 (14.9), 14.3 (14.11 - 14.13), 14.4 (14.14 - 14.17), 14.7 (14.22), 14.8 (14.34, 14.36), 14.10 (14.38), 14.11 (14.41) and 14.12 (14.44, 14.45) show the same as the book.
