# Todo: 07.2-Entropy and accuracy.jl

Found while checking chapter 7 (December 2026). Snippets 7.13 - 7.18 were already here without labels; they are labelled now. 7.19 - 7.35 are in the new notebook 07.4.

- [ ] `stan7_2` and `stan7_6` declare a `log_sigma` parameter that the model doesn't use (an improper, flat parameter), and fix `sigma` at 0.1 and 0.001. The book's models estimate `log_sigma`. The cell comment already says "`sigma` should really be `exp(log_sigma)`".
- [ ] The last cell repeats the PSIS diagnostic plot of the brain volume models.
- [ ] The note "Reverse arguments?" next to the divergence from Earth to Mars is still open.
- [ ] `sppnames` spells `:hapilis`; the book has `habilis`.
- [ ] GLM, GraphViz and SplitApplyCombine are loaded but not used.
- [ ] Uses an `html"<style>…"` cell instead of `notebook_layout()`.
