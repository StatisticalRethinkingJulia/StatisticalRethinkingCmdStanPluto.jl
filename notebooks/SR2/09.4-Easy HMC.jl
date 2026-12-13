### A Pluto.jl notebook ###
# v0.19.35

using Markdown
using InteractiveUtils

# ╔═╡ 09de4126-8123-4d29-9010-8f07ebae735a
using Pkg

# ╔═╡ 36f365f3-2c43-4ca4-9972-1238e55966c6
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ a9d9fd82-5466-42e8-bb5a-204a2e706462
begin
	using CairoMakie
	using StatisticalRethinkingCmdStanPlutoSupport
end

# ╔═╡ 58edee8e-fe53-47fc-9bcf-17892f419423
md" #### Julia code snippet 9.11"

# ╔═╡ 61cca41a-cbae-11ec-2d57-a927f7018fca
md" ## Chapter 9.4: Easy HMC: Stan"

# ╔═╡ 88173221-7c74-479d-b838-34c9cb610c35
html"""
<style>
	main {
		margin: 0 auto;
		max-width: 3500px;
    	padding-left: max(10px, 5%);
    	padding-right: max(10px, 37%);
	}
</style>
"""

# ╔═╡ 8d545ec8-0389-4c81-8a0d-653d35667b92
begin
	df = CSV.read(sr_datadir("rugged.csv"), DataFrame)
	dropmissing!(df, :rgdppc_2000)
	dropmissing!(df, :rugged)
	df.log_gdp = log.(df[:, :rgdppc_2000])
	df.log_gdp_s = df.log_gdp / mean(df.log_gdp)
	df.rugged_s = df.rugged / maximum(df.rugged)
	df.cid = [df.cont_africa[i] == 1 ? 1 : 2 for i in 1:size(df, 1)]
	r̄ = mean(df.rugged_s)
	describe(df[:, [:rgdppc_2000, :log_gdp, :log_gdp_s, :rugged, :rugged_s, :cid]])
end

# ╔═╡ 6da17fe3-0f54-48a2-ad34-423d9943a042
md" #### Julia code snippet 9.13"

# ╔═╡ 3c59c453-f71b-49ae-8f83-6ede555badb8
data = (N = size(df, 1), K = length(unique(df.cid)), 
		G = df.log_gdp_s, R = df.rugged_s, cid=df.cid);

# ╔═╡ cccd7792-619b-4222-bd39-f2f8f95ba440
md" #### Julia code snippets 9.14 and 9.16 (m9.1, 4 chains)"

# ╔═╡ cb19d2f8-85ac-4c86-a9ab-ea46a1084b93
stan9_1 = "
data {
	int N;
	int K;
	vector[N] G;
	vector[N] R;
	array[N] int cid;
}

parameters {
	vector[K] a;
	vector[K] b;
	real<lower=0> sigma;
}

transformed parameters {
	vector[N] mu;
	for (i in 1:N)
		mu[i] = a[cid[i]] + b[cid[i]] * (R[i] - $(r̄));
}

model {
	a ~ normal(1, 0.1);
	b ~ normal(0, 0.3);
	sigma ~ exponential(1);
	G ~ normal(mu, sigma);
}
";

# ╔═╡ 2d3a0411-e16f-4b7a-9b7d-0cc398f8de59
begin
	m9_1s = StanModel("m9.1s", stan9_1)
	fit9_1s = stan(m9_1s, Sample(); data)
	begin
		post9_1s_df = posterior_df(fit9_1s)
	end
end;

# ╔═╡ 7e5a0f6c-ce4e-47a8-96e9-8bb546a2b6ab
md" #### Julia code snippets 9.15, 9.17 and 9.18"

# ╔═╡ 706cb8f7-dfe9-4e58-98aa-fc8b313844e1
sdf = fit_summary(fit9_1s, [:a, :b, :sigma])

# ╔═╡ cbe7828e-9fec-486b-a5ec-529290c6a7d1
md" #### Julia code snippet 9.20 (trace plots)"

# ╔═╡ 3caefd4e-0b4a-45da-8e64-81381073f0c6
plot_chains(post9_1s_df, [Symbol("a.1"), Symbol("a.2")])

# ╔═╡ a8a50b3f-744b-44d7-b11f-c6718616ed62
md" #### Julia code snippet 9.21 (trace rank plot)"

# ╔═╡ 3020a796-dd21-43db-87dd-921529f67d1d
trankplot(post9_1s_df, "a.1"; n_eff=sdf[sdf.name .== "a[1]", :ESS_bulk][1])

# ╔═╡ e110f6ff-e7c9-40ef-9caa-149ba2651b70
plot_chains(post9_1s_df, [Symbol("b.1"), Symbol("b.2")])

# ╔═╡ 8024b4e5-722c-47fd-8649-34a9615305db
plot_chains(post9_1s_df, [:sigma])

# ╔═╡ Cell order:
# ╠═61cca41a-cbae-11ec-2d57-a927f7018fca
# ╠═88173221-7c74-479d-b838-34c9cb610c35
# ╠═09de4126-8123-4d29-9010-8f07ebae735a
# ╠═36f365f3-2c43-4ca4-9972-1238e55966c6
# ╠═a9d9fd82-5466-42e8-bb5a-204a2e706462
# ╟─58edee8e-fe53-47fc-9bcf-17892f419423
# ╠═8d545ec8-0389-4c81-8a0d-653d35667b92
# ╟─6da17fe3-0f54-48a2-ad34-423d9943a042
# ╠═3c59c453-f71b-49ae-8f83-6ede555badb8
# ╟─cccd7792-619b-4222-bd39-f2f8f95ba440
# ╠═cb19d2f8-85ac-4c86-a9ab-ea46a1084b93
# ╠═2d3a0411-e16f-4b7a-9b7d-0cc398f8de59
# ╟─7e5a0f6c-ce4e-47a8-96e9-8bb546a2b6ab
# ╠═706cb8f7-dfe9-4e58-98aa-fc8b313844e1
# ╟─cbe7828e-9fec-486b-a5ec-529290c6a7d1
# ╠═3caefd4e-0b4a-45da-8e64-81381073f0c6
# ╟─a8a50b3f-744b-44d7-b11f-c6718616ed62
# ╠═3020a796-dd21-43db-87dd-921529f67d1d
# ╠═e110f6ff-e7c9-40ef-9caa-149ba2651b70
# ╠═8024b4e5-722c-47fd-8649-34a9615305db
