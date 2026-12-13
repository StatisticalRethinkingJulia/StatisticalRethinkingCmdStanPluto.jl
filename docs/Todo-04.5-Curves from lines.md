# Todo: 04.5-Curves from lines.jl

Found while checking against the book's R code (December 2026); see `Check-02-04-against R.md`. All fixed, following the book's R code.

- [x] m4.5 (4.65) used `beta2 ~ normal(0, 10)`; the prior sd of beta2 is now data, 1 for m4.5 and 10 for m4.6, as in the book. m4.5: a = 146.07, b1 = 21.73, b2 = -7.81 (R: 146.06, 21.73, -7.80).
- [x] Figure 4.11 (4.67 - 4.68) shows, as in the book, the mean of mu, the 89% interval of mu and the 89% interval of simulated heights; the panels are titled linear, quadratic and cubic (they were "....").
- [x] 4.70 - 4.71: the plot of the data with the weights labelled on the natural scale, as in the book.
- [x] The snippet labels were shifted: the quadratic fit is 4.65 - 4.66 (was "4.66"), the cubic fit 4.69 (was "4.67"), Figure 4.11 4.67 - 4.68 (was "4.69").
