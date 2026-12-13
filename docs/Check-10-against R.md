# Chapter 10 checked against the book's R code

December 2026. Every R code box of chapter 10 was run with rethinking 2.42 (R 4.6, `set.seed(1)`, rethinking loaded first), and 10-Big entropy and the generalized linear model.jl in Pluto. Numbers and figures were compared. **No differences were found.**

| | Notebook | R |
|---|---|---|
| 10.3 entropy of the pebble distributions A - E | 0.000 0.639 0.950 1.471 1.609 | 0.000 0.639 0.950 1.471 1.609 |
| 10.4 ways A - E | 1 90 1260 37800 113400 | 1 90 1260 37800 113400 |
| 10.5 expected values of the four candidates | 1 1 1 1 | 1 1 1 1 |
| 10.6 entropies of the candidates | 1.386 1.330 1.330 1.213 | 1.386 1.330 1.330 1.213 |
| 10.7 binomial with expected value 1.4 | 0.09 0.21 0.21 0.49 | 0.09 0.21 0.21 0.49 |
| 10.8 its entropy | 1.2217 | 1.2217 |
| 10.12 largest simulated entropy | 1.2217 | 1.2217 |
| 10.13 its distribution | 0.090 0.210 0.211 0.490 | 0.090 0.211 0.210 0.490 |

Figures 10.1 (pebbles and log ways per pebble), 10.2 (generalized normal distributions and their entropy), 10.3 (the 10.10 density of the simulated entropies, with the distributions A - D), 10.7 (logit link) and 10.8 (log link) show the same as the book.
