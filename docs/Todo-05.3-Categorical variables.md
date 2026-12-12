# Todo: 05.3-Categorical variables.jl

Found while adding snippets 5.53 - 5.54 (December 2026).

- [ ] **m5.8 is fitted to no data.** The cell keeps only `sex == 2`, then only `sex == 1`, which leaves zero rows. The posterior of `a[1]` and `a[2]` (178 ± 20) is the prior.
- [ ] The heights are standardized (`scale_df_cols!`), but the prior `a ~ normal(178, 20)` is on the cm scale. The book uses the raw heights.
- [ ] The book uses everyone in Howell1; the notebook keeps only `age > 18`.
- [ ] `sigma ~ exponential(1)`; the book uses `uniform(0, 50)`.
- [ ] Snippets 5.45 (data), 5.46 (prior simulation of `mu_female`/`mu_male`) and 5.49 (`diff_fm`) are missing. The heading "Julia code snippets 5.46" is above the code of 5.47 - 5.48.
- [ ] `clade_id` numbers the clades in order of appearance (1 = Strepsirrhine). R numbers the factor levels alphabetically (1 = Ape), so `a[1]` - `a[4]` differ from the book's. The coefficient plot shows `a.1` - `a.4` without clade names, and includes `sigma`.
- [ ] 5.53: R's `set.seed(63)` can't be reproduced, so the houses (and m5.10's `h`) differ from the book's.
