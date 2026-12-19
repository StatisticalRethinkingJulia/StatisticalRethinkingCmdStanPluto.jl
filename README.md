# StatisticalRethinkingCmdStanPluto.jl

[![Notebooks](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl/actions/workflows/Notebooks.yml/badge.svg)](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl/actions/workflows/Notebooks.yml)

## Purpose

As stated many times by the author in his [online lectures](https://www.youtube.com/watch?v=ENxTrFf9a7c&list=PLDcUM9US4XdNM4Edgs7weiyIguLSToZRI), StatisticalRethinking is a hands-on course. This project is intended to assist with the hands-on aspect of learning the key ideas in StatisticalRethinking.

StatisticalRethinkingCmdStanPluto is a Julia project that uses Pluto notebooks for this purpose. Each notebook demonstrates Julia versions of `code snippets` and `mcmc models` contained in the R package "rethinking" associated with the book [Statistical Rethinking](https://xcelab.net/rm/statistical-rethinking/) (2nd edition) by Richard McElreath.

The notebooks use Stan (the `cmdstan` executable) as the underlying mcmc implementation, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7. Support functions and the "rethinking" datasets come from [StatisticalRethinkingCmdStanPlutoSupport.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl). Plots use (Cairo)Makie.jl; DAGs use CausalInference.jl and GraphViz.jl; model comparison (PSIS and WAIC) uses PSIS.jl.

## Usage

The notebooks need:

* Julia 1.11 or later.
* A CmdStan installation (≥ 2.40). Point CmdStan.jl to it with `ENV["CMDSTAN"]` (or `ENV["JULIA_CMDSTAN_HOME"]`), e.g. in `~/.julia/config/startup.jl`; see the CmdStan.jl README for details.

1. Clone this project into `~/.julia/dev` and install its dependencies, including the registered [StatisticalRethinkingCmdStanPlutoSupport.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl):

```
$ cd ~/.julia/dev
$ git clone https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl.git StatisticalRethinkingCmdStanPluto
$ cd StatisticalRethinkingCmdStanPluto
$ julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

2. Start a Pluto notebook server from an environment that includes `Pluto`:

```
$ cd notebooks
$ julia

julia> using Pluto
julia> Pluto.run()
```

3. A Pluto page opens in your browser. Select a notebook in the `open a file` entry box, e.g. type `./`, then select a notebook collection and a notebook.

## Using Pluto's package management (or not!)

The notebooks start with `Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))`, so they run inside this project's environment instead of Pluto's built-in package manager. This requires the project to be cloned in `~/.julia/dev` as shown above. Switching between notebooks is also much faster this way.

To work on the support package itself, clone it next to this project and use your clone instead of the registered version:

```
$ cd ~/.julia/dev
$ git clone https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl.git StatisticalRethinkingCmdStanPlutoSupport
$ cd StatisticalRethinkingCmdStanPluto
$ julia --project=. -e 'using Pkg; Pkg.develop(path = "../StatisticalRethinkingCmdStanPlutoSupport")'
```

`Pkg.free("StatisticalRethinkingCmdStanPlutoSupport")` goes back to the registered version.

## Usage details

The "rethinking" data files the notebooks use are stored in [StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) and can be accessed via `sr_datadir(...)`, which StatisticalRethinkingCmdStanPlutoSupport re-exports. See `notebooks/SR2/00-Preface.jl` for an example.

## Notebooks

All chapters of the book are now covered.

* `notebooks/SR2`: chapters 0 and 2–16 of the 2nd edition of the book.
* `notebooks/CausalInference`: PC and FCI algorithm examples using CausalInference.jl.
* `notebooks/Explorations`: side explorations (conjugate priors, generated quantities).

The SR2 notebooks were checked against the book's R code; where they still differ from the book is listed by chapter in [docs/Todo.md](docs/Todo.md).

Any feedback is appreciated. Please open an issue if you have questions or suggestions.

## Testing

`test/runtests.jl` runs every notebook, each in its own Julia process, and records one test per notebook:

```
$ julia --project=. test/runtests.jl
```

`SRP_NOTEBOOKS` (run only notebooks whose path contains this text; several texts can be separated by commas, e.g. `SR2/14,SR2/15`; no match is an error), `SRP_NTASKS` (notebooks run at once, default 4) and `SRP_TIMEOUT` (seconds per notebook, default 1200) control the run. The test checks that every cell runs; it does not check plots or interactive behaviour.

## Acknowledgements

Of course, without the excellent textbook by Richard McElreath, this project would not have been possible. The author has also been supportive of this work and gave permission to use the datasets.

This repository and format is influenced by previous versions of StatisticalRethinking.jl, work by Karajan, Max Lapan and many other contributors.
