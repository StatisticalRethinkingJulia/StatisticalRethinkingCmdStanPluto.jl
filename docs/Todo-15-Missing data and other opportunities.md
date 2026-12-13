# Todo: 15-Missing data and other opportunities.jl

Found while checking against the book's R code (December 2026); see `Check-15-against R.md`. All fixed.

- [x] 15.11: the homework data used Julia's random numbers, so m15.3 and m15.4 couldn't be compared with the book, which seeds them (`set.seed(501)`). The notebook now uses R's data: m15.3 a = 1.11, bS = 0.69; m15.4 a = 1.80, bS = 0.83 (R: the same).
- [x] 15.29: the same for the houses with and without a cat (`set.seed(9)`): m15.8 a = 1.61, b = -0.80, k = 0.46 (R: the same).
