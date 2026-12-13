# Todo: 13-Models with memory.jl

Found while checking against the book's R code (December 2026); see `Check-13-against R.md`. All fixed.

- [x] 13.8 and 13.11: the simulated ponds and survivors used Julia's random numbers, so m13.3 and Figure 13.3 couldn't be compared with the book, which seeds this simulation (`set.seed(5005)`). The notebook now uses R's 60 ponds and survivors: a_pond[1] = 1.66, a_pond[3] = -0.64 (R: 1.66, -0.64), and Figure 13.3 shows the same ponds as R's.
