# Chapter 6 checked against the book's R code

December 2026. Every R code box of chapter 6 was run with rethinking 2.42 (R 4.6, `set.seed(1)` before the first box, rethinking loaded first), and every notebook of chapter 6 in Pluto. Numbers and figures were compared. **The differences found are fixed;** see the Todo files of each notebook.

Boxes 6.18, 6.19 and 6.29 - 6.31 need the R package dagitty, which isn't installed. The notebooks' `adjustment_sets` and `implied_independencies` give the sets and independencies printed in the book.

The notebooks sample where the book uses `quap`, so sigma is somewhat larger in Julia (posterior mean against mode).

## 06.1 Multicollinearity

| | Notebook | R |
|---|---|---|
| m6.1 bl, br (legs) | 0.98, 0.97 (sd 2.0) | 0.21, 1.78 (sd 2.5) |
| m6.2 bl | 1.94 | 1.99 |
| m6.3 bF | 0.86 +- 0.09 | 0.86 +- 0.08 |
| m6.4 bL | -0.90 +- 0.08 | -0.90 +- 0.07 |
| m6.5 bF, bL | 0.25, -0.67 | 0.24, -0.68 |
| 6.12 stddev at r = 0.9 | 0.0025 | 0.0024 |

The leg data are simulated (`set.seed(909)` in R), so m6.1 and m6.2 differ; in both, bl and br are unidentified and their sum is about 2 (Figures 6.2). The milk models used the 17 rows with a neocortex value; they now use all 29, as the book. Figures 6.2 and 6.3 and the 6.12 curve match the book; 6.11 shows the standardized variables, R the raw ones.

## 06.2 Post-treatment bias

| | Notebook | R |
|---|---|---|
| m6.6 p | 1.43 | 1.43 |
| m6.7 a, bt, bf, sigma | 1.48, 0.00, -0.27, 1.44 | 1.48, 0.00, -0.27, 1.41 |
| m6.8 a, bt, sigma | 1.38, 0.08, 1.78 | 1.38, 0.08, 1.75 |

The plants were simulated with Julia's random numbers; the notebook now uses R's data (`set.seed(71)`), as 07.4 does.

## 06.3 Collider bias

| | Notebook | R |
|---|---|---|
| m6.9 a[1], a[2], bA | -0.22, 1.22, -0.70 | -0.24, 1.26, -0.75 |
| m6.10 bA | 0.00 | 0.00 |
| m6.11 b_PC, b_GC | 1.82, -0.79 | 1.79, -0.84 |
| m6.12 b_PC, b_GC, b_U | 1.06, -0.02, 2.0 | 1.01, -0.04, 2.00 |

Both data sets are simulated, so they differ a little. The grandparents simulation used N = 2000; it now uses the book's 200. Figures 6.4 and 6.5 show the same pattern as the book.

## 06.4 Confronting confounding

The adjustment sets match the book: `{A}` or `{C}` for X -> Y (6.29), and `{A, M}` or `{S}` for W -> D (6.30); the implied conditional independencies match 6.31. The models in this notebook aren't in the book; m6.13s had `b_CB * C` for `b_CB * B`, m6.16s wasn't identified (removed), and m6.17s and m6.18s had no priors.
