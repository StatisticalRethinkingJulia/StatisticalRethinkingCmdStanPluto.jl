# Todo: 05.3-Categorical variables.jl

Found while adding snippets 5.53 - 5.54 (December 2026).

- [x] m5.8 was fitted to no data: the cell kept only `sex == 2`, then only `sex == 1`. Fixed: it now uses every row of Howell1 with heights in cm (not standardized) and `sigma ~ uniform(0, 50)`, as in the book. Estimates: a[1] = 134.9, a[2] = 142.6, sigma = 27.4, matching the book.
- [ ] Snippets 5.46 (prior simulation of `mu_female`/`mu_male`) and 5.49 (`diff_fm`) are missing. (The headings now say 5.45 and 5.47 - 5.48.)
- [ ] `clade_id` numbers the clades in order of appearance (1 = Strepsirrhine). R numbers the factor levels alphabetically (1 = Ape), so `a[1]` - `a[4]` differ from the book's. The coefficient plot shows `a.1` - `a.4` without clade names, and includes `sigma`.
- [ ] 5.53: R's `set.seed(63)` can't be reproduced, so the houses (and m5.10's `h`) differ from the book's.
