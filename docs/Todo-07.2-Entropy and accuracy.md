# Todo: 07.2-Entropy and accuracy.jl

Found while checking chapter 7 (December 2026). Snippets 7.13 - 7.18 were already here without labels; they are labelled now. 7.19 - 7.35 are in the new notebook 07.4.

- [x] `stan7_2` declared a `log_sigma` parameter it didn't use and fixed `sigma` at 0.1. It now estimates `log_sigma ~ normal(0, 1)` with `sigma = exp(log_sigma)`, as the book's m7.1 - m7.5 do. `stan7_6` (m7.6) keeps `sigma = 0.001`, as in the book, without the unused parameter.
- [x] The last cell repeated the PSIS diagnostic plot of the brain volume models; it is removed.
- [x] The note "Reverse arguments?" is replaced by an explanation: `D(mars, earth)` = 1.14 is the divergence when Earth is used to predict Mars, as in the book.
- [x] `sppnames` spelled `:hapilis`; it is now `:habilis`.
- [x] GLM, GraphViz and SplitApplyCombine are no longer loaded.
- [x] The `html"<style>…"` cell is replaced by `notebook_layout()`.
- [ ] The lppd of m7.1 - m7.5 (1.30, 0.58, 0.67, 0.18, -1.25) is lower than the book's (2.49, 2.57, 3.68, 5.33, 14.09), and does not grow with the number of parameters. The notebook samples with Stan, so it averages over the whole posterior; the book uses `quap()`, whose draws stay close to the mode. m7.6 matches (39.5 vs 39.45). Using `quap()` here would reproduce the book's numbers.
