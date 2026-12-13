### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 16ddb41a-fc59-11ea-1631-153e3466c75c
using Pkg

# ╔═╡ 76b6ce64-9f9b-48fa-8ef4-8ee1a0723bf0
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ d65dd2b2-fc58-11ea-2300-4db47ec9a789
begin
	# Notebook specific
	using GLM
	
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

# ╔═╡ 926ef957-0e39-403f-8eb4-a7f3824e74bc
md" ## 6.2 Post-treatment bias."

# ╔═╡ 234d835c-b651-4b16-9f2e-986eda90a1a8
md" ##### Set page layout for notebook."

# ╔═╡ fbc882d4-18b0-4f08-a1b1-ec4c4f78635d
html"""
<style>
	main {
		margin: 0 auto;
		max-width: 3500px;
    	padding-left: max(5px, 3%);
    	padding-right: max(5px, 30%);
	}
</style>
"""


# ╔═╡ 39d7aa5c-e2d7-454d-b738-713224adb209
md" ## Julia code snippet 6.13"

# ╔═╡ e83fb187-b43e-427e-b3f4-998be3dfe877
let
	# The data of R's 6.13, copied from R 4.6 (set.seed(71) can't be reproduced in Julia)
	# R: set.seed(71); h0 <- rnorm(N, 10, 2); fungus <- rbinom(N, 1, 0.5 - treatment*0.4); h1 <- h0 + rnorm(N, 5 - 3*fungus)
	N_plants = 100
	h0 = [
		9.136316, 9.105626, 9.042855, 10.834291, 9.164199, 7.625672, 7.855429, 12.006568, 7.783043, 12.526861,
		10.585901, 11.096550, 8.266690, 9.579474, 8.945670, 6.757244, 11.657870, 11.562659, 9.782177, 9.848021,
		9.370316, 6.427792, 9.519831, 10.236252, 6.486194, 6.035933, 10.525574, 13.348238, 9.879829, 10.812460,
		10.801174, 7.007481, 9.123739, 10.139669, 9.978441, 9.441272, 12.970572, 12.886556, 12.380928, 10.414104,
		8.934501, 11.738026, 5.592808, 8.018580, 9.564466, 7.545683, 10.249442, 9.475606, 7.982438, 9.932372,
		7.514281, 14.179036, 12.472595, 9.540242, 9.095851, 12.758704, 11.851902, 12.671088, 10.448354, 7.584858,
		14.182318, 10.335658, 12.486711, 16.251765, 13.909934, 9.530831, 8.773060, 9.706493, 9.609992, 12.288041,
		10.783307, 11.935213, 8.932954, 8.235359, 11.186016, 7.211482, 9.171769, 12.164331, 8.688027, 10.028956,
		8.601324, 12.362746, 10.071638, 12.026649, 9.338934, 12.588285, 10.562037, 11.036701, 9.555400, 13.165464,
		9.227042, 6.675259, 5.818838, 9.724274, 11.944584, 6.781211, 9.015878, 5.811263, 8.209360, 9.948589]
	treatment = repeat([0, 1]; inner = N_plants ÷ 2)
	fungus = [
		0, 0, 0, 0, 1, 0, 1, 0, 1, 0,
		1, 0, 1, 0, 0, 0, 1, 0, 1, 1,
		0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
		1, 1, 0, 0, 1, 0, 0, 1, 1, 0,
		0, 1, 1, 1, 1, 1, 0, 0, 0, 0,
		0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
	h1 = [
		14.345788, 15.623924, 14.386665, 15.837422, 11.469124, 11.107757, 10.719927, 17.860526, 9.647720, 16.472809,
		12.500246, 15.689399, 10.779174, 15.978794, 13.689700, 12.274612, 14.612659, 15.746473, 11.419430, 11.260161,
		13.764445, 11.071513, 14.866884, 14.804618, 10.923358, 10.551913, 11.066042, 18.521596, 15.492026, 16.408409,
		12.446595, 9.157068, 13.158071, 14.098734, 10.751478, 16.434371, 17.410952, 16.737634, 14.347588, 15.632942,
		13.390932, 13.600482, 6.057598, 10.700429, 12.211672, 7.936819, 14.425274, 13.921112, 12.447915, 15.617196,
		13.128628, 17.958292, 14.950532, 16.240725, 14.788849, 16.181501, 17.455585, 15.896264, 17.626031, 11.690800,
		17.702500, 17.300716, 18.056423, 21.979133, 18.448249, 15.777977, 13.765626, 15.268086, 12.248596, 17.805365,
		15.469561, 16.178844, 15.213742, 12.823000, 16.444509, 12.212834, 14.381935, 17.000799, 13.992590, 13.187817,
		13.842718, 17.769125, 14.237424, 18.300570, 14.808016, 17.273129, 15.476398, 17.298185, 15.878521, 17.903015,
		16.381273, 13.632934, 9.213313, 16.921325, 16.351148, 12.058563, 13.764293, 11.799564, 12.804295, 13.653099]
	global df = DataFrame(; h0, h1, treatment, fungus)
	describe(df)
end

# ╔═╡ e07e83b4-b338-4481-880a-330e55e2e041
md" ## Julia code snippet 6.14"

# ╔═╡ b1cd8dce-580c-43bf-a8b9-9b16b6685343
let
	sim_p = rand(LogNormal(0, 0.25), 10000)
	describe(DataFrame(sim_p = sim_p))
end

# ╔═╡ 9dd4d597-938a-4dc2-9194-793bc790bf03
data = Dict(
  :N => nrow(df),
  :h0 => df[:, :h0],
  :h1 => df[:, :h1],
  :fungus => df[:, :fungus],
  :treatment => df[:, :treatment]
);

# ╔═╡ 5280379b-4ab2-4faa-9590-c86cb511be5a
md" ## Julia code snippet 6.15"

# ╔═╡ 8b924c58-5c42-4c54-89ad-7068108da47e
stan6_6 = "
data {
	int <lower=1> N;
	vector[N] h0;
	vector[N] h1;
}
parameters{
	real<lower=0> p;
	real<lower=0> sigma;
}
model {
	vector[N] mu;
	p ~ lognormal(0, 0.25);
	sigma ~ exponential(1);
	mu = h0 * p;
	h1 ~ normal(mu, sigma);
}
";

# ╔═╡ 77314c2b-4a4f-4093-a9b6-1705a39a1b51
begin
	m6_6s = StanModel("m6.6s", stan6_6)
	fit6_6s = stan(m6_6s, Sample(); data)
	fit_summary(fit6_6s, [:p, :sigma])
end

# ╔═╡ e3d37e82-f64c-4cb3-b386-a9c0ad4c6355
md" ## Julia code snippet 6.16"

# ╔═╡ c2405b1e-9821-45d8-bb36-fc6b53b7e86f
stan6_7 = "
data {
  int <lower=1> N;
  vector[N] h0;
  vector[N] h1;
  vector[N] treatment;
  vector[N] fungus;
}
parameters{
  real a;
  real bt;
  real bf;
  real<lower=0> sigma;
}
model {
  vector[N] mu;
  vector[N] p;
  a ~ lognormal(0, 0.2);
  bt ~ normal(0, 0.5);
  bf ~ normal(0, 0.5);
  sigma ~ exponential(1);
  for ( i in 1:N ) {
    p[i] = a + bt*treatment[i] + bf*fungus[i];
    mu[i] = h0[i] * p[i];
  }
  h1 ~ normal(mu, sigma);
}
";

# ╔═╡ f7dc2040-d426-48f9-88a3-d5597974baaf
begin
	m6_7s = StanModel("m6.7s", stan6_7)
	fit6_7s = stan(m6_7s, Sample(); data)
	fit_summary(fit6_7s, [:a, :bt, :bf, :sigma])
end

# ╔═╡ fa82efa6-54a3-483e-a839-69fdfbe7f060
begin
	post6_7s_df = posterior_df(fit6_7s)
	ms6_7s = model_summary(post6_7s_df, [:a, :bt, :bf, :sigma])
end

# ╔═╡ 8a89c661-d627-41fb-817c-42d0690db224
begin
	(s1, p1) = plot_model_coef([fit6_7s], [:a, :bt, :bf, :sigma])
	p1
end

# ╔═╡ 62c9227f-7c4c-4a61-8749-6876a768e91e
md" ## Julia code snippet 6.17"

# ╔═╡ 6152acf1-7099-461a-a79f-173e1dd8e0f5
stan6_8 = "
data {
  int <lower=1> N;
  vector[N] h0;
  vector[N] h1;
  vector[N] treatment;
}
parameters{
  real a;
  real bt;
  real<lower=0> sigma;
}
model {
  vector[N] mu;
  vector[N] p;
  a ~ lognormal(0, 0.2);
  bt ~ normal(0, 0.5);
  sigma ~ exponential(1);
  for ( i in 1:N ) {
    p[i] = a + bt*treatment[i];
    mu[i] = h0[i] * p[i];
  }
  h1 ~ normal(mu, sigma);
}
";

# ╔═╡ 0b720de7-310e-433e-a97f-12835b1b6477
begin
	m6_8s = StanModel("m6.8s", stan6_8)
	fit6_8s = stan(m6_8s, Sample(); data)
	fit_summary(fit6_8s, [:a, :bt, :bf, :sigma])
end

# ╔═╡ b8628094-8f6b-4912-be22-0530962c30e8
begin
	post6_8s_df = posterior_df(fit6_8s)
	ms6_8s = model_summary(post6_8s_df, [:a, :bt, :sigma])
end

# ╔═╡ 0ecaf376-4b49-403d-b217-512cc9c30d67
let
	begin
		(s1, p1) = plot_model_coef([fit6_7s, fit6_8s], [:a, :bt, :bf, :sigma])
		p1
	end
end

# ╔═╡ 02e20922-0b13-44d3-a1c4-a5a6943fa305
md" ## Julia code snippet 6.18"

# ╔═╡ b97369d3-9101-4cc9-8d84-59035ed71b66
begin
	df_plants = copy(df)
	rename_dict = Dict(:treatment => :t, :fungus => :f)
	rename!(df_plants, rename_dict)
end

# ╔═╡ b762aab9-d3cd-4de3-aabb-5d927313e92f


# ╔═╡ 8df4dd7d-f616-42fc-af05-8f461d76c319
let
	g_dot_str = "DiGraph plant {h0 -> h1; f -> h1; t -> f;}"
	global dag_plants_1 = create_fci_dag("dag_plants", df_plants, g_dot_str)
	gvplot(dag_plants_1)
end

# ╔═╡ 3ea504e0-31fe-4474-8741-db4b9e819db7
md" ## Julia code snippet 6.19"

# ╔═╡ 0a480024-f15d-4561-a7b1-b75b0dba2282
implied_independencies(DAG("dag{ H_0 -> H_1; F -> H_1; T -> F }"))

# ╔═╡ fb182c11-afa8-48ad-b9a9-acd6feca7faa
md" The same, one by one with `dsep()`:"

# ╔═╡ dbcfb526-5df1-4b62-b333-295f4c5414ce
dsep(dag_plants_1, :f, :h0)

# ╔═╡ 8ea6025b-dafd-40cb-be7f-90a591b65404
dsep(dag_plants_1, :t, :h0)

# ╔═╡ f8af2b9d-636c-41b3-8be4-b2b2320f9c8e
dsep(dag_plants_1, :t, :h1)

# ╔═╡ 467d5acb-1bca-407d-863e-d7258f002347
dsep(dag_plants_1, :t, :h1, [:f])

# ╔═╡ 1a2a51c7-5f7c-4ec5-8cb7-84eee88d6e39
md" ## Julia code snippet 6.20"

# ╔═╡ b9423001-0970-4b11-8ced-64cbb2e3b0d4
let
	N = 1000
	global df2 = DataFrame(
	  :h0 => rand(Normal(10, 2), N),
	  :t => vcat(zeros(Int, Int(N/2)), ones(Int, Int(N/2)))
	);
	m = rand(Bernoulli(), N)
	df2.m = [x == true ? 1 : 0 for x in m]
	df2.f = [rand(Binomial(1, 0.5 - 0.4 * df2[i, :t] + 0.4 * df2[i, :m]), 1)[1] for i in 1:N]
	df2.h1 = [df2[i, :h0] + rand(Normal(5 - 3 * df2[i, :m]), 1)[1] for i in 1:N]
	describe(df2)
end

# ╔═╡ 1fe1fb6c-68dc-481a-a70b-04e1e1df6fd4
let
	g_dot_str = "DiGraph plant_2 {h0 -> h1; t -> f;}"
	dag_plants_2 = create_fci_dag("dag_plants_2", df2, g_dot_str);
	gvplot(dag_plants_2; title_g="Observed model")
end

# ╔═╡ 2ddcd39f-6318-42cc-aad1-99c414536c7c
let
	g_dot_str = "DiGraph plant_2 {h0 -> h1; t -> f;}"
	dag_plants_2 = create_pcalg_gauss_dag("dag_plants_2", df2, g_dot_str);
	gvplot(dag_plants_2; title_g="Observed model")
end

# ╔═╡ Cell order:
# ╟─926ef957-0e39-403f-8eb4-a7f3824e74bc
# ╟─234d835c-b651-4b16-9f2e-986eda90a1a8
# ╠═fbc882d4-18b0-4f08-a1b1-ec4c4f78635d
# ╠═16ddb41a-fc59-11ea-1631-153e3466c75c
# ╠═76b6ce64-9f9b-48fa-8ef4-8ee1a0723bf0
# ╠═d65dd2b2-fc58-11ea-2300-4db47ec9a789
# ╟─39d7aa5c-e2d7-454d-b738-713224adb209
# ╠═e83fb187-b43e-427e-b3f4-998be3dfe877
# ╟─e07e83b4-b338-4481-880a-330e55e2e041
# ╠═b1cd8dce-580c-43bf-a8b9-9b16b6685343
# ╠═9dd4d597-938a-4dc2-9194-793bc790bf03
# ╟─5280379b-4ab2-4faa-9590-c86cb511be5a
# ╠═8b924c58-5c42-4c54-89ad-7068108da47e
# ╠═77314c2b-4a4f-4093-a9b6-1705a39a1b51
# ╟─e3d37e82-f64c-4cb3-b386-a9c0ad4c6355
# ╠═c2405b1e-9821-45d8-bb36-fc6b53b7e86f
# ╠═f7dc2040-d426-48f9-88a3-d5597974baaf
# ╠═fa82efa6-54a3-483e-a839-69fdfbe7f060
# ╠═8a89c661-d627-41fb-817c-42d0690db224
# ╟─62c9227f-7c4c-4a61-8749-6876a768e91e
# ╠═6152acf1-7099-461a-a79f-173e1dd8e0f5
# ╠═0b720de7-310e-433e-a97f-12835b1b6477
# ╠═b8628094-8f6b-4912-be22-0530962c30e8
# ╠═0ecaf376-4b49-403d-b217-512cc9c30d67
# ╟─02e20922-0b13-44d3-a1c4-a5a6943fa305
# ╠═b97369d3-9101-4cc9-8d84-59035ed71b66
# ╠═b762aab9-d3cd-4de3-aabb-5d927313e92f
# ╠═8df4dd7d-f616-42fc-af05-8f461d76c319
# ╟─3ea504e0-31fe-4474-8741-db4b9e819db7
# ╠═0a480024-f15d-4561-a7b1-b75b0dba2282
# ╟─fb182c11-afa8-48ad-b9a9-acd6feca7faa
# ╠═dbcfb526-5df1-4b62-b333-295f4c5414ce
# ╠═8ea6025b-dafd-40cb-be7f-90a591b65404
# ╠═f8af2b9d-636c-41b3-8be4-b2b2320f9c8e
# ╠═467d5acb-1bca-407d-863e-d7258f002347
# ╟─1a2a51c7-5f7c-4ec5-8cb7-84eee88d6e39
# ╠═b9423001-0970-4b11-8ced-64cbb2e3b0d4
# ╠═1fe1fb6c-68dc-481a-a70b-04e1e1df6fd4
# ╠═2ddcd39f-6318-42cc-aad1-99c414536c7c
