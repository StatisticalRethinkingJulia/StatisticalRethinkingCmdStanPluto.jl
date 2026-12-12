# Todo: 05.3-Categorical variables.jl

Found while adding snippets 5.53 - 5.54 (December 2026).

- [x] m5.8 was fitted to no data: the cell kept only `sex == 2`, then only `sex == 1`. Fixed: it now uses every row of Howell1 with heights in cm (not standardized) and `sigma ~ uniform(0, 50)`, as in the book. Estimates: a[1] = 134.9, a[2] = 142.6, sigma = 27.4, matching the book.
- [x] Snippets 5.46 (prior simulation of `mu_female`/`mu_male`) and 5.49 (`diff_fm` = -7.7) are added. The headings say 5.45 and 5.47 - 5.48.
- [x] `clade_id` numbered the clades in order of appearance. It now numbers them alphabetically, as R's factor levels (1 = Ape, 2 = New World Monkey, 3 = Old World Monkey, 4 = Strepsirrhine), so `a[1]` - `a[4]` match the book: -0.47, 0.36, 0.64, -0.56.
- [x] The coefficient plots of m5.9 and m5.10 show the clade and house names, without `sigma`. They use `coef_plot()`, defined in the notebook, because `plot_model_coef()` from StatisticalRethinkingCmdStanPlutoSupport has no option for labels.
- [x] 5.53: R's `set.seed(63)` can't be reproduced in Julia, so the houses are now copied from R 4.6. m5.10 agrees with R's `quap()`: Slytherin (h[4]) about 0.5, the other houses slightly negative.
- [ ] StatisticalRethinkingCmdStanPlutoSupport: `plot_model_coef()` could take labels for the parameters; `coef_plot()` could then be removed from the notebook.
