# Todo: 06.2-Post-treatment bias.jl

Found while checking against the book's R code (December 2026); see `Check-06-against R.md`. All fixed.

- [x] 6.13: the plants were simulated with Julia's random numbers, so m6.6 - m6.8 couldn't be compared with the book. The notebook now uses the data of R's `set.seed(71)`, as 07.4 already does: m6.7 bt 0.00, bf -0.27; m6.8 bt 0.08 (R: 0.00, -0.27, 0.08).
