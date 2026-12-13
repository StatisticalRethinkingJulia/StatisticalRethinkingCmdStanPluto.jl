# Todo: 03-Sampling the Imaginary.jl

Found while checking against the book's R code (December 2026); see `Check-02-04-against R.md`. All fixed, following the book's R code.

- [x] 3.11: 10,000 samples, as in the book (was 1,000,000).
- [x] 3.15: the bandwidth is now 0.01 times the default, on 512 points, as R's `chainmode(samples, adj = 0.01)`; it was an absolute 0.01 (mode 0.978). With so small a bandwidth the mode is noisy in R too: 0.97 - 0.997 over 200 seeds.
- [x] 3.13 (Figure 3.3) and 3.19 (Figure 3.4) draw the posterior itself instead of a kernel density of the samples, which drooped at p = 1.
- [x] 3.19: the title was "50% percentile interval"; the plot now shows the posterior with its mean, median and mode, and the minimum of the loss function.
