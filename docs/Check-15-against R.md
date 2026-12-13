# Chapter 15 checked against the book's R code

December 2026. Every R code box of chapter 15 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 15-Missing data and other opportunities.jl in Pluto. Numbers and figures were compared. **The differences found are fixed;** see `Todo-15-Missing data and other opportunities.md`.

| | Notebook | R |
|---|---|---|
| m15.1 a, bA, bM | -0.05, -0.61, 0.05 | -0.05, -0.61, 0.05 |
| m15.2 bA, bM | -0.55, 0.19 | -0.54, 0.20 |
| m15.3 a, bS | 1.11, 0.69 | 1.11, 0.69 |
| m15.4 a, bS | 1.80, 0.83 | 1.80, 0.83 |
| m15.5 bM, bB | -0.54, 0.50 | -0.54, 0.49 |
| m15.6 bM, bB | -0.64, 0.59 | -0.64, 0.60 |
| m15.7 bM, bB | -0.64, 0.59 | -0.65, 0.59 |
| 15.25 - 15.28 moralizing gods tables | the same | |
| m15.8 a, b, k | 1.61, -0.80, 0.46 | 1.61, -0.80, 0.46 |

The data of 15.11 and 15.29 were simulated with Julia's random numbers; the notebook now uses R's. The other simulations (15.7 - 15.10, 15.15, 15.39) aren't seeded in the book.

Figures 15.1 (15.2), 15.2 (15.6), 15.4 (15.20 - 15.22) and 15.6 (15.26) show the same as the book.
