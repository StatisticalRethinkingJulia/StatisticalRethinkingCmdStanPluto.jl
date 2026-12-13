# Todo: 14-Adventures in covariance.jl

Found while checking against the book's R code (December 2026); see `Check-14-against R.md`. All fixed.

- [x] 14.7 and 14.10: the cafés and their waiting times used Julia's random numbers, so m14.1 couldn't be compared with the book, which seeds them (`set.seed(5)`, `set.seed(22)`). The notebook now uses R's data: a = 3.65, b = -1.13 (R: 3.65, -1.13).
- [x] 14.23: the same for the instrumental-variable data (`set.seed(73)`): m14.4 bEW = 0.40, m14.5 bEW = 0.64, m14.6 bEW = -0.05 (R: 0.40, 0.64, -0.05).
- [x] 14.27 and 14.28: the second simulation used `Random.seed!(74)`; the notebook now uses R's 14.28 data: m14.4x bEW = -0.11, m14.6x bEW = 0.29 (R: -0.11, 0.29).
