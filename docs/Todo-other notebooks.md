# Todo: smaller gaps in other notebooks

Book code boxes without a numbered snippet in the notebooks (December 2026).

- [x] 03-Sampling the Imaginary.jl: 3.27 - 3.30 (the data for the practice problems) are added; `sum(birth1) + sum(birth2)` = 111, as in the book.
- [x] 04.5-Curves from lines.jl: 4.79 (m4.7alt) is added, with the linear model written as a loop and `a ~ normal(100, 1)`. The headings of 4.76 - 4.78 are now in the same style as the rest.
- [x] 05.1-Spurious associations.jl:
  - 5.16 - 5.17 were there without a label; 5.18 (the simulated spurious association) is added.
  - The counterfactual cells were labelled 5.22 - 5.24 but held 5.20 - 5.22; they are relabelled, and 5.23 (the effect of A from 20 to 30, -4.5) is added.
  - **Bug fixed:** the counterfactual D was simulated with `simulate(post5_3_As_df, [:aM, :bAM, :sigma_M], a_seq, [:bM, :sigma])`, which uses the intercept and slope of the A -> M model (`aM`, `bAM`) for D instead of `a` and `bA`. The cell now simulates M and D by hand, as snippets 5.25 - 5.27 do. The "Overthinking" cell that split up the wrong simulation is removed.
- [x] 05.2-Masked relationships.jl: 5.29 - 5.34 are labelled; 5.31 (the raw `neocortex_perc` column) is added. **Bug fixed:** the 5.34 plot, titled with the priors, drew its lines from the posterior; it now draws them from the priors.
- [x] 06.1-Multicollinearity.jl: 6.12 was there, labelled "6.13".
- [x] StatisticalRethinkingCmdStanPlutoSupport: `simulate(df, coefs, var_seq, coefs_ext)` used `coefs[1]` and `coefs[2]` for both the mediator and the outcome. `coefs_ext` now holds the outcome's own coefficients, `[intercept, slope of X, slope of M, sigma]`. **Bug fixed** in 05.2 (the m5.7_A counterfactual), which used it the old way: its counterfactual K used the coefficients of the M -> N model. Its plots also labelled the M -> N panel "effect of N on M".
- [ ] 05.1 still defines `simulate2()` (a copy of that support function) without using it, and uses an `html"<style>…"` cell instead of `notebook_layout()`.
- [ ] 05.1, 5.15: the `sim()` part (`D_sim`, the prediction intervals) is not in the notebook.
- [x] 05.2: the milk data were standardized after keeping the 17 complete cases; the book standardizes over all 29 rows first (5.29, then 5.32). Fixed: the intercepts of m5.5_draft, m5.5 and m5.6 are now 0.092, 0.039 and 0.045 (R: 0.093, 0.040, 0.047), and CmdStan's `quap()` of m5.7 gives bN = 0.674, bM = -0.696, as R (0.675, -0.703). See `Check-05-against R.md`.

Not a gap: 15.33 - 15.39 are empty in `book_code_boxes.txt` (the cats example, 15.25 - 15.31, is in 15-Missing data and other opportunities.jl).
