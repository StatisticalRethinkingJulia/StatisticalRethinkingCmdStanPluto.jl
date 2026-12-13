# Chapter 9 checked against the book's R code

December 2026. Every R code box of chapter 9 was run with rethinking 2.42 (R 4.6, cmdstanr, `set.seed(1)`, rethinking loaded first), and every notebook of chapter 9 in Pluto. Numbers and figures were compared. **The differences found are fixed;** see `Todo-09-Markov chain Monte Carlo.md`.

Notes on the R run:
- 9.8 - 9.10 are one function (`HMC2`) split over three boxes; 9.7 was run with rethinking's `HMC2`, which also returns `dH`.
- 9.29 - 9.30 need the legs data of 6.2; they were run after it.

| | Notebook | R |
|---|---|---|
| m8.3 (quap, 9.12) a[1], a[2], b[1], b[2], sigma | 0.887, 1.051, 0.132, -0.142, 0.110 | 0.887, 1.051, 0.132, -0.143, 0.109 |
| m9.1 (9.14 - 9.18) a[1], a[2], b[1], b[2], sigma | 0.887, 1.050, 0.132, -0.142, 0.110 | 0.89, 1.05, 0.13, -0.14, 0.11 |
| m9.2 (9.22 - 9.23) | wild chains, sigma in the hundreds | alpha sd 297, sigma 403 |
| m9.3 (9.24) alpha, sigma | 0.06, 1.57 | 0.11, 1.62 |
| m9.4 (9.26) | a1 and a2 wander over hundreds, a1 + a2 about 0 | a1 -350, a2 350, R-hat 2.06 |
| m9.5 (9.27) a1, a2 | about 0, sd about 6 | -0.14, 0.34, sd 6.7 |
| m5.8s, m5.8s2 (9.29 - 9.30) | bl, br unidentified; br > 0 in m5.8s2 | the same |

m9.3 and m9.4 used other priors than the book; they are fixed. The data of 9.25 and of the legs are simulated, so those estimates differ a little.

Figures 9.2 (King Markov), 9.3 (concentration of measure), 9.4 - 9.6 (HMC paths, 11 and 28 leapfrog steps), 9.9 (trace plots) and 9.10 (trank plots) show the same as the book. So does the pair plot of m9.1 (9.19): the support package's `pairplot` now draws it as rethinking's `pairs()`, with the densities on the diagonal, 200 draws above it and the correlations below it (a.1 and b.1: 0.19, as in R).
