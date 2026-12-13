# Todo: 11-God spiked the integers.jl

Found while checking against the book's R code (December 2026); see `Check-11-against R.md`. All fixed.

- [x] 11.55: the careers were simulated with Julia's random numbers, so m11.13 couldn't be compared with the book, which seeds this simulation (`set.seed(34302)`). The notebook now uses R's 500 careers: a[1] = -2.15, a[2] = -1.80, b = 0.14 (R: -2.13, -1.79, 0.13); the change in probability of 11.58 is 0.04, as in R. Before: a[1] = -2.47, a[2] = -1.89.
