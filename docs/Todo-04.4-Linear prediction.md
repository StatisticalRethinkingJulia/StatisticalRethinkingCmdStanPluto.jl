# Todo: 04.4-Linear prediction.jl

Found while adding snippets 4.42 - 4.63 (December 2026).

- [ ] `stan4_3a` and `stan4_3b` have no data block, so `q4_3as`/`q4_3bs` and their samples are draws from the priors. The headings call them "MAP estimate" and "Stan estimate". Rename them as prior simulations (snippets 4.38 - 4.41), or drop the extra fits.
- [ ] `m4_3as` is created as `StanModel("m4.4as", ...)`: the name should be `m4.3as`.
- [ ] The heading "Stan estimate for model stan4_34" should say `stan4_3b`.
- [ ] `stan4_3c` uses `alpha ~ normal(178, 40)`; elsewhere (and in the book) it's `normal(178, 20)`.
- [ ] The plot of `stan4_3c` uses `log_beta` itself as the slope; it should be `exp(log_beta)`. Its title says `log_beta ~ Normal(0, 10)`, but the prior is `Normal(0, 1)`.
- [ ] `quap()` from a random start can end on the `sigma = 50` boundary of `uniform(0, 50)`, after which the Laplace step fails. The new cells pass `init`; the older cells may need it too.
- [ ] StatisticalRethinkingCmdStanPlutoSupport: `link()` returns one vector per x value, `simulate()` one vector per draw. The new cells handle both; making them consistent would simplify the notebooks.
