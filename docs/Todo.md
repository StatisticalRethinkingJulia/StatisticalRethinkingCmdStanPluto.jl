# Todo: deviations from the book and open issues

The SR2 notebooks were checked chapter by chapter against the R code of *Statistical Rethinking* (2nd edition) in December 2026. Every code box of `book_code_boxes.txt` was run in R 4.6 with rethinking 2.42 and cmdstanr, one box at a time in one session per chapter, with `set.seed(1)` at the start. Every notebook was run in Pluto. Numbers and figures were compared. This file lists what was found and fixed (`[x]`), and the places where a notebook still differs from the book or needs another look (`[ ]`). R values are in the tables, or in brackets.

Most remaining differences come from three sources:

* **Sampling instead of `quap()`.** Many notebooks sample with Stan where the book uses `quap()`. Coefficients agree within a fraction of their sd. `sigma` comes out a little larger in Julia: its posterior is skewed to the right, and the mean lies above the mode.
* **Simulated data.** Julia's random numbers are not R's. Where the book seeds a simulation (`set.seed`), most notebooks now use R's data, copied in as numbers, with the Julia simulation kept as a comment. Unseeded simulations differ from the book's; only the conclusions carry over.
* **R packages not installed.** dagitty, gtools and ellipse were not installed, so the R side of 5.7 - 5.9, 5.44, 6.18 - 6.19, 6.29 - 6.31, 12.32 - 12.33, 14.9, 14.15, 14.17, 14.29 and 14.34 was not run. 14.47 - 14.53 need ape and were run later, in a separate session (see chapter 14).

The book's Stan code (11.56, 11.59, rethinking's `Boxes_model` in 16.7) uses the old array syntax (`int y[N];`), which CmdStan 2.33 and later reject; it was run in R as `array[N] int y;`.

## Open issues

- [x] StatisticalRethinkingCmdStanPlutoSupport 0.1.0 is registered (JuliaRegistries/General#180021, merged 14 December 2026). #180011, the earlier request from the old repository location, is closed.
- [x] StatisticalRethinkingCmdStanPlutoSupport 0.2.1 is registered (JuliaRegistries/General#180493, merged 14 December 2026, after `[merge approved]` for the skip from 0.1.0), with release notes for the breaking changes to `simulate()`. TagBot tagged v0.2.1.

## Chapter 2: Small Worlds and Large Worlds

| | Notebook | R |
|---|---|---|
| 2.1 ways | 0, 0.15, 0.40, 0.45, 0 | the same |
| 2.2 `dbinom(6, 9, 0.5)` | 0.1641 | 0.1641 |
| 2.6 globe.qa mode, sd | 0.667, 0.150 | 0.667, 0.157 |

- [ ] The sd of `quap()` differs: R's 0.157 is the exact `sqrt(p (1 - p) / n)`; CmdStan's Laplace approximation is computed on the logit scale and transformed back. So in Figure 2.8 (2.7) the quadratic approximation for W = 6, L = 3 lies closer to the exact posterior than in the book.
- [x] 2.4 - 2.5: the posterior was scaled as a density under the label "posterior probability". It is now normalized to sum to 1, as in the book (maximum 0.14 for 20 points), and the 2.5 panels name their priors.

Figures 2.3, 2.5, 2.7 and 2.9 look like R's.

## Chapter 3: Sampling the Imaginary

| | Notebook | R |
|---|---|---|
| 3.1 | 0.0868 | 0.0868 |
| 3.6 - 3.8 | 0.1719, 0.1747, 0.6052 | 0.1719, 0.1723, 0.6044 |
| 3.9 - 3.10 | 0.760; 0.448, 0.812 | 0.760; 0.450, 0.810 |
| 3.12 PI, 3.13 HPDI (50%) | 0.708, 0.931; 0.842, 1.0 | 0.711, 0.930; 0.844, 1.0 |
| 3.14 MAP | 1.0 | 1.0 |
| 3.16 mean, median | 0.801, 0.842 | 0.802, 0.844 |
| 3.17, 3.19 loss | 0.3129, 0.841 | 0.3129, 0.841 |
| 3.20, 3.23 | 0.09, 0.42, 0.49; 0.090, 0.419, 0.491 | 0.09, 0.42, 0.49; 0.088, 0.422, 0.490 |
| 3.30 | 111 | 111 |

- [x] 3.11: 10,000 samples, as in the book (was 1,000,000).
- [x] 3.15: the bandwidth is now 0.01 times the default, on 512 points, as R's `chainmode(samples, adj = 0.01)`; it was an absolute 0.01 (mode 0.978 [0.995]). With so small a bandwidth the mode is noisy in R too: 0.97 - 0.997 over 200 seeds.
- [x] 3.13 (Figure 3.3) and 3.19 (Figure 3.4) draw the posterior itself instead of a kernel density of the samples, which drooped at p = 1.
- [x] 3.19: the title was "50% percentile interval"; the plot now shows the posterior with its mean, median and mode, and the minimum of the loss function.
- [x] 3.27 - 3.30 (the data for the practice problems) are added; `sum(birth1) + sum(birth2)` = 111, as in the book.

Figures 3.4, 3.7 (Figure 3.2) and 3.24 look like R's.

## Chapter 4: Geocentric Models (notebooks 04.1 - 04.5)

Not usable in R: 4.3 calls `dens` before 4.7 loads rethinking; 4.61 uses `mu.HPDI`, which the book never defines; 4.71 adds to the plot of 4.70.

| | Notebook | R |
|---|---|---|
| 4.2 | 1.736 | 1.737 |
| m4.1 mu, sigma (mean, sd) | 154.61, 0.41; 7.74, 0.29 | 154.61, 0.41; 7.73, 0.29 |
| m4.2 mu, sigma | 177.86, 24.5 | 177.86, 24.52 |
| m4.3 a, b, sigma (mean, sd) | 154.61, 0.27; 0.905, 0.041; 5.08, 0.19 | 154.60, 0.27; 0.903, 0.042; 5.07, 0.19 |
| m4.3b log_b | -0.099, 0.045 | -0.100, 0.046 |
| m4.5 a, b1, b2 | 146.07, 21.73, -7.81 | 146.06, 21.73, -7.80 |
| m4.6 a, b1 | 146.74, 15.00 | 146.74, 15.00 |
| m4.7 a, w[1] | 103.26, -2.99 | 103.40, -3.09 |

04.1:

- [x] Figure 4.2: 100 random walks of 16 steps, as in the book (was 15 of 20), drawn from step 0, so the lines at 4, 8 and 16 mark 4, 8 and 16 steps (they marked 3, 7 and 15).

04.2:

- [x] **Bug fixed:** the 4.6 plot drew `density!(posterior)`, the density of the posterior values; it now draws the posterior over `p_grid`.

04.3:

- [x] **Bug fixed:** m4.2 (4.31) used `mu ~ normal(178, 1.0)`; it now uses the book's `normal(178, 0.1)`, which keeps mu at 178 and pushes sigma up (was 158.83, 8.83).
- [x] **Bug fixed:** 4.13 drew the uniform density against the index 1 - 501; it now draws it over -10 - 60, as R.
- [x] **Bug fixed:** 4.24 reused the full-data grid (sigma 7 - 9), so the samples piled up at sigma = 9; it now uses the book's grid, mu 150 - 170 and sigma 4 - 20.
- [x] **Bug fixed:** 4.25 drew the normal against the index; it now overlays it on the sigma density, as `dens(sample2.sigma, norm.comp = TRUE)`.
- [x] **Bug fixed:** 4.32 - 4.36 used the samples of m4.2, and `cov(hcat(chns[:mu], chns[:sigma]))` gave an 8 x 8 matrix (two parameters times four chains); `cov2cor` was given variances instead of standard deviations. As in the book they now use m4.1's quadratic approximation: `vcov`, its correlation, 10,000 draws, and `MvNormal(mode, vcov)`. vcov diagonal 0.171, 0.083 [0.170, 0.085].

04.4:

- [x] `stan4_3a` and `stan4_3b` have no data block, so their fits are draws from the priors, but the headings called them "MAP estimate" and "Stan estimate". The headings now describe them as prior simulations (4.38 - 4.41), and the plots of the prior lines use the Stan prior draws.
- [x] `m4_3as` was created as `StanModel("m4.4as", ...)`; it is now `m4.3as`. The heading "Stan estimate for model stan4_34" now refers to `stan4_3b`.
- [x] `stan4_3c` used `alpha ~ normal(178, 40)`; it is now `normal(178, 20)`, as elsewhere and in the book. Its plot used `log_beta` as the slope; it now uses `exp(log_beta)`, and the title gives the actual prior, `log_beta ~ Normal(0, 1)`.
- [x] `quap()` from a random start could end on the `sigma = 50` boundary of `uniform(0, 50)`, after which the Laplace step failed. Every `quap()` call in the notebook now passes `init`.
- [x] The 4.43 cell defined a local `stan4_3b` that hid the global model of the same name; it is now `stan4_3log_b`.
- [x] The first 4.39 plot had a y-axis from -500 to 500; it now uses -100 - 400, as the book, with the lines drawn between the extreme weights. The 4.40 density used 4,000 draws and ran to 40; it now uses 10,000 draws, `xlim` 0 - 5 and 0.1 times the default bandwidth, as `dens(b, xlim = c(0, 5), adj = 0.1)`. (With that bandwidth R's density peaks at 1.6, from the very narrow kernel on R's 512-point grid; the lognormal(0, 1) density itself peaks at 0.66, which the notebook shows.)
- [x] StatisticalRethinkingCmdStanPlutoSupport: `link()` returned one vector per x value, `simulate()` one vector per draw. `simulate()` now also returns one vector per x value, and the 4.59 - 4.62 cells use that.

04.5:

- [x] m4.5 (4.65) used `beta2 ~ normal(0, 10)`; the prior sd of beta2 is now data, 1 for m4.5 and 10 for m4.6, as in the book.
- [x] Figure 4.11 (4.67 - 4.68) shows, as in the book, the mean of mu, the 89% interval of mu and the 89% interval of simulated heights; the panels are titled linear, quadratic and cubic (they were "....").
- [x] 4.70 - 4.71: the plot of the data with the weights labelled on the natural scale, as in the book.
- [x] The snippet labels were shifted: the quadratic fit is 4.65 - 4.66 (was "4.66"), the cubic fit 4.69 (was "4.67"), Figure 4.11 4.67 - 4.68 (was "4.69").
- [x] 4.79 (m4.7alt) is added, with the linear model written as a loop and `a ~ normal(100, 1)`. The headings of 4.76 - 4.78 are now in the same style as the rest.

The figures of 4.1 - 4.5 (Figures 4.2 - 4.4), 4.12, 4.14, 4.15, 4.17 - 4.19, 4.21, 4.37, 4.39 (Figure 4.5), 4.46, 4.48 - 4.49, 4.51, 4.55, 4.57, 4.61 and 4.72 - 4.78 (the cherry blossom splines) look like R's.

## Chapter 5: The Many Variables & The Spurious Waffles (notebooks 05.1 - 05.3)

Not run in R: 5.7 - 5.9 and 5.44 need dagitty. 5.30 fails in R on purpose (the missing values that 5.31 - 5.32 then remove).

| | Notebook (mean, sd) | R (quap) |
|---|---|---|
| m5.1 bA | -0.565, 0.111 | -0.568, 0.110 |
| m5.1 sigma | 0.820, 0.084 | 0.788, 0.078 |
| m5.2 bM | 0.348, 0.133 | 0.350, 0.126 |
| m5.3 bA, bM, sigma | -0.613, -0.065, 0.825 | -0.614, -0.066, 0.785 |
| m5.4 bAM | -0.689, 0.099 | -0.695, 0.096 |
| m5.3_A bAM, sigma_M | -0.690, 0.712 | -0.695, 0.682 |
| 5.23: effect on D of A from 20 to 30 | -4.55 | -4.58 (book: -4.5) |
| 5.8 - 5.9: implied conditional independencies | `D _||_ M \| A` | (book: the same) |
| m5.5_draft a, bN | 0.092, 0.148 | 0.093, 0.157 |
| m5.5 a, bN | 0.039, 0.131 | 0.040, 0.133 |
| m5.6 a, bM | 0.045, -0.267 | 0.047, -0.283 |
| m5.7 a, bN, bM, sigma | 0.054, 0.600, -0.638, 0.868 | 0.068, 0.675, -0.703, 0.738 |
| 5.46 mu_female, mu_male (prior) | 178.2, 20.2; 178.0, 22.2 | 178.1, 20.1; 178.2, 22.4 |
| m5.8 a[1], a[2], sigma | 134.93, 142.61, 27.44 | 134.91, 142.58, 27.31 |
| 5.49 diff_fm | -7.67, 2.33 | -7.66, 2.35 |
| m5.9 a[1] - a[4], sigma | -0.46, 0.35, 0.64, -0.56, 0.80 | -0.48, 0.37, 0.68, -0.59, 0.72 |
| m5.10 a[1] - a[4] | -0.39, 0.36, 0.53, -0.46 | -0.42, 0.38, 0.57, -0.51 |
| m5.10 h[1] - h[4], sigma | -0.10, -0.20, -0.16, 0.46, 0.78 | -0.10, -0.20, -0.16, 0.49, 0.66 |

- [ ] 05.2, m5.7: sampling against `quap()`. With 17 rows the posterior is not Gaussian, and the means of the correlated bN and bM are pulled toward 0 compared with the mode. With the same data CmdStan's `quap()` gives a = 0.070, bN = 0.674, bM = -0.696, sigma = 0.751, as R.
- [ ] 05.1, 5.15: the prediction intervals of `D_sim` come from the MCMC draws of m5.3, so they are about 0.1 wider than R's `sim()` of the `quap()` fit (Alabama: -1.00 - 1.73 [-0.92 - 1.63]).

05.1:

- [x] 5.16 - 5.17 were there without a label; 5.18 (the simulated spurious association) is added.
- [x] The counterfactual cells were labelled 5.22 - 5.24 but held 5.20 - 5.22; they are relabelled, and 5.23 (the effect of A from 20 to 30, -4.5) is added.
- [x] **Bug fixed:** the counterfactual D was simulated with `simulate(post5_3_As_df, [:aM, :bAM, :sigma_M], a_seq, [:bM, :sigma])`, which uses the intercept and slope of the A -> M model (`aM`, `bAM`) for D instead of `a` and `bA`. The cell now simulates M and D by hand, as 5.25 - 5.27 do. The "Overthinking" cell that split up the wrong simulation is removed.
- [x] 05.1 defined `simulate2()` (a copy of that support function) without using it, and used an `html"<style>…"` cell instead of `notebook_layout()`. Both are fixed.
- [x] 5.15: the `sim()` part is added: `D_sim` and its 89% prediction intervals.

05.2:

- [x] The milk data were standardized after keeping the 17 complete cases; the book standardizes over all 29 rows first (5.29, then 5.32). With the notebook's order the intercepts were 0 and m5.7 gave bN = 0.57. Fixed; the table above is after the fix.
- [x] 5.29 - 5.34 are labelled; 5.31 (the raw `neocortex_perc` column) is added.
- [x] **Bug fixed:** the 5.34 plot, titled with the priors, drew its lines from the posterior; it now draws them from the priors.
- [x] StatisticalRethinkingCmdStanPlutoSupport: `simulate(df, coefs, var_seq, coefs_ext)` used `coefs[1]` and `coefs[2]` for both the mediator and the outcome. `coefs_ext` now holds the outcome's own coefficients, `[intercept, slope of X, slope of M, sigma]`. **Bug fixed** in 05.2 (the m5.7_A counterfactual), which used it the old way: its counterfactual K used the coefficients of the M -> N model. Its plots also labelled the M -> N panel "effect of N on M".

05.3:

- [x] m5.8 was fitted to no data: the cell kept only `sex == 2`, then only `sex == 1`. It now uses every row of Howell1 with heights in cm (not standardized) and `sigma ~ uniform(0, 50)`, as in the book.
- [x] 5.46 (prior simulation of `mu_female`/`mu_male`) and 5.49 (`diff_fm` = -7.7) are added. The headings say 5.45 and 5.47 - 5.48.
- [x] `clade_id` numbered the clades in order of appearance. It now numbers them alphabetically, as R's factor levels (1 = Ape, 2 = New World Monkey, 3 = Old World Monkey, 4 = Strepsirrhine), so `a[1]` - `a[4]` match the book.
- [x] 5.53: R's `set.seed(63)` can't be reproduced in Julia, so the houses are copied from R 4.6. m5.10 agrees with R's `quap()`: Slytherin (h[4]) about 0.5, the other houses slightly negative.
- [x] The coefficient plots of m5.9 and m5.10 show the clade and house names, without `sigma`: StatisticalRethinkingCmdStanPlutoSupport's `plot_model_coef()` now takes `labels`, one per parameter, and the notebook's own `coef_plot()` is removed.

## Chapter 6: The Haunted DAG & The Causal Terror (notebooks 06.1 - 06.4)

| | Notebook | R |
|---|---|---|
| 6.1 correlation of the selected proposals | -0.77 | -0.77 |
| m6.1 bl, br (legs) | 0.25, 1.74 (sd 2.5) | 0.21, 1.78 (sd 2.5) |
| m6.2 bl | 1.99 | 1.99 |
| m6.3 bF | 0.86 +- 0.09 | 0.86 +- 0.08 |
| m6.4 bL | -0.90 +- 0.08 | -0.90 +- 0.07 |
| m6.5 bF, bL | 0.25, -0.67 | 0.24, -0.68 |
| 6.12 stddev at r = 0.9 | 0.0025 | 0.0024 |
| m6.6 p | 1.43 | 1.43 |
| m6.7 a, bt, bf, sigma | 1.48, 0.00, -0.27, 1.44 | 1.48, 0.00, -0.27, 1.41 |
| m6.8 a, bt, sigma | 1.38, 0.08, 1.78 | 1.38, 0.08, 1.75 |
| m6.9 a[1], a[2], bA | -0.23, 1.26, -0.75 | -0.24, 1.26, -0.75 |
| m6.10 bA | 0.00 | 0.00 |
| m6.11 b_PC, b_GC | 1.78, -0.84 | 1.79, -0.84 |
| m6.12 b_PC, b_GC | 1.01, -0.04 | 1.01, -0.04 |

The adjustment sets match the book: `{A}` or `{C}` for X -> Y (6.29), and `{A, M}` or `{S}` for W -> D (6.30); the implied conditional independencies match 6.31. In both m6.1 and m6.2, bl and br are unidentified and their sum is about 2 (Figure 6.2).

- [x] 06.1, 6.8: the milk data were reduced to the 17 rows with a neocortex value (as 5.29 does), but chapter 6 uses all 29 rows. m6.3 - m6.5 now match the book (before: bF 0.83 and 0.21, with wider intervals).
- [x] 06.1, 6.12: drawn as a line with axis labels, as in the book. It was labelled "6.13".
- [x] 06.1, 6.11: StatisticalRethinkingCmdStanPlutoSupport's `pairplot` is called as base R's `pairs()`, with the names on the diagonal and scatter plots on both sides (`diag = :name, lower = :scatter`), of the raw variables as in R (they were the standardized ones).
- [x] 06.1, 6.1 and 6.2: the grant proposals (`set.seed(1914)`) and the legs (`set.seed(909)`) were simulated with Julia's random numbers; the notebook now uses R's data. Before: m6.1 bl, br = 0.98, 0.97.
- [x] 06.3, 6.21 and 6.26: the same for the married column of the happiness data (`sim_happiness(seed = 1977)`; age and happiness aren't random) and the grandparents (`set.seed(1)`). Before: m6.9 bA = -0.70, m6.11 b_GC = -0.79.
- [x] 06.2, 6.13: the plants were simulated with Julia's random numbers. The notebook now uses R's data (`set.seed(71)`), as 07.4 does.
- [x] 06.3, 6.25: the grandparents simulation used N = 2000; the book uses 200.
- [x] 06.4: **Bug fixed:** m6.13s (not a book model) used `b_CB * C + b_CY * C`, so `b_CB` and `b_CY` weren't identified; it now uses `b_CB * B`.
- [x] 06.4: m6.16s regressed D on S twice and on A twice without priors; it didn't converge (R-hat 1.32, b_SW -170 +- 460). It isn't a book model and is removed, with its plot.
- [x] 06.4: m6.17s and m6.18s (not book models: the effect of W on D with each adjustment set of 6.30) had no priors on `a` and the slopes; they now use the priors of chapter 5, normal(0, 0.2) and normal(0, 0.5). A note explains what they show.

Figures 6.2, 6.3, 6.4, 6.5 and the 6.12 curve match the book.

## Chapter 7: Ulysses' Compass (notebooks 07.1, 07.1b, 07.2, 07.4)

Notes on the R run: 7.11 fails in R as printed (`i` isn't defined; it is the body of the loop in 7.13 - 7.14). 7.16 - 7.17 were run with `mcreplicate(1e3, ..., mc.cores = 8)` instead of 10,000 replicates. 7.25 - 7.31 need m6.6 - m6.8; they were run after boxes 6.13 - 6.17.

| | Notebook | R |
|---|---|---|
| m7.1 (quap, 07.1b) a, b, log_sigma | 0.53, 0.17, -1.71 | 0.53, 0.17, -1.71 |
| m7.2 (quap, 07.1b) a, b[1], b[2], log_sigma | 0.61, 0.20, -0.10, -1.75 | 0.61, 0.20, -0.10, -1.75 |
| m7.1 (sampled, 07.1) log_sigma | -1.40 (mean) | -1.71 (mode) |
| 7.5 - 7.6 R² of m7.1 | 0.49 | 0.48 |
| Figure 7.3 R² m7.1 - m7.6 | 0.49 0.54 0.68 0.81 0.99 1.0 | book: 0.51 0.54 0.69 0.82 0.99 1 |
| 7.12 entropy | 0.611 | 0.611 |
| 7.13 - 7.14 lppd m7.1 | 0.61 0.65 0.54 0.62 0.45 0.41 -0.81 | 0.61 0.65 0.55 0.62 0.46 0.43 -0.84 |
| 7.15 lppd m7.1 - m7.6 | 2.48 2.62 3.70 5.31 14.01 39.49 | 2.49 2.57 3.71 5.33 14.09 39.45 |
| 7.16, N = 20, k = 1 - 5, in sample | 56.3 55.2 51.9 51.6 51.3 | 56.0 54.3 51.7 51.3 51.3 |
| 7.16, N = 20, k = 1 - 5, out of sample | 57.4 59.3 56.3 57.7 58.6 | 57.5 58.1 56.5 57.8 58.5 |
| cars model a, b, sigma | -17.5, 3.93, 13.4 | -17.4, 3.92, 13.4 |
| 7.23 WAIC cars | 422.6 | 423.3 |
| 7.24 WAIC standard error | 17.4 | 17.8 |
| 7.26 WAIC m6.7, m6.8, m6.6 | 361.6, 402.8, 406.0 | 361.9, 402.8, 405.9 |
| 7.27 dSE m6.7 - m6.8 | 10.36 | 10.36 |
| 7.28 99% interval of the difference | 14.3, 68.1 | 12.96, 67.04 |
| 7.30 dSE m6.6 - m6.8 | 4.90 | 4.85 |
| 7.33 PSIS m5.1, m5.3, m5.2 | 128.3, 131.2, 140.5 | 127.8 - 128.2, 130.1 - 130.5, 140.5 (five seeds) |
| 7.35 m5.3t bA | -0.70 | -0.70 |

R computes R² from `sim`, so it varies a little between runs. The book's 7.28 uses the rounded difference 40.0; the notebook uses its own difference, 41.2.

07.1 and 07.1b:

- [x] `stan7_1` declared `real<lower = 0> log_sigma` and used it as the standard deviation. It now uses an unconstrained `log_sigma ~ normal(0, 1)` and `exp(log_sigma)`, as the book's m7.1 does, and the summary cell shows `exp(mean(log_sigma))` instead of `log(mean(log_sigma))`. The sampled log_sigma = -1.42 is the posterior mean; the book's -1.71 is the `quap()` mode.
- [x] After that fix `stan7_1` and `stan7_1a` were the same model, and `stan7_1b` was that model written with a loop. Both are removed; the regression line and the R² cells use m7.1 (`ms7_1s`).
- [x] Figure 7.3 sampled m7.1 - m7.6 with an estimated sigma, so m7.5 and m7.6 didn't reach R² = 1 and their bands didn't shrink. As in the book, the models are now fitted with `quap`, m7.6 has sigma fixed at 0.001, and the band is the 89% interval of mu.
- [x] `sppnames` spelled `:hapilis`; it is now `:habilis` (also in 07.2).

07.2:

- [x] 7.13 - 7.18 were there without labels; they are labelled. 7.19 - 7.35 are in the new notebook 07.4.
- [x] `stan7_2` declared a `log_sigma` parameter it didn't use and fixed `sigma` at 0.1. It now estimates `log_sigma ~ normal(0, 1)` with `sigma = exp(log_sigma)`, as the book's m7.1 - m7.5 do. `stan7_6` (m7.6) keeps `sigma = 0.001`, as in the book, without the unused parameter.
- [x] The lppd of m7.1 - m7.5 was lower than the book's and did not grow with the number of parameters, because the models were sampled. They are now fitted with `quap()`, as in the book.
- [x] 7.16 - 7.18 (Figure 7.6) didn't simulate R's `sim_train_test`: the models estimated sigma (R fixes it at 1), k counted slopes, not parameters (R's k = 1 is the intercept-only model), the priors were normal(0, 10) for b and normal(0, 100) for a (R: normal(0, 100) and flat), and there were 50 simulations, sampled with Stan. The notebook now uses R's model, fitted with `quap`, and 1,000 simulations (the book uses 10,000). The plot follows R's: number of parameters against deviance, with +- 1 sd.
- [x] The last cell repeated the PSIS diagnostic plot of the brain volume models; it is removed.
- [x] The note "Reverse arguments?" is replaced by an explanation: `D(mars, earth)` = 1.14 is the divergence when Earth is used to predict Mars, as in the book.
- [x] GLM, GraphViz and SplitApplyCombine are no longer loaded, and the `html"<style>…"` cell is replaced by `notebook_layout()`.

07.4 (new notebook, 7.19 - 7.35):

- [x] The fungus data are copied from R (`set.seed(71)`, 6.13), and the models are fitted with `quap()`, as in the book.
- [x] The PSIS values of m5.1 - m5.3 were about 1 - 1.5 lower than R's, and Idaho's Pareto k was 0.58 [1.37]: CmdStan's Laplace draws are normal on the unconstrained scale (`log(sigma)`), R's `quap()` draws are normal on the constrained scale, and PSIS is sensitive to the tails. The notebook's `quap_loglik()` now draws as R does, from the mode and covariance of the `quap()` fit; one Pareto k is now above 1 (Idaho), as in R. m5.3t uses it too.
- [x] `compare()` was defined in this notebook, and 08, 11 and 13 each defined a `compare_models()`. StatisticalRethinkingCmdStanPlutoSupport now has `compare_models()` and `loglik()`, and the four notebooks use those.

Figures 7.3, 7.6, 7.8 and 7.10 show the same as the book.

## Chapter 8: Conditional Manatees

Nothing to fix; the notebook fits the models with `quap`, as the book. 8.14 asks for `precis(m8.5)` before m8.5 is defined in 8.24, and 8.27 fails as printed (it is the start of a practice problem); both are run correctly further on.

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

Figures 8.3 (8.3 and 8.5), 8.5 (8.17), 8.6 (8.18), 8.7 (8.25) and 8.8 (8.26) show the same as the book. The Pareto k values of m8.3 (8.16) are all below 0.5, as in R; the notebook labels the three largest.

## Chapter 9: Markov Chain Monte Carlo (notebooks 09.1 - 09.5)

Notes on the R run: 9.8 - 9.10 are one function (`HMC2`) split over three boxes; 9.7 was run with rethinking's `HMC2`, which also returns `dH`. 9.29 - 9.30 need the legs data of 6.2; they were run after it.

| | Notebook | R |
|---|---|---|
| m8.3 (quap, 9.12) a[1], a[2], b[1], b[2], sigma | 0.887, 1.051, 0.132, -0.142, 0.110 | 0.887, 1.051, 0.132, -0.143, 0.109 |
| m9.1 (9.14 - 9.18) a[1], a[2], b[1], b[2], sigma | 0.887, 1.050, 0.132, -0.142, 0.110 | 0.89, 1.05, 0.13, -0.14, 0.11 |
| m9.2 (9.22 - 9.23) | wild chains, sigma in the hundreds | alpha sd 297, sigma 403 |
| m9.3 (9.24, y = -1, 1) alpha, sigma | 0.00, 1.61 | 0.11, 1.62 |
| m9.4 (9.26) | a1 and a2 wander over hundreds, a1 + a2 about 0 | a1 -350, a2 350, R-hat 2.06 |
| m9.5 (9.27) a1, a2 | about 0, sd about 6 | -0.14, 0.34, sd 6.7 |
| m5.8s, m5.8s2 (9.29 - 9.30) | bl, br unidentified; br > 0 in m5.8s2 | the same |

- [x] The chapter 9 notebooks had no snippet labels. They now label 9.1 - 9.11, 9.13 - 9.16, 9.18 and 9.20 - 9.27.
- [x] 09.4 fitted the rugged model as `m8_3s` under the heading "Code 8.14". It is now m9.1 (`stan9_1`, `m9_1s`, `fit9_1s`, `post9_1s_df`).
- [x] Added to 09.4: 9.12 (m8.3 with `quap()`), 9.17 (the settings and run time of each chain, read from CmdStan's output files, in place of R's `show()`) and 9.19 (`pairplot` of m9.1).
- [x] Added to 09.5: 9.28 (the Cauchy example, one chain, with a trace plot) and 9.29 - 9.30 (m5.8s and m5.8s2, the leg-length model with `br` constrained to be positive, with density plots of `bl` and `br`).
- [x] 09.1 - 09.5 used an `html"<style>…"` cell instead of `notebook_layout()`; all five now use `notebook_layout()`, with the same margins.
- [x] 09.5: the legs (9.29 - 9.30, from 6.2) and the data of m9.4 (9.25, `set.seed(41)`) were simulated with Julia's random numbers; the notebook now uses R's.
- [x] 09.5: m9.3 (9.24) used `alpha ~ normal(0, 1)` and m9.4 (9.26) `alpha ~ normal(0, 100)`; they now use the book's `normal(1, 10)` and `normal(0, 1000)`.
- [x] 9.19: StatisticalRethinkingCmdStanPlutoSupport's `pairplot` drew scatter plots on the diagonal. It now draws the plot as rethinking's `pairs()`: densities on the diagonal, 200 draws above it and the correlations below it (a.1 and b.1: 0.19, as in R).

Figures 9.2 (King Markov), 9.3 (concentration of measure), 9.4 - 9.6 (HMC paths, 11 and 28 leapfrog steps), 9.9 (trace plots), 9.10 (trank plots) and the pair plot of m9.1 (9.19) show the same as the book.

## Chapter 10: Big Entropy and the Generalized Linear Model

Nothing to fix.

| | Notebook | R |
|---|---|---|
| 10.3 entropy of the pebble distributions A - E | 0.000 0.639 0.950 1.471 1.609 | the same |
| 10.4 ways A - E | 1 90 1260 37800 113400 | the same |
| 10.5 expected values of the four candidates | 1 1 1 1 | the same |
| 10.6 entropies of the candidates | 1.386 1.330 1.330 1.213 | the same |
| 10.7 binomial with expected value 1.4 | 0.09 0.21 0.21 0.49 | the same |
| 10.8 its entropy | 1.2217 | 1.2217 |
| 10.12 largest simulated entropy | 1.2217 | 1.2217 |
| 10.13 its distribution | 0.090 0.210 0.211 0.490 | 0.090 0.211 0.210 0.490 |

Figures 10.1 (pebbles and log ways per pebble), 10.2 (generalized normal distributions and their entropy), 10.3 (the 10.10 density of the simulated entropies, with the distributions A - D), 10.7 (logit link) and 10.8 (log link) show the same as the book.

## Chapter 11: God Spiked the Integers

11.22 compares a model fitted by cmdstanr directly with m11.4; rethinking's `compare` can't do that with cmdstanr.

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

- [ ] The data of 11.35, of the monasteries (11.50 - 11.54) and of the family incomes (11.59) are simulated in the book without a seed, so m11.12 and m11.14 differ: lambda_old, lambda_new = 1.22, 0.58 [1.53, 0.49] (both simulated with 1.5 and 0.5).
- [x] 11.55: the careers were simulated with Julia's random numbers; the notebook now uses R's 500 careers (`set.seed(34302)`). Before: a[1] = -2.47, a[2] = -1.89.

Figures 11.2 and 11.3 (11.5 - 11.8), 11.4 and 11.5 (11.12 - 11.17), 11.6 (11.31), 11.7 (11.33), 11.8 (11.38 - 11.44), 11.9 and 11.10 (11.47 - 11.49) show the same as the book.

## Chapter 12: Monsters and Mixtures

12.28 adds to a plot started in 12.27.

| | Notebook | R |
|---|---|---|
| m12.1 a[1], a[2], phi, theta, da | -0.43, -0.33, 1.01, 3.01, -0.11 | -0.45, -0.31, 1.01, 3.01, -0.14 |
| m12.2 a[1], a[2], b[1], b[2] | 0.92, 0.99, 0.24, 0.27 | 0.90, 1.07, 0.25, 0.26 |
| m12.3 ap, al | -1.27, 0.01 | -1.28, 0.01 |
| 12.10 probability of drinking, rate of work | 0.226, 1.019 | 0.224, 1.015 |
| 12.15 log cumulative odds | -1.92 -1.27 -0.72 0.25 0.89 1.77 | the same |
| m12.4 cutpoints | -1.92 -1.27 -0.72 0.25 0.89 1.77 | the same |
| 12.19 cumulative probabilities | 0.128 0.220 0.328 0.562 0.709 0.854 | the same |
| 12.20 - 12.23 probabilities and mean response | 0.13 0.09 0.11 0.23 0.15 0.15 0.15, 4.20; 0.08 0.06 0.08 0.21 0.16 0.18 0.22, 4.73 | the same |
| m12.5 bIC, bIA, bC, bI, bA | -1.23, -0.44, -0.34, -0.29, -0.47 | the same |
| m12.6 bE, bC, bI, bA | -0.31, -0.96, -0.72, -0.70 | the same |
| m12.7 bE | -0.10 | -0.10 |

- [x] 12.7: the drinking monks were simulated with Julia's random numbers; the notebook now uses R's 365 days (`set.seed(365)`). Before: ap = -0.93, al = 0.12.

Figures 12.1 (12.1 - 12.4), 12.2 (12.5 - 12.6), 12.3 (12.8), 12.4 (12.13 - 12.15), 12.5 (12.25 - 12.29), 12.7 (the Dirichlet prior, 12.33) and 12.8 (12.36) show the same as the book.

## Chapter 13: Models With Memory

13.20 reruns m13.3 from compiled Stan code with `stan(fit=...)`, which cmdstanr doesn't offer; 13.30 plots the ESS of m13.4 and m13.4nc, which this rethinking version doesn't report the same way.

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

- [x] 13.8 and 13.11: the ponds were simulated with Julia's random numbers; the notebook now uses R's 60 ponds and survivors (`set.seed(5005)`), and Figure 13.3 shows the same ponds as R's.

Figures 13.1 (13.5), 13.2 (13.6), 13.3 (13.18), the coefficients of m13.4 (13.22), 13.5 (13.27), 13.6 (13.30), the posterior of a[5] (13.33) and 13.7 (13.37 - 13.39) show the same as the book.

## Chapter 14: Adventures in Covariance

14.20 plots the ESS, which this rethinking version doesn't report the same way.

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
| m14.10 a, bG, bM, sigma_sq | -0.19, -0.01, 0.70, 0.16 | -0.19, -0.01, 0.70, 0.16 |
| m14.11 a, bG, bM | -0.07, 0.05, 0.83 | -0.07, 0.05, 0.83 |
| m14.11 etasq, rhosq | 0.035, 2.81 | 0.035, 2.79 |

- [x] The phylogenetic regressions m14.10 and m14.11 (14.47 - 14.53) were run in R 4.5.3 with ape 5.8.1, rethinking 2.46 and CmdStan 2.40, and agree with the notebook. The covariance and distance matrices that the notebook builds from `Primates301_tree.csv` equal ape's `vcv()` and `cophenetic()` for the 151 species, up to rounding. 14.54 was not run: it uses `sa`, `sb` and `rho`, which the book does not define.
- [x] 14.7 and 14.10: the cafés and their waiting times were simulated with Julia's random numbers; the notebook now uses R's (`set.seed(5)`, `set.seed(22)`).
- [x] 14.23: the same for the instrumental-variable data (`set.seed(73)`).
- [x] 14.27 and 14.28: the second simulation used `Random.seed!(74)`; the notebook now uses R's 14.28 data.

Figures 14.2 (14.9), 14.3 (14.11 - 14.13), 14.4 (14.14 - 14.17), 14.7 (14.22), 14.8 (14.34, 14.36), 14.10 (14.38), 14.11 (14.41) and 14.12 (14.44, 14.45) show the same as the book. The plots of 14.47, 14.50 and 14.53 show the same as R's; the tree of 14.47 is drawn in the opposite direction.

## Chapter 15: Missing Data and Other Opportunities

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

The other simulations (15.7 - 15.10, 15.15, 15.39) aren't seeded in the book. 15.33 - 15.39 are empty in `book_code_boxes.txt` (the cats example, 15.25 - 15.31, is in the notebook).

- [x] 15.11: the homework data were simulated with Julia's random numbers; the notebook now uses R's (`set.seed(501)`).
- [x] 15.29: the same for the houses with and without a cat (`set.seed(9)`).

Figures 15.1 (15.2), 15.2 (15.6), 15.4 (15.20 - 15.22) and 15.6 (15.26) show the same as the book.

## Chapter 16: Generalized Linear Madness

| | Notebook | R |
|---|---|---|
| m16.1 p, k, sigma | 0.25, 5.69, 0.21 | 0.25, 5.56, 0.21 |
| 16.6 proportion choosing the majority color | 0.73 | 0.73 |
| m16.2 p[1] - p[3] | 0.26, 0.14, 0.15 | 0.26, 0.14, 0.15 |
| m16.4 phi, k, theta | 0.87, 5.95, 9.76 | 0.87, 5.94, 9.72 |
| m16.5 theta[1] - theta[3] | 0.53, 0.0047, 0.81 | 0.53, 0.0048, 0.81 |

- [x] 16.6: the children who choose at random were simulated with Julia's random numbers (0.6 chose the majority color); the notebook now uses R's 15 random choices (`set.seed(7)`).

Figures 16.2 (16.3), 16.4 (16.10, 16.12), 16.6 (16.13, 16.15), 16.16, 16.9 (16.19, 16.20) and the precis plot of m16.2 (16.8) show the same as the book.
