# Todo: 07.2-Entropy and accuracy.jl

Found while checking chapter 7 (December 2026). Snippets 7.13 - 7.18 were already here without labels; they are labelled now. 7.19 - 7.35 are in the new notebook 07.4.

- [x] `stan7_2` declared a `log_sigma` parameter it didn't use and fixed `sigma` at 0.1. It now estimates `log_sigma ~ normal(0, 1)` with `sigma = exp(log_sigma)`, as the book's m7.1 - m7.5 do. `stan7_6` (m7.6) keeps `sigma = 0.001`, as in the book, without the unused parameter.
- [x] The last cell repeated the PSIS diagnostic plot of the brain volume models; it is removed.
- [x] The note "Reverse arguments?" is replaced by an explanation: `D(mars, earth)` = 1.14 is the divergence when Earth is used to predict Mars, as in the book.
- [x] `sppnames` spelled `:hapilis`; it is now `:habilis`.
- [x] GLM, GraphViz and SplitApplyCombine are no longer loaded.
- [x] The `html"<style>…"` cell is replaced by `notebook_layout()`.
- [x] The lppd of m7.1 - m7.5 was lower than the book's and did not grow with the number of parameters, because the models were sampled with Stan, averaging over the whole posterior. They are now fitted with `quap()`, as in the book, and the lppd matches: 2.48, 2.62, 3.70, 5.31, 14.01, 39.49 (book: 2.49, 2.57, 3.68, 5.33, 14.09, 39.45).
- [x] Found while checking against the book's R code (see `Check-07-against R.md`): 7.16 - 7.18 (Figure 7.6) didn't simulate R's `sim_train_test`. The models estimated sigma (R fixes it at 1), so the in-sample deviance was too low (48.8 - 47.6 for 2 - 5 slopes; R: 54.3 - 51.3); k counted slopes, not parameters (R's k = 1 is the intercept-only model); the priors were normal(0, 10) for b and normal(0, 100) for a (R: normal(0, 100) and flat); and there were 50 simulations, sampled with Stan. The notebook now uses R's model, fitted with `quap`, and 1,000 simulations (the book uses 10,000). N = 20, in / out of sample for k = 1 - 5: 56.3/57.4, 55.2/59.3, 51.9/56.3, 51.6/57.7, 51.3/58.6 (R: 56.0/57.5, 54.3/58.1, 51.7/56.5, 51.3/57.8, 51.3/58.5). The plot follows R's: number of parameters against deviance, with +- 1 sd.
