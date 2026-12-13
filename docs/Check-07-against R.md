# Chapter 7 checked against the book's R code

December 2026. Every R code box of chapter 7 was run with rethinking 2.42 (R 4.6, `set.seed(1)`, rethinking loaded first), and every notebook of chapter 7 in Pluto. Numbers and figures were compared. **The differences found are fixed;** see the Todo files of 07.1 and 07.2.

Notes on the R run:
- 7.11 fails in R as printed (`i` isn't defined); it is the body of the loop in 7.13 - 7.14.
- 7.16 - 7.17 were run with `mcreplicate(1e3, ..., mc.cores = 8)` instead of 10,000 replicates.
- 7.25 - 7.31 need m6.6 - m6.8; they were run after boxes 6.13 - 6.17.

## 07.1 and 07.1b The problem with parameters

| | Notebook | R |
|---|---|---|
| m7.1 (quap, 07.1b) a, b, log_sigma | 0.53, 0.17, -1.71 | 0.53, 0.17, -1.71 |
| m7.2 (quap, 07.1b) a, b[1], b[2], log_sigma | 0.61, 0.20, -0.10, -1.75 | 0.61, 0.20, -0.10, -1.75 |
| m7.1 (sampled, 07.1) log_sigma | -1.40 (mean) | -1.71 (mode) |
| 7.5 - 7.6 R² of m7.1 | 0.49 | 0.48 |
| Figure 7.3 R² m7.1 - m7.6 | 0.49 0.54 0.68 0.81 0.99 1.0 | book: 0.51 0.54 0.69 0.82 0.99 1 |

Figure 7.3 sampled the models with an estimated sigma; it now uses `quap`, with sigma fixed at 0.001 for m7.6, as the book. R computes R² from `sim`, so it varies a little between runs.

## 07.2 Entropy and accuracy

| | Notebook | R |
|---|---|---|
| 7.12 entropy | 0.611 | 0.611 |
| 7.13 - 7.14 lppd m7.1 | 0.61 0.65 0.54 0.62 0.45 0.41 -0.81 | 0.61 0.65 0.55 0.62 0.46 0.43 -0.84 |
| 7.15 lppd m7.1 - m7.6 | 2.48 2.62 3.70 5.31 14.01 39.49 | 2.49 2.57 3.71 5.33 14.09 39.45 |
| 7.16, N = 20, k = 1 - 5, in sample | 56.3 55.2 51.9 51.6 51.3 | 56.0 54.3 51.7 51.3 51.3 |
| 7.16, N = 20, k = 1 - 5, out of sample | 57.4 59.3 56.3 57.7 58.6 | 57.5 58.1 56.5 57.8 58.5 |

7.16 - 7.18 didn't simulate R's `sim_train_test` (estimated sigma, k counting slopes, other priors, 50 sampled simulations); they now do, with `quap` and 1,000 simulations. Figure 7.6 matches the book.

## 07.4 Predictive accuracy and model comparison

| | Notebook | R |
|---|---|---|
| cars model a, b, sigma | -17.5, 3.93, 13.4 | -17.4, 3.92, 13.4 |
| 7.23 WAIC cars | 422.6 | 423.3 |
| 7.24 WAIC standard error | 17.4 | 17.8 |
| 7.25 WAIC m6.7 | 361.6 | 361.5 |
| 7.26 WAIC m6.7, m6.8, m6.6 | 361.6, 402.8, 406.0 | 361.9, 402.8, 405.9 |
| 7.27 dSE m6.7 - m6.8 | 10.36 | 10.36 |
| 7.28 99% interval of the difference | 14.3, 68.1 | 12.96, 67.04 |
| 7.30 dSE m6.6 - m6.8 | 4.90 | 4.85 |
| 7.33 PSIS m5.1, m5.3, m5.2 | 126.7, 129.2, 139.8 | 127.6, 130.8, 141.2 |
| 7.35 m5.3t bA | -0.70 | -0.70 |

The book's 7.28 uses the rounded difference 40.0; the notebook uses its own difference, 41.2. The divorce models are sampled, not fitted with `quap`, so PSIS and the Pareto k values differ a little: Idaho's k is 0.58 in the notebook and 1.37 in R (Figure 7.10). Figures 7.8 and 7.10 show the same as the book.
