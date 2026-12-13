# Todo: 12-Monsters and mixtures.jl

Found while checking against the book's R code (December 2026); see `Check-12-against R.md`. All fixed.

- [x] 12.7: the drinking monks were simulated with Julia's random numbers, so m12.3 couldn't be compared with the book, which seeds this simulation (`set.seed(365)`). The notebook now uses R's 365 days: ap = -1.27, al = 0.01, and 12.10 gives 0.23 and 1.02 (R: -1.28, 0.01, 0.22, 1.01). Before: ap = -0.93, al = 0.12.
