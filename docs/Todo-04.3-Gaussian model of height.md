# Todo: 04.3-Gaussian model of height.jl

Found while checking against the book's R code (December 2026); see `Check-02-04-against R.md`. All fixed, following the book's R code.

- [x] **Bug fixed:** m4.2 (4.31) used `mu ~ normal(178, 1.0)`; it now uses the book's `normal(178, 0.1)`: mu = 177.86, sigma = 24.5 (R: 177.86, 24.52).
- [x] **Bug fixed:** 4.13 drew the uniform density against the index; it now draws it over -10 - 60, as R.
- [x] **Bug fixed:** 4.24 reused the full-data grid (sigma 7 - 9); it now uses the book's grid, mu 150 - 170 and sigma 4 - 20.
- [x] **Bug fixed:** 4.25 drew the normal against the index; it now overlays it on the sigma density, as `dens(sample2.sigma, norm.comp = TRUE)`.
- [x] **Bug fixed:** 4.32 - 4.36 used the samples of m4.2, and `cov(hcat(chns[:mu], chns[:sigma]))` gave an 8 x 8 matrix (two parameters times four chains); `cov2cor` was given variances instead of standard deviations. As in the book they now use m4.1's quadratic approximation: `vcov`, its correlation, 10,000 draws, and `MvNormal(mode, vcov)`. vcov diagonal 0.171, 0.083 (R: 0.170, 0.085).
