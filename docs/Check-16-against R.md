# Chapter 16 checked against the book's R code

December 2026. Every R code box of chapter 16 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and 16-Generalized linear madness.jl in Pluto. Numbers and figures were compared. **The difference found is fixed;** see `Todo-16-Generalized linear madness.md`.

Note on the R run: rethinking's `Boxes_model` (16.7, 16.8) uses Stan's old array syntax, which CmdStan 2.40 refuses; m16.2 was fitted with the syntax converted.

| | Notebook | R |
|---|---|---|
| m16.1 p, k, sigma | 0.25, 5.69, 0.21 | 0.25, 5.56, 0.21 |
| 16.6 proportion choosing the majority color | 0.73 | 0.73 |
| m16.2 p[1] - p[3] | 0.26, 0.14, 0.15 | 0.26, 0.14, 0.15 |
| m16.4 phi, k, theta | 0.87, 5.95, 9.76 | 0.87, 5.94, 9.72 |
| m16.5 theta[1] - theta[3] | 0.53, 0.0047, 0.81 | 0.53, 0.0048, 0.81 |

Figures 16.2 (16.3), 16.4 (16.10, 16.12), 16.6 (16.13, 16.15), 16.16, 16.9 (16.19, 16.20) and the precis plot of m16.2 (16.8) show the same as the book.
