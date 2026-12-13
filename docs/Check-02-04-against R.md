# Check: chapters 2 - 4 against the book's R code

December 2026. **The differences found below are fixed;** see the Todo files of each notebook. Every R code box of chapters 2 - 4 (`book_code_boxes.txt`) was run in R 4.6 with rethinking 2.42, one box at a time in one session per chapter, with `set.seed(1)` at the start; each box's plots were saved. 02, 03 and 04.1 - 04.5 were run in Pluto (no errors) and their figures saved, and both were compared, numbers and figures.

As in `Check-05-against R.md`: the notebooks sample with Stan where the book uses `quap()`, so `sigma` comes out a little larger in Julia (posterior mean against posterior mode). Simulations use different random numbers, so they agree only approximately.

Not usable in R: 4.3 calls `dens` before 4.7 loads rethinking; 4.61 uses `mu.HPDI`, which the book never defines; 4.71 adds to the plot of 4.70.

## 02-Small Worlds and Large World

| | Julia | R |
|---|---|---|
| 2.1 ways | 0, 0.15, 0.40, 0.45, 0 | same |
| 2.2 `dbinom(6, 9, 0.5)` | 0.1641 | 0.1641 |
| 2.6 globe.qa mode, sd | 0.667, 0.150 | 0.667, 0.157 |

The sd of `quap()` differs: R's 0.157 is the exact `sqrt(p (1 - p) / n)`; CmdStan's Laplace approximation is computed on the logit scale and transformed back. So in the 2.7 figure (Figure 2.8) the quadratic approximation for W = 6, L = 3 lies closer to the exact posterior than in the book.

Figures: 2.3, 2.5, 2.7 and 2.9 look like R's. 2.4 and 2.5 scale the posterior as a density (`/ sum(...) / N`) under the label "posterior probability"; the book normalizes it to sum to 1 (maximum 0.14 for 20 points, not 2.8).

## 03-Sampling the Imaginary

| | Julia | R |
|---|---|---|
| 3.1 | 0.0868 | 0.0868 |
| 3.6 - 3.8 | 0.1719, 0.1747, 0.6052 | 0.1719, 0.1723, 0.6044 |
| 3.9 - 3.10 | 0.760; 0.448, 0.812 | 0.760; 0.450, 0.810 |
| 3.12 PI, 3.13 HPDI (50%) | 0.708, 0.931; 0.842, 1.0 | 0.711, 0.930; 0.844, 1.0 |
| 3.14 MAP | 1.0 | 1.0 |
| 3.15 `chainmode` | 0.978 | 0.995 |
| 3.16 mean, median | 0.801, 0.842 | 0.802, 0.844 |
| 3.17, 3.19 loss | 0.3129, 0.841 | 0.3129, 0.841 |
| 3.20, 3.23 | 0.09, 0.42, 0.49; 0.090, 0.419, 0.491 | 0.09, 0.42, 0.49; 0.088, 0.422, 0.490 |
| 3.30 | 111 | 111 |

3.15 differs: R's `chainmode(samples, adj = 0.01)` scales the default bandwidth by 0.01; the notebook uses an absolute bandwidth of 0.01, about 30 times wider, which pulls the mode at the boundary p = 1 down to 0.978.

Figures: 3.4, 3.7 (Figure 3.2) and 3.24 look like R's. The 3.13 and 3.19 plots draw a kernel density of the samples, which droops at p = 1, where the book draws the posterior itself. The 3.19 plot is titled "50% percentile interval" (copied from 3.13); the book's Figure 3.4 shows the posterior with its mean, median and mode.

## 04.1 - 04.2

4.2: 1.736 (R 1.737). The figures of 4.1 - 4.5 match the book's Figures 4.2 - 4.4. In 04.1 the random walks start at x = 1, so the vertical lines at x = 4, 8 and 16 mark 3, 7 and 15 steps.

The 4.6 plot in 04.2 is wrong: `density!(posterior)` draws the density of the posterior *values*, not the posterior over `p_grid`.

## 04.3-Gaussian model of height

| | Julia (mean, sd) | R (quap) |
|---|---|---|
| m4.1 mu, sigma | 154.61, 0.41; 7.74, 0.29 | 154.61, 0.41; 7.73, 0.29 |
| m4.2 mu, sigma | 158.83, 0.54; 8.83, 0.43 | 177.86, 0.10; 24.52, 0.93 |

m4.2 uses `mu ~ normal(178, 1.0)`; the book uses `normal(178, 0.1)`, to show that a narrow prior keeps mu at 178 and pushes sigma up. R with the notebook's prior gives 158.83 and 8.81, so the prior is the whole difference.

Figures: 4.12, 4.14, 4.15, 4.17, 4.18, 4.19 and 4.21 look like R's. Three don't:

- 4.13: `lines!(pdf.(Uniform(0, 50), x))` without `x` draws the density against the index 1 - 501, so the plot runs to 500 and never drops to 0.
- 4.24: the posterior of the 20 heights uses `μ_list` and `σ_list` of the full-data grid (sigma 7 - 9), so the samples pile up at sigma = 9. The book uses a new grid, mu 150 - 170 and sigma 4 - 20 (R: sigma 6 - 18).
- 4.25: `lines!(pdf.(Normal(μ, σ), x))` without `x` draws the normal against the index, so it peaks near 22 instead of over the sigma density.

## 04.4-Linear prediction

| | Julia (mean, sd) | R (quap) |
|---|---|---|
| m4.3 a, b, sigma | 154.61, 0.27; 0.905, 0.041; 5.08, 0.19 | 154.60, 0.27; 0.903, 0.042; 5.07, 0.19 |
| m4.3b log_b | -0.099, 0.045 | -0.100, 0.046 |

Figures: 4.37, 4.39 (Figure 4.5), 4.46, 4.48 - 4.49, 4.51, 4.55, 4.57 and 4.61 look like R's. Minor: the first 4.39 plot has a y-axis from -500 to 500, so its prior lines are hard to see, and the 4.40 density runs to 40 (R: 0 - 5). (Both fixed. With the book's bandwidth the 4.40 density in R peaks at 1.6; that comes from the very narrow kernel on R's 512-point grid. The lognormal(0, 1) density itself peaks at 0.66, which the notebook now shows.)

## 04.5-Curves from lines

| | Julia (quap) | R (quap) |
|---|---|---|
| m4.5 a, b1, b2 | 146.67, 21.40, -8.42 | 146.06, 21.73, -7.80 |
| m4.6 a, b1 | 146.74, 15.00 | 146.74, 15.00 |
| m4.7 a, w[1] | 103.26, -2.99 | 103.40, -3.09 |

m4.5 uses `beta2 ~ normal(0, 10)` (one Stan model, `stan4_5`, for the linear, quadratic and cubic fits); the book's m4.5 uses `b2 ~ dnorm(0, 1)`. R with `normal(0, 10)` gives 146.67, 21.40 and -8.42, so the prior is the whole difference. m4.6 (cubic) uses `normal(0, 10)` in the book too and matches.

Figures: 4.72 - 4.78 (the cherry blossom splines) look like R's. Figure 4.11 (4.69 - 4.71) shows the fits, but its panels are titled "...." and show only the interval of mu, not the 89% prediction interval of the book.
