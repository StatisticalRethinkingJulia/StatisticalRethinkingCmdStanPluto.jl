### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ a20974be-c658-11ec-3a53-a185aa9085cb
using Pkg

# ╔═╡ a280f7d2-6cda-4a71-92e5-8d2c8d0d31ef
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ 3626cf55-ee2b-4363-95ee-75f2444a1542
begin
	using CairoMakie
	using StatisticalRethinkingCmdStanPlutoSupport
end

# ╔═╡ e61d7b8e-1471-414f-a491-ecc8c103a6ad
md" #### Julia code snippets 9.22 - 9.23"

# ╔═╡ 4a6f12f9-3b83-42b5-9fed-0296a5a603c6
md" ### 09.5-Care and feeding of Markov chains"

# ╔═╡ 2409c72b-cbcc-467f-9e81-23d83d2b703a
notebook_layout(left = "max(10px, 5%)", right = "max(10px, 37%)")

# ╔═╡ d84f1487-7eec-4a09-94d5-811449380cf5
stan9_2 = "
data {
	int n;
	vector[n] y;
}
parameters {
	real alpha;
	real<lower=0> sigma;
}
model {
	real mu;
	alpha ~ normal(0, 1000);
	sigma ~ exponential(0.0001);
	mu = alpha;
	y ~ normal(mu, sigma);
}";

# ╔═╡ eece4795-f36f-4f16-8132-e1fc672ebb8e
begin
	Random.seed!(123)
	data = (n=2, y=[-1, 1])
	m9_2s = StanModel("m9.2s", stan9_2)
	res = stan(m9_2s, Sample(); data)
	begin
		sdf = fit_summary(res)
		post9_2s_df = posterior_df(res)
	end
end

# ╔═╡ f67cbc42-1132-4626-93b0-82fe381a579e
describe(post9_2s_df[:, [:alpha, :sigma]])

# ╔═╡ 0e490fd5-d7f0-4c29-8d60-226c777b7609
sdf

# ╔═╡ 1853b58c-5fc6-4b9c-9500-efb8ea5cff0f
plot_chains(post9_2s_df, [:alpha])

# ╔═╡ 90ae205a-a73b-4725-b4fd-b490c5cb01b9
trankplot(post9_2s_df, "alpha"; n_eff=sdf[sdf.name .== "alpha", :ESS_bulk][1])

# ╔═╡ 6c8ccee4-8283-42c5-9913-df031976a99e
md" #### Julia code snippet 9.24"

# ╔═╡ db7bede1-41d7-4e62-baf2-6449b3cbd45e
stan9_3 = "
data {
	int n;
	vector[n] y;
}
parameters {
	real alpha;
	real<lower=0> sigma;
}
model {
	real mu;
	alpha ~ normal(1, 10);
	sigma ~ exponential(1);
	mu = alpha;
	y ~ normal(mu, sigma);
}";

# ╔═╡ ba6d8640-b472-4ab3-8700-c80fdd59d82b
begin
	Random.seed!(123)
	m9_3s = StanModel("m9.3s", stan9_3)
	fit9_3s = stan(m9_3s, Sample(); data)
	begin
		sdf9_3s = fit_summary(fit9_3s)
		post9_3s_df = posterior_df(fit9_3s)
	end
end

# ╔═╡ 3a51c780-9cdd-4f81-96fa-85fa81bb37f5
sdf9_3s

# ╔═╡ c78b03ac-81ba-4a10-9f82-e4f6341a8d7a
describe(post9_3s_df[:, [:alpha, :sigma]])

# ╔═╡ 739831b7-27d4-4450-a3ed-8db96870e105
plot_chains(post9_3s_df, [:alpha, :sigma])

# ╔═╡ 2e06ce86-9431-4d94-94f5-eedca0d7b4b5
trankplot(post9_3s_df, "alpha"; n_eff=sdf9_3s[sdf9_3s.name .== "alpha", :ESS_bulk][1])

# ╔═╡ d3172280-cfea-4b37-891a-13082f1cb912
md" #### Julia code snippets 9.25 - 9.26"

# ╔═╡ 9eab4cb7-a30a-440c-a86a-7938df599285
stan9_4 = "
data {
	int n;
	vector[n] y;
}
parameters {
	real alpha;
	real beta;
	real<lower=0> sigma;
}
model {
	real mu;
	alpha ~ normal(0, 1000);
	beta ~ normal(0, 1000);
	sigma ~ exponential(1);
	mu = alpha + beta;
	y ~ normal(mu, sigma);
}";

# ╔═╡ d75515b0-de24-4874-8edf-df2a86f24536
begin
	# The data of R's 9.25 (set.seed(41)). In Julia: y = rand(Normal(0, 1), 100)
	data9_4s = (n = 100, y = [
		-0.7944, 0.1973, 1.0017, 1.2888, 0.9058, 0.4937, 0.5993, -1.5796, 1.0006, 2.1880,
		-1.2093, -0.5873, 1.0561, -0.3166, -0.0545, 0.3298, 0.6631, 0.8783, 0.2029, 2.2744,
		-0.8993, 2.1395, -1.1660, -0.0471, 0.4159, 1.7201, -0.7844, -1.3039, -0.4520, -1.7740,
		-0.0502, -1.0375, 0.6222, 0.1272, -1.7409, -0.5732, 0.9119, 1.2344, 0.6612, -0.8611,
		-0.5330, 0.3208, -0.0045, 1.5982, 1.3274, -0.1192, 0.0816, -0.0198, -0.8252, 0.7017,
		-0.1961, -0.1578, 0.2235, 0.3050, 1.3689, -1.3885, -1.6444, 1.4261, 0.0966, 0.3123,
		0.8818, 0.8989, 1.5031, 0.5051, -0.3410, 1.3732, 0.8188, 1.4257, 2.1958, -0.8957,
		-1.6902, -0.4674, -0.3599, 0.7462, 0.1687, 1.6502, 0.0335, -1.0325, -0.6324, 0.5781,
		1.8417, -0.0580, -0.2571, -2.1667, 0.1099, 1.3147, -0.8927, -1.0437, -0.5419, -0.3307,
		1.6720, -1.0527, 0.0808, 0.7032, 1.5114, 0.0008, 1.4315, -1.1117, 0.5684, 1.3377
	])
	m9_4s = StanModel("m9.4s", stan9_4)
	fit9_4s = stan(m9_4s, Sample(); data=data9_4s)
	begin
		sdf9_4s = fit_summary(fit9_4s)
		post9_4s_df = posterior_df(fit9_4s)
	end
end

# ╔═╡ dfd5f45c-a913-4f43-b8f9-1f03643a97ca
sdf9_4s

# ╔═╡ 0162ead7-e9d7-4ddf-a453-9a9f1285fc31
describe(post9_4s_df[:, [:alpha, :beta, :sigma]])

# ╔═╡ cc947268-ef10-46f6-8bdf-6d2b42a70e10
plot_chains(post9_4s_df, [:alpha, :beta, :sigma])

# ╔═╡ 2dda23d9-d1b5-428e-b2e6-30692624d537
trankplot(post9_4s_df, "alpha"; n_eff=sdf9_4s[sdf9_4s.name .== "alpha", :ESS_bulk][1])

# ╔═╡ 3206f276-877c-4f87-961b-3e7f22f351c9
trankplot(post9_4s_df, "beta"; n_eff=sdf9_4s[sdf9_4s.name .== "beta", :ESS_bulk][1])

# ╔═╡ b55ecf3f-5d68-4a89-b89d-6420bcee0fd0
md" #### Julia code snippet 9.27"

# ╔═╡ 46ab44f5-26ae-4b2c-865e-0f0860e52a17
stan9_5 = "
data {
	int n;
	vector[n] y;
}
parameters {
	real alpha;
	real beta;
	real<lower=0> sigma;
}
model {
	real mu;
	alpha ~ normal(0, 10);
	beta ~ normal(0, 10);
	sigma ~ exponential(1);
	mu = alpha + beta;
	y ~ normal(mu, sigma);
}";

# ╔═╡ b9abe548-82fd-4e6e-aede-a91d19ce04d3
begin
	# Re-use data from m9_4s
	m9_5s = StanModel("m9.5s", stan9_5)
	fit9_5s = stan(m9_5s, Sample(); data=data9_4s)
	begin
		sdf9_5s = fit_summary(fit9_5s)
		post9_5s_df = posterior_df(fit9_5s)
	end
end

# ╔═╡ 14b8e07c-a427-4ed5-93a2-22ea6b9a6d47
sdf9_5s

# ╔═╡ 4bfb188a-486c-42b8-9d47-d9eebdcb1e3d
describe(post9_5s_df[:, [:alpha, :beta, :sigma]])

# ╔═╡ 213010f0-aaa7-423a-bcff-4dfe6bbc34cd
plot_chains(post9_5s_df, [:alpha, :beta, :sigma])

# ╔═╡ e4b85093-d7ca-4323-959a-0a4e12769a65
trankplot(post9_5s_df, "alpha"; n_eff=sdf9_5s[sdf9_5s.name .== "alpha", :ESS_bulk][1])

# ╔═╡ 0357d1e0-d0ef-40c5-860e-7fc788dc0386
md" #### Julia code snippet 9.28"

# ╔═╡ 3f363e0d-c538-4e75-8448-6953937aa1e8
md" A Cauchy distribution has no mean: its tails are so thick that the chain for `b` makes an occasional huge jump."

# ╔═╡ de5af942-5c3f-4e28-a459-86244e8a105e
stan9_cauchy = "
parameters {
	real a;
	real b;
}
model {
	a ~ normal(0, 1);
	b ~ cauchy(0, 1);
}";

# ╔═╡ 1c3da6a0-5b21-4f00-8044-0a6c1d6c88a5
begin
	fit9_cauchy = stan(StanModel("m9.cauchy", stan9_cauchy), Sample(); num_chains = 1, seed = 1)
	post9_cauchy_df = posterior_df(fit9_cauchy)
	describe(post9_cauchy_df[:, [:a, :b]])
end

# ╔═╡ 2142c3f0-fba4-4cc0-a299-9f52128ee389
plot_chains(post9_cauchy_df, [:a, :b]; no_of_chains = 1)

# ╔═╡ 710e2e64-e7ab-414b-986a-6e80503972e9
md" #### Julia code snippets 9.29 - 9.30"

# ╔═╡ 1c4cf67f-3835-4642-a08a-eb6fea16a7c6
md" The leg length data of chapter 6 (R's data of snippet 6.2). With both legs in the model, `bl` and `br` are only identified through their sum. In m5.8s2 `br` must be positive: cutting off the negative values of `br` also cuts off the large positive values of `bl`, because only their sum is identified."

# ╔═╡ 6bb7b2cf-c59b-4fc0-8274-ef84eb8626c3
begin
	# The legs of R's 6.2 (set.seed(909)), as in 06.1. In Julia:
	#   height = rand(Normal(10, 2), N)
	#   leg_prop = rand(Uniform(0.4, 0.5), N)
	#   leg_left = leg_prop .* height .+ rand(Normal(0, 0.02), N)
	#   leg_right = leg_prop .* height .+ rand(Normal(0, 0.02), N)
	legs = DataFrame(
		height = [
			5.9314, 6.5130, 9.3466, 9.2330, 10.3571, 10.0889, 13.0530, 7.4984, 13.8109, 7.3291,
			12.6193, 12.6839, 12.0661, 10.0580, 12.4272, 16.4488, 9.9373, 10.5750, 12.3254, 9.5554,
			11.3322, 10.6200, 12.0111, 14.9009, 11.4281, 7.0311, 6.6717, 9.6285, 9.2659, 12.3972,
			12.3226, 11.8763, 11.0426, 9.2102, 9.7626, 9.6968, 9.5879, 8.5715, 7.6498, 7.9887,
			8.8640, 9.1135, 10.3586, 9.6793, 11.2501, 8.3595, 5.2620, 12.2680, 11.0090, 10.8073,
			8.6965, 9.7610, 11.8164, 9.3016, 11.4444, 10.2288, 8.2720, 6.9790, 9.6217, 9.3308,
			8.2188, 10.2545, 9.0386, 9.7096, 9.2949, 15.9634, 11.3507, 4.5749, 10.8662, 12.9151,
			11.7985, 11.4393, 7.1631, 7.8343, 9.8996, 8.5938, 11.4705, 7.9287, 8.8618, 13.0615,
			10.1090, 8.8756, 9.1265, 8.9475, 8.9409, 9.4044, 11.1337, 8.9073, 9.3540, 12.3099,
			8.8653, 12.1254, 7.9350, 12.2248, 8.6494, 8.4049, 11.6589, 11.8639, 7.5047, 7.6179
		],
		leg_left = [
			2.6794, 2.6764, 3.9272, 3.9642, 4.4276, 4.9566, 5.4042, 3.5394, 6.3003, 3.2309,
			5.1276, 5.3596, 5.7411, 4.3292, 5.9110, 7.1533, 4.6818, 4.2340, 5.5631, 4.4070,
			4.6114, 4.4630, 5.7848, 6.7927, 5.4999, 3.3519, 2.7262, 4.6134, 4.2389, 6.0552,
			6.1240, 4.7388, 5.2097, 3.7800, 4.5099, 4.7704, 4.3984, 3.4732, 3.4057, 3.4715,
			4.3287, 4.1707, 4.5685, 4.6876, 5.4292, 3.8902, 2.3868, 5.8935, 4.7489, 5.2571,
			3.6500, 3.9021, 5.6453, 4.0293, 4.8125, 5.0590, 3.3313, 3.3701, 4.5076, 3.7569,
			3.6769, 4.2330, 4.0213, 4.5663, 4.3649, 7.6149, 5.1165, 2.1389, 4.7159, 5.5384,
			5.7450, 5.5426, 3.2862, 3.3687, 4.8548, 4.0920, 5.0077, 3.6537, 4.3313, 6.1786,
			4.3993, 4.1362, 3.7110, 4.0133, 4.0039, 4.5967, 5.4507, 4.3793, 4.6821, 5.0502,
			4.2811, 5.1548, 3.5500, 5.2404, 3.7301, 3.7680, 5.4390, 5.6353, 3.0368, 3.2716
		],
		leg_right = [
			2.7093, 2.6800, 3.9849, 3.9934, 4.4188, 4.9719, 5.3992, 3.5792, 6.2982, 3.2741,
			5.1321, 5.3663, 5.7482, 4.3231, 5.9218, 7.1455, 4.6988, 4.2632, 5.5308, 4.3871,
			4.6381, 4.4589, 5.7974, 6.7692, 5.5097, 3.2985, 2.7310, 4.6125, 4.2552, 6.0290,
			6.1642, 4.7102, 5.1530, 3.7444, 4.5072, 4.7542, 4.3883, 3.4611, 3.3835, 3.4762,
			4.3321, 4.1958, 4.5343, 4.6871, 5.4237, 3.8946, 2.3890, 5.8820, 4.7636, 5.2533,
			3.6539, 3.9074, 5.6544, 4.0114, 4.8174, 5.0581, 3.3681, 3.4040, 4.4965, 3.7606,
			3.6799, 4.2183, 4.0198, 4.5418, 4.4069, 7.6350, 5.1461, 2.1113, 4.7160, 5.5331,
			5.7385, 5.5528, 3.2819, 3.4354, 4.8419, 4.0502, 4.9733, 3.6411, 4.3281, 6.1854,
			4.3967, 4.1436, 3.6814, 4.0162, 4.0085, 4.5784, 5.4405, 4.3401, 4.6650, 5.0639,
			4.2944, 5.1709, 3.5680, 5.2624, 3.7679, 3.7926, 5.4002, 5.6413, 3.0196, 3.2464
		])
	data_legs = (N = nrow(legs), height = legs.height, leg_left = legs.leg_left, leg_right = legs.leg_right)
end;

# ╔═╡ 1f4bf89a-3bc7-4ad6-91ab-a6218887264c
stan5_8s = "
data {
	int N;
	vector[N] height;
	vector[N] leg_left;
	vector[N] leg_right;
}
parameters {
	real a;
	real bl;
	real br;
	real<lower=0> sigma;
}
model {
	a ~ normal(10, 100);
	bl ~ normal(2, 10);
	br ~ normal(2, 10);
	sigma ~ exponential(1);
	height ~ normal(a + bl * leg_left + br * leg_right, sigma);
}";

# ╔═╡ 43a811e1-5c5e-4e81-95c5-d39fc9fdb169
# m5.8s2: the same model with `br` constrained to be positive
stan5_8s2 = replace(stan5_8s, "real br;" => "real<lower=0> br;");

# ╔═╡ 2e4c372d-1ff6-4ec3-8b8b-4cf009c97b40
begin
	init_legs = (a = 10.0, bl = 0.0, br = 0.1, sigma = 1.0)
	fit5_8s = stan(StanModel("m5.8s", stan5_8s), Sample(); data = data_legs, init = init_legs, seed = 1)
	fit5_8s2 = stan(StanModel("m5.8s2", stan5_8s2), Sample(); data = data_legs, init = init_legs, seed = 1)
	post5_8s_df = posterior_df(fit5_8s)
	post5_8s2_df = posterior_df(fit5_8s2)
	[model_summary(post5_8s_df, [:a, :bl, :br, :sigma]), model_summary(post5_8s2_df, [:a, :bl, :br, :sigma])]
end

# ╔═╡ e8748112-ecbc-45b5-bf0a-720e12645994
let
	f = Figure(; size = default_figure_resolution)
	for (i, par) in enumerate([:bl, :br])
		ax = Axis(f[1, i]; title = String(par), xlabel = "value", ylabel = "density")
		density!(ax, post5_8s_df[:, par]; color = (:darkblue, 0.4), label = "m5.8s")
		density!(ax, post5_8s2_df[:, par]; color = (:darkred, 0.4), label = "m5.8s2 (br > 0)")
		i == 1 && axislegend(ax)
	end
	f
end

# ╔═╡ Cell order:
# ╟─4a6f12f9-3b83-42b5-9fed-0296a5a603c6
# ╠═2409c72b-cbcc-467f-9e81-23d83d2b703a
# ╠═a20974be-c658-11ec-3a53-a185aa9085cb
# ╠═a280f7d2-6cda-4a71-92e5-8d2c8d0d31ef
# ╠═3626cf55-ee2b-4363-95ee-75f2444a1542
# ╟─e61d7b8e-1471-414f-a491-ecc8c103a6ad
# ╠═d84f1487-7eec-4a09-94d5-811449380cf5
# ╠═eece4795-f36f-4f16-8132-e1fc672ebb8e
# ╠═f67cbc42-1132-4626-93b0-82fe381a579e
# ╠═0e490fd5-d7f0-4c29-8d60-226c777b7609
# ╠═1853b58c-5fc6-4b9c-9500-efb8ea5cff0f
# ╠═90ae205a-a73b-4725-b4fd-b490c5cb01b9
# ╟─6c8ccee4-8283-42c5-9913-df031976a99e
# ╠═db7bede1-41d7-4e62-baf2-6449b3cbd45e
# ╠═ba6d8640-b472-4ab3-8700-c80fdd59d82b
# ╠═3a51c780-9cdd-4f81-96fa-85fa81bb37f5
# ╠═c78b03ac-81ba-4a10-9f82-e4f6341a8d7a
# ╠═739831b7-27d4-4450-a3ed-8db96870e105
# ╠═2e06ce86-9431-4d94-94f5-eedca0d7b4b5
# ╟─d3172280-cfea-4b37-891a-13082f1cb912
# ╠═9eab4cb7-a30a-440c-a86a-7938df599285
# ╠═d75515b0-de24-4874-8edf-df2a86f24536
# ╠═dfd5f45c-a913-4f43-b8f9-1f03643a97ca
# ╠═0162ead7-e9d7-4ddf-a453-9a9f1285fc31
# ╠═cc947268-ef10-46f6-8bdf-6d2b42a70e10
# ╠═2dda23d9-d1b5-428e-b2e6-30692624d537
# ╠═3206f276-877c-4f87-961b-3e7f22f351c9
# ╟─b55ecf3f-5d68-4a89-b89d-6420bcee0fd0
# ╠═46ab44f5-26ae-4b2c-865e-0f0860e52a17
# ╠═b9abe548-82fd-4e6e-aede-a91d19ce04d3
# ╠═14b8e07c-a427-4ed5-93a2-22ea6b9a6d47
# ╠═4bfb188a-486c-42b8-9d47-d9eebdcb1e3d
# ╠═213010f0-aaa7-423a-bcff-4dfe6bbc34cd
# ╠═e4b85093-d7ca-4323-959a-0a4e12769a65
# ╟─0357d1e0-d0ef-40c5-860e-7fc788dc0386
# ╟─3f363e0d-c538-4e75-8448-6953937aa1e8
# ╠═de5af942-5c3f-4e28-a459-86244e8a105e
# ╠═1c3da6a0-5b21-4f00-8044-0a6c1d6c88a5
# ╠═2142c3f0-fba4-4cc0-a299-9f52128ee389
# ╟─710e2e64-e7ab-414b-986a-6e80503972e9
# ╟─1c4cf67f-3835-4642-a08a-eb6fea16a7c6
# ╠═6bb7b2cf-c59b-4fc0-8274-ef84eb8626c3
# ╠═1f4bf89a-3bc7-4ad6-91ab-a6218887264c
# ╠═43a811e1-5c5e-4e81-95c5-d39fc9fdb169
# ╠═2e4c372d-1ff6-4ec3-8b8b-4cf009c97b40
# ╠═e8748112-ecbc-45b5-bf0a-720e12645994
