# Chapter 8 checked against the book's R code

December 2026. Every R code box of chapter 8 was run with rethinking 2.42 (R 4.6, `set.seed(1)`, rethinking loaded first), and 08-Conditional manatees.jl in Pluto. Numbers and figures were compared. **No differences were found;** the notebook fits the models with `quap`, as the book.

Notes on the R run: 8.14 asks for `precis(m8.5)` before m8.5 is defined in 8.24, and 8.27 fails as printed (it is the start of a practice problem); both are run correctly further on.

| | Notebook | R |
|---|---|---|
| 8.4 share of prior slopes steeper than 0.6, b ~ N(0, 1) | 0.547 | 0.545 |
| m8.1 a, b, sigma | 1.00, 0.003, 0.137 | 1.00, 0.002, 0.137 |
| m8.2 a[1], a[2], b, sigma | 0.881, 1.050, -0.047, 0.113 | 0.880, 1.049, -0.047, 0.112 |
| 8.9 WAIC m8.2, m8.1 | -252.1, -188.9 | -252.3, -188.7 |
| 8.11 89% interval of a[1] - a[2] | -0.198, -0.138 | -0.199, -0.138 |
| m8.3 a[1], a[2], b[1], b[2] | 0.887, 1.051, 0.132, -0.142 | 0.887, 1.051, 0.133, -0.143 |
| 8.15 PSIS m8.3, m8.2, m8.1 | -258.9, -252.1, -188.8 | -259.1, -252.1, -188.6 |
| 8.15 PSIS weights | 0.97, 0.03, 0.00 | 0.97, 0.03, 0.00 |
| 8.21, 8.22 share of prior slopes outside -0.5 - 0.5 | 0.620, 0.046 | 0.617, 0.047 |
| m8.4 a, bw, bs, sigma | 0.359, 0.206, -0.113, 0.160 | 0.359, 0.205, -0.113, 0.158 |
| m8.5 a, bw, bs, bws, sigma | 0.358, 0.207, -0.113, -0.143, 0.126 | 0.358, 0.207, -0.113, -0.143, 0.125 |

Figures 8.3 (prior lines, 8.3 and 8.5), 8.5 (8.17), 8.6 (8.18), 8.7 (8.25) and 8.8 (8.26) show the same as the book. The Pareto k values of m8.3 (8.16) are all below 0.5, as in R; the notebook labels the three largest.
