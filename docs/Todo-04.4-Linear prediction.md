# Todo: 04.4-Linear prediction.jl

Found while adding snippets 4.42 - 4.63 (December 2026).

- [x] `stan4_3a` and `stan4_3b` have no data block, so their fits are draws from the priors, but the headings called them "MAP estimate" and "Stan estimate". The headings now describe them as prior simulations (snippets 4.38 - 4.41), and the plots of the prior lines use the Stan prior draws.
- [x] `m4_3as` was created as `StanModel("m4.4as", ...)`; it is now `m4.3as`.
- [x] The heading "Stan estimate for model stan4_34" now refers to `stan4_3b`.
- [x] `stan4_3c` used `alpha ~ normal(178, 40)`; it is now `normal(178, 20)`, as elsewhere and in the book.
- [x] The plot of `stan4_3c` used `log_beta` as the slope; it now uses `exp(log_beta)`, and the title gives the actual prior, `log_beta ~ Normal(0, 1)`.
- [x] `quap()` from a random start could end on the `sigma = 50` boundary of `uniform(0, 50)`, after which the Laplace step failed. Every `quap()` call in the notebook now passes `init`.
- [x] The 4.43 cell defined a local `stan4_3b` that hid the global model of the same name; it is now `stan4_3log_b`.
- [x] StatisticalRethinkingCmdStanPlutoSupport: `link()` returned one vector per x value, `simulate()` one vector per draw. `simulate()` now also returns one vector per x value, and the 4.59 - 4.62 cells use that.
- [x] Found while checking against the book's R code (see `Check-02-04-against R.md`): the first 4.39 plot had a y-axis from -500 to 500; it now uses -100 - 400, as the book, with the lines drawn between the extreme weights (drawn through every weight they overlapped themselves and some came out black). The 4.40 density used 4,000 draws and ran to 40; it now uses 10,000 draws, `xlim` 0 - 5 and 0.1 times the default bandwidth, as `dens(b, xlim = c(0, 5), adj = 0.1)`.
