# Check: chapter 5 notebooks against the book's R code

December 2026. Every R code box of chapter 5 (`book_code_boxes.txt`, 5.1 - 5.54) was run in R 4.6 with rethinking 2.42, one box at a time in one session, with `set.seed(1)` at the start. 05.1 - 05.3 were run in Pluto.

The notebooks sample with Stan; the book uses `quap()`. So the Julia numbers below are posterior means and the R numbers are `quap()` estimates (posterior modes, with a Gaussian approximation). Coefficients should agree within a fraction of their sd. `sigma` is expected to come out a little larger in Julia, because its posterior is skewed to the right and its mean lies above its mode.

Not run in R: 5.7 - 5.9 and 5.44 need the dagitty package, which isn't installed. 5.30 fails in R on purpose (the missing values that 5.31 - 5.32 then remove).

## 05.1-Spurious associations

| | Julia (mean, sd) | R (quap) |
|---|---|---|
| m5.1 bA | -0.565, 0.111 | -0.568, 0.110 |
| m5.1 sigma | 0.820, 0.084 | 0.788, 0.078 |
| m5.2 bM | 0.348, 0.133 | 0.350, 0.126 |
| m5.2 sigma | 0.948, 0.097 | 0.910, 0.090 |
| m5.3 bA, bM | -0.613, -0.065 | -0.614, -0.066 |
| m5.3 sigma | 0.825 | 0.785 |
| m5.4 bAM | -0.689, 0.099 | -0.695, 0.096 |
| m5.3_A bAM, sigma_M | -0.690, 0.712 | -0.695, 0.682 |
| 5.23: effect on D of A from 20 to 30 | -4.55 | -4.58 (book: -4.5) |
| 5.8 - 5.9: implied conditional independencies | `D _||_ M \| A` | (book: `D _||_ M \| A`) |

All agree.

## 05.2-Masked relationships

| | Julia (mean, sd) | R (quap) |
|---|---|---|
| m5.5_draft a, bN | 0.092, 0.148 | 0.093, 0.157 |
| m5.5 a, bN | 0.039, 0.131 | 0.040, 0.133 |
| m5.6 a, bM | 0.045, -0.267 | 0.047, -0.283 |
| m5.7 a | 0.054 | 0.068 |
| m5.7 bN, bM | 0.600, -0.638 | 0.675, -0.703 |
| m5.7 sigma | 0.868 | 0.738 |

The first comparison found one difference from the book: the notebook kept the 17 complete cases first and then standardized K, N and M, while the book standardizes over all 29 rows (5.29) and then keeps the complete cases (5.32). With the notebook's order its intercepts were 0 and m5.7 gave bN = 0.57. This is fixed; the table above is after the fix.

What is left in m5.7 is sampling versus `quap()`. With the same data, CmdStan's `quap()` gives a = 0.070, bN = 0.674, bM = -0.696 and sigma = 0.751, as R does. Sampling gives smaller bN and bM: with 17 rows the posterior is not Gaussian, and the means of the correlated bN and bM are pulled toward 0 compared with the mode.

## 05.3-Categorical variables

| | Julia (mean, sd) | R (quap) |
|---|---|---|
| 5.46 mu_female, mu_male (prior) | 178.2, 20.2; 178.0, 22.2 | 178.1, 20.1; 178.2, 22.4 |
| m5.8 a[1], a[2] | 134.93, 142.61 | 134.91, 142.58 |
| m5.8 sigma | 27.44 | 27.31 |
| 5.49 diff_fm | -7.67, 2.33 | -7.66, 2.35 |
| m5.9 a[1] - a[4] | -0.46, 0.35, 0.64, -0.56 | -0.48, 0.37, 0.68, -0.59 |
| m5.9 sigma | 0.80 | 0.72 |
| m5.10 a[1] - a[4] | -0.39, 0.36, 0.53, -0.46 | -0.42, 0.38, 0.57, -0.51 |
| m5.10 h[1] - h[4] | -0.10, -0.20, -0.16, 0.46 | -0.10, -0.20, -0.16, 0.49 |
| m5.10 sigma | 0.78 | 0.66 |

All agree within 0.2 sd. m5.9 and m5.10 have 29 rows and 5 - 9 parameters, so `sigma`'s posterior mean is well above its mode.
