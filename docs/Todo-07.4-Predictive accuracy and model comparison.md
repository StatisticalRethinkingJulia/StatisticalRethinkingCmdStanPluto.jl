# Todo: 07.4-Predictive accuracy and model comparison.jl

New notebook (December 2026) with snippets 7.19 - 7.35.

- [x] The fungus data were simulated with Julia's random numbers, so the WAIC values differed from the book's. The data are now copied from R (`set.seed(71)`, snippet 6.13).
- [x] The models were sampled with Stan instead of fitted with `quap()`. They now use `quap()`, and the log likelihoods come from its draws (`stan_variable(q.laplace, :log_lik)`). Results now agree with R:

  | | Notebook | R (`rethinking`) |
  |---|---|---|
  | WAIC m6.7 | 361.6 | 361.5 |
  | WAIC m6.8, m6.6 | 402.8, 406.0 | 402.8, 405.9 |
  | dSE m6.7 vs m6.8 | 10.4 | 10.5 |
  | dSE m6.6 vs m6.8 | 4.9 | 4.9 |
  | bA in m5.3, m5.3t | -0.61, -0.70 | -0.61, -0.70 |

- [ ] The PSIS values of m5.1 - m5.3 are about 1 - 1.5 lower than R's (126.7, 129.2, 139.8 vs 127.6, 130.8, 141.2), with the same order and weights close to R's. A likely cause (not checked): CmdStan's Laplace approximation draws on the unconstrained scale (`log(sigma)`), R's `quap()` on the constrained scale, and PSIS is sensitive to the tails of the draws.
- [x] `compare()` was defined in this notebook, and 08, 11 and 13 each defined a `compare_models()`. StatisticalRethinkingCmdStanPlutoSupport now has `compare_models()` and `loglik()`, and the four notebooks use those.
