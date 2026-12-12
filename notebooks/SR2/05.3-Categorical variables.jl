### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ ad749c1e-b3e8-4889-b5ae-e3a34003815e
using Pkg

# ╔═╡ 20e931f5-965b-4e12-943a-164c7bfe17e6
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ fa9aa4e8-3967-4032-a5c4-bca70678045e
begin
	# Notebook specific
	using LaTeXStrings
	
	# Graphics related
	using CairoMakie

	# Causal inference support
	using Graphs
	using GraphViz
	using CausalInference

	# Stan specific
	
	# Project support libraries
	using StatisticalRethinkingCmdStanPlutoSupport
end

# ╔═╡ 87ec8a7a-38c5-4f1b-a187-56471f61ac01
md" ## 5.3 - Categorical variables."

# ╔═╡ 0217d8d6-fad5-41df-94e3-8f7dc3883f89
md" ##### Set page layout for notebook."

# ╔═╡ c26f9f12-ac83-46f7-b46c-6d39c585f10b
html"""
<style>
	main {
		margin: 0 auto;
		max-width: 3500px;
    	padding-left: max(5px, 3%);
    	padding-right: max(5px, 38%);
	}
</style>
"""

# ╔═╡ 694005d2-df03-490f-ac71-b449c8dd7b1a
md" #### Julia code snippet 5.45"

# ╔═╡ 63a73ce0-c098-4bf2-942f-f5d6e64b0e1d
begin
	# As in the book: all rows, heights in cm
	df = CSV.read(sr_datadir("Howell1.csv"), DataFrame; delim=';')
	describe(df)
end

# ╔═╡ 26769785-f534-4d5d-aa36-0888c9739f89
md" #### Julia code snippet 5.46"

# ╔═╡ c2dbaff6-e3f3-4fcb-89c6-e931cdc8bbb9
md" Prior simulation: with an indicator variable for `male`, the prior for men is less certain than the prior for women."

# ╔═╡ 44e13966-49b7-48e2-b27d-03583454abf3
let
	Random.seed!(1)
	mu_female = rand(Normal(178, 20), 10_000)
	mu_male = rand(Normal(178, 20), 10_000) .+ rand(Normal(0, 10), 10_000)
	model_summary(DataFrame(; mu_female, mu_male), [:mu_female, :mu_male])
end

# ╔═╡ 5038119c-031d-40ae-a951-c6ea8eaa0ab1
stan5_8 = "
data{
    int N;
    array[N] int male;
    vector[N] age;
    vector[N] weight;
    vector[N] height;
    array[N] int sex;
}
parameters{
    vector[2] a;
    real<lower=0, upper=50> sigma;
}
model{
    vector[N] mu;
    sigma ~ uniform(0, 50);
    a ~ normal( 178 , 20 );
    for ( i in 1:N ) {
        mu[i] = a[sex[i]];
    }
    height ~ normal( mu , sigma );
}
";

# ╔═╡ 37eb04f4-8a5b-4a07-8c5f-b0e55b8215cb
md" #### Julia code snippets 5.47 - 5.48"

# ╔═╡ 29820723-606d-4fe3-861d-486cbd8d4921
begin
	howell1 = copy(df)
	howell1[!, :sex] = [howell1[i, :male] == 1 ? 2 : 1 for i in 1:size(howell1, 1)]
	data = (N = size(howell1, 1), male = howell1.male, weight = howell1.weight,
		height = howell1.height, age = howell1.age, sex = howell1.sex)
	m5_8s = StanModel("m5.8s", stan5_8)
	fit5_8s = stan(m5_8s, Sample(); data, seed = 1)
	fit_summary(fit5_8s, [Symbol("a[1]"), Symbol("a[2]"), :sigma])
end

# ╔═╡ c2ae9f52-ea70-45b8-9e6f-22407cda89ab
begin
	post5_8s = posterior_df(fit5_8s)
	ms5_8s = model_summary(post5_8s, [Symbol("a.1"), Symbol("a.2"), :sigma])
end

# ╔═╡ 565d11c2-87b3-49f2-a48f-40913bc27af3
md" #### Julia code snippet 5.49"

# ╔═╡ 868b3dad-6f8a-40e5-9cf3-6f18a4a1e7d9
md" The expected difference between the heights of women and men (the contrast)."

# ╔═╡ 12e4fa30-c5d3-4b1a-a3d8-bf799c61e497
let
	post = copy(post5_8s)
	post.diff_fm = post[:, "a.1"] .- post[:, "a.2"]
	model_summary(post, [Symbol("a.1"), Symbol("a.2"), :sigma, :diff_fm])
end

# ╔═╡ 6a2e70fd-d7d2-484c-a92b-dda57891b1f3
md" #### Many categories."

# ╔═╡ 5a790520-0ca7-410d-9dbb-65f6edd092fe
begin
	milk = CSV.read(sr_datadir("milk.csv"), DataFrame; delim=';')
	# As R's `as.integer(d$clade)`: clades numbered in alphabetical order
	clades = sort(unique(milk.clade))
	milk[!, :clade_id] = Int.(indexin(milk.clade, clades))
	scale_df_cols!(milk, [:kcal_per_g])
	milk
end

# ╔═╡ 5acbad80-e131-4f3b-b27f-058bcc430120
milk[:, [:clade_id, :kcal_per_g]]

# ╔═╡ 34f19d14-5707-42ce-9c5b-876fdfa9eafd
stan5_9 = "
data{
  int <lower=1> N;              // Sample size
  int <lower=1> k;
  vector[N] K;
  array[N] int clade_id;
}
parameters{
  vector[k] a;
  real<lower=0> sigma;
}
model{
  vector[N] mu;
  sigma ~ exponential( 1 );
  a ~ normal( 0 , 0.5 );
  for ( i in 1:N ) {
      mu[i] = a[clade_id[i]];
  }
  K ~ normal( mu , sigma );
}
";

# ╔═╡ f67cb8ee-2b3b-4030-8601-72d063f9e30f
let
	data = (N = size(milk, 1), clade_id = milk.clade_id,
    	K = milk.kcal_per_g_s, k = length(unique(milk[:, :clade_id])))
	global m5_9s = StanModel("m5.9", stan5_9)
	global fit5_9s = stan(m5_9s, Sample(); data)

	fit_summary(fit5_9s, ["a[1]", "a[2]", "a[3]", "a[4]", "sigma"])
end

# ╔═╡ 4a28fb97-7a9b-4e08-9c05-73809bc30ef3
begin
	post5_9s_df = posterior_df(fit5_9s)
	post5_9s_df
end

# ╔═╡ 9dbbb2fb-0ad6-4f99-a2aa-a4395f8ebc6e
model_summary(post5_9s_df, [Symbol("a.1"), Symbol("a.2"), Symbol("a.3"), Symbol("a.4"), :sigma])

# ╔═╡ 280545f5-6e21-4bd6-9bf5-d0fb4b6a1a6c
md" ##### Julia code snippet 5.52: coefficient plot with the clade names."

# ╔═╡ 30e77423-5560-4f1f-a1b0-dbd4254f6b48
# Posterior means with 89% intervals, one row per parameter (as `plot(precis(...))` in R)
function coef_plot(post::DataFrame, cols, labels; title = "", xlabel = "expected kcal (std)")
	n = length(cols)
	m = [mean(post[:, c]) for c in cols]
	ci = [PI(post[:, c]) for c in cols]
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel, title, yticks = (1:n, labels), yreversed = true)
	vlines!(ax, [0]; color = :grey, linestyle = :dash)
	rangebars!(ax, 1:n, first.(ci), last.(ci); direction = :x)
	scatter!(ax, m, 1:n)
	f
end

# ╔═╡ 39ca9bf6-11ec-4fe0-ae6e-4207f695e43f
let
	labels = ["a[$i]: $(clades[i])" for i in 1:4]
	coef_plot(posterior_df(fit5_9s), ["a.$i" for i in 1:4], labels; title = "m5.9")
end

# ╔═╡ 64ba62e8-2f1f-473f-b0c2-999d328cc2f8
md" #### Julia code snippet 5.53"

# ╔═╡ c2afc764-88f6-4912-ba75-1c17fb5e84c8
md" Assign each species to one of 4 \"houses\" (Gryffindor, Hufflepuff, Ravenclaw and Slytherin), 8 per house. Julia's random numbers differ from R's, so the houses below are copied from R."

# ╔═╡ 36d2c4db-cc9d-4d58-8f71-d963488ae2c3
begin
	# The houses R 4.6 gives for `set.seed(63); sample(rep(1:4, each=8), size=nrow(d))`
	milk.house = [1, 2, 3, 1, 3, 2, 1, 3, 4, 1, 4, 3, 3, 3, 1, 4, 4, 4, 2, 1, 1, 2, 3, 2, 3, 2, 1, 2, 4]
	countmap(milk.house)
end

# ╔═╡ 04cf4407-dc57-46bf-b1ec-ac66dbaa76b7
md" #### Julia code snippet 5.54"

# ╔═╡ 77b39208-9984-4ef7-adcc-7fa607175d64
stan5_10 = "
data {
    int N;
    vector[N] K;
    array[N] int clade_id;
    array[N] int house;
}
parameters {
    vector[4] a;
    vector[4] h;
    real<lower=0> sigma;
}
model {
    a ~ normal(0, 0.5);
    h ~ normal(0, 0.5);
    sigma ~ exponential(1);
    K ~ normal(a[clade_id] + h[house], sigma);
}
";

# ╔═╡ 7f1de30d-e962-442b-bc1a-236511d1ab51
begin
	data5_10 = (N = nrow(milk), K = milk.kcal_per_g_s, clade_id = milk.clade_id, house = milk.house)
	m5_10s = StanModel("m5.10s", stan5_10)
	fit5_10s = stan(m5_10s, Sample(); data = data5_10, seed = 1)
	fit_summary(fit5_10s, [:a, :h, :sigma])
end

# ╔═╡ 24c1bc46-761c-4a29-891f-867213363188
let
	houses = ["Gryffindor", "Hufflepuff", "Ravenclaw", "Slytherin"]
	labels = [["a[$i]: $(clades[i])" for i in 1:4]; ["h[$i]: $(houses[i])" for i in 1:4]]
	cols = [["a.$i" for i in 1:4]; ["h.$i" for i in 1:4]]
	coef_plot(posterior_df(fit5_10s), cols, labels; title = "m5.10: clade (a) and house (h) coefficients")
end

# ╔═╡ Cell order:
# ╟─87ec8a7a-38c5-4f1b-a187-56471f61ac01
# ╠═0217d8d6-fad5-41df-94e3-8f7dc3883f89
# ╠═c26f9f12-ac83-46f7-b46c-6d39c585f10b
# ╠═ad749c1e-b3e8-4889-b5ae-e3a34003815e
# ╠═20e931f5-965b-4e12-943a-164c7bfe17e6
# ╠═fa9aa4e8-3967-4032-a5c4-bca70678045e
# ╟─694005d2-df03-490f-ac71-b449c8dd7b1a
# ╠═63a73ce0-c098-4bf2-942f-f5d6e64b0e1d
# ╟─26769785-f534-4d5d-aa36-0888c9739f89
# ╟─c2dbaff6-e3f3-4fcb-89c6-e931cdc8bbb9
# ╠═44e13966-49b7-48e2-b27d-03583454abf3
# ╠═5038119c-031d-40ae-a951-c6ea8eaa0ab1
# ╟─37eb04f4-8a5b-4a07-8c5f-b0e55b8215cb
# ╠═29820723-606d-4fe3-861d-486cbd8d4921
# ╠═c2ae9f52-ea70-45b8-9e6f-22407cda89ab
# ╟─565d11c2-87b3-49f2-a48f-40913bc27af3
# ╟─868b3dad-6f8a-40e5-9cf3-6f18a4a1e7d9
# ╠═12e4fa30-c5d3-4b1a-a3d8-bf799c61e497
# ╟─6a2e70fd-d7d2-484c-a92b-dda57891b1f3
# ╠═5a790520-0ca7-410d-9dbb-65f6edd092fe
# ╠═5acbad80-e131-4f3b-b27f-058bcc430120
# ╠═34f19d14-5707-42ce-9c5b-876fdfa9eafd
# ╠═f67cb8ee-2b3b-4030-8601-72d063f9e30f
# ╠═4a28fb97-7a9b-4e08-9c05-73809bc30ef3
# ╠═9dbbb2fb-0ad6-4f99-a2aa-a4395f8ebc6e
# ╟─280545f5-6e21-4bd6-9bf5-d0fb4b6a1a6c
# ╠═30e77423-5560-4f1f-a1b0-dbd4254f6b48
# ╠═39ca9bf6-11ec-4fe0-ae6e-4207f695e43f
# ╟─64ba62e8-2f1f-473f-b0c2-999d328cc2f8
# ╟─c2afc764-88f6-4912-ba75-1c17fb5e84c8
# ╠═36d2c4db-cc9d-4d58-8f71-d963488ae2c3
# ╟─04cf4407-dc57-46bf-b1ec-ac66dbaa76b7
# ╠═77b39208-9984-4ef7-adcc-7fa607175d64
# ╠═7f1de30d-e962-442b-bc1a-236511d1ab51
# ╠═24c1bc46-761c-4a29-891f-867213363188
