### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 7acf1b33-5779-498a-b2f0-f1746a699784
md" ## 7.4 - Predicting predictive accuracy and 7.5 - Model comparison."

# ╔═╡ 3b79d14f-e3d0-4705-b8fe-39f65c472b5e
md" ##### Used packages in this notebook."

# ╔═╡ 4cad09ca-3ebb-4b47-8c43-28e7cae1f9ad
using Pkg

# ╔═╡ 701bcd72-463a-4205-8a36-c9455d88cc7e
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ 4064352b-9204-4a26-ae94-3f6d1f2ac52a
begin
	# Graphics related
	using CairoMakie

	# Support functions, data and CmdStan.jl
	using StatisticalRethinkingCmdStanPlutoSupport
	import StatsFuns: logsumexp
end

# ╔═╡ 1c125173-d4a9-48f3-aad1-a2bc2b1cf6d2
md" ##### Set page layout for notebook."

# ╔═╡ 5e6c2ea5-ca1b-481f-a77a-1c8e1e9e3982
notebook_layout()

# ╔═╡ b8d08e64-220e-43a5-8db0-548d6fd7af41
md" ## 7.4 - Predicting predictive accuracy."

# ╔═╡ cd1551ab-50d2-43bd-9e17-dfd235f8c2f9
md" #### Julia code snippet 7.19"

# ╔═╡ 68a08bd6-709e-4d6e-a11c-f0f6325ef402
cars = CSV.read(sr_datadir("cars.csv"), DataFrame)

# ╔═╡ 21f49414-da93-40c7-9baf-0e24e5b47e16
stan7_19 = "
data {
    int N;
    vector[N] speed;
    vector[N] dist;
}
parameters {
    real a;
    real b;
    real<lower=0> sigma;
}
model {
    a ~ normal(0, 100);
    b ~ normal(0, 10);
    sigma ~ exponential(1);
    dist ~ normal(a + b * speed, sigma);
}
";

# ╔═╡ 330f0f3b-cb14-49f9-a84f-0169caeba19d
begin
	m7_19s = StanModel("m7.19s", stan7_19)
	q7_19s = quap(m7_19s; data = (N = nrow(cars), speed = cars.speed, dist = cars.dist), seed = 94, draws = 1000,
		init = (a = 0.0, b = 1.0, sigma = 10.0))
	post7_19s = posterior_df(q7_19s)
	model_summary(post7_19s, [:a, :b, :sigma])
end

# ╔═╡ 737d4e11-3f8e-42be-b0fa-02c2dfaa5a18
md" #### Julia code snippet 7.20"

# ╔═╡ f00675d6-5116-435d-84df-85f1cb38882e
md" The log likelihood of each observation (rows) for each of the 1000 draws (columns)."

# ╔═╡ f8f1f91c-4bc8-47d4-903e-82d5da586729
begin
	n_samples = nrow(post7_19s)
	logprob = [logpdf(Normal(r.a + r.b * s, r.sigma), d) for (s, d) in zip(cars.speed, cars.dist), r in eachrow(post7_19s)]
	size(logprob)
end

# ╔═╡ dc99445a-4f93-4cc0-b14c-7ac4bfab5da2
md" #### Julia code snippet 7.21"

# ╔═╡ 483415c3-674d-4c38-bb94-d569448d0285
begin
	n_cases = nrow(cars)
	lppd_cars = [logsumexp(logprob[i, :]) - log(n_samples) for i in 1:n_cases]
end;

# ╔═╡ 89bc9db5-4aa0-486f-8775-2305ce5b4810
md" #### Julia code snippet 7.22"

# ╔═╡ e27d60b1-308f-42b4-a5b9-cfac77fab357
pWAIC = [var(logprob[i, :]) for i in 1:n_cases];

# ╔═╡ 9e9ceb04-2c67-4246-b6a1-8f89845073b7
md" #### Julia code snippet 7.23"

# ╔═╡ 832216dc-a4e4-4cf5-9392-e3f36bd118ed
-2 * (sum(lppd_cars) - sum(pWAIC))

# ╔═╡ ba13d153-dfab-426f-beb3-92ce3e531648
md" #### Julia code snippet 7.24"

# ╔═╡ 924a7df6-6412-40b2-83af-825c6416c7f6
begin
	waic_vec = -2 .* (lppd_cars .- pWAIC)
	sqrt(n_cases * var(waic_vec))
end

# ╔═╡ 88984a73-8a57-46b2-b05b-5ae96225323f
md" `waic()` from StatisticalRethinkingCmdStanPlutoSupport does the same, from a matrix with one row per draw. Its penalty divides by the number of draws, as R's `rethinking` does, so it differs slightly from the result above."

# ╔═╡ c0eecc7b-b085-4676-b9a2-26692160a0d3
waic(logprob')

# ╔═╡ b15ceb20-eaf7-4a8b-b79e-a10ac37db5d2
md" ## 7.5 - Model comparison."

# ╔═╡ f3be9453-af18-4664-83d3-820952e351af
md" #### The fungus data and models of chapter 6 (Julia code snippets 6.13, 6.15 - 6.17)"

# ╔═╡ a110257b-fc37-4dfc-ba16-7c6e08b40c14
md" Julia's random numbers differ from R's, so the simulated plants are copied from R (`set.seed(71)`, snippet 6.13). With the same data and `quap()` the results below match the book's."

# ╔═╡ 1e6ed57d-a264-46a5-a8cf-6b68def2c8c1
begin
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
	plants = DataFrame(; h0, h1, treatment, fungus)
	describe(plants)
end

# ╔═╡ 568180d4-3108-4486-8c4f-536328f4a672
stan6_6 = "
data {
    int N;
    vector[N] h0;
    vector[N] h1;
}
parameters {
    real<lower=0> p;
    real<lower=0> sigma;
}
model {
    p ~ lognormal(0, 0.25);
    sigma ~ exponential(1);
    h1 ~ normal(h0 * p, sigma);
}
generated quantities {
    vector[N] log_lik;
    for (i in 1:N)
        log_lik[i] = normal_lpdf(h1[i] | h0[i] * p, sigma);
}
";

# ╔═╡ cadb1713-7dce-4854-8886-cd9ada5d1b32
stan6_7 = "
data {
    int N;
    vector[N] h0;
    vector[N] h1;
    vector[N] treatment;
    vector[N] fungus;
}
parameters {
    real<lower=0> a;
    real bt;
    real bf;
    real<lower=0> sigma;
}
transformed parameters {
    vector[N] mu = h0 .* (a + bt * treatment + bf * fungus);
}
model {
    a ~ lognormal(0, 0.2);
    bt ~ normal(0, 0.5);
    bf ~ normal(0, 0.5);
    sigma ~ exponential(1);
    h1 ~ normal(mu, sigma);
}
generated quantities {
    vector[N] log_lik;
    for (i in 1:N)
        log_lik[i] = normal_lpdf(h1[i] | mu[i], sigma);
}
";

# ╔═╡ e635d263-d0a2-4141-abb2-ced968fcf3f8
stan6_8 = "
data {
    int N;
    vector[N] h0;
    vector[N] h1;
    vector[N] treatment;
}
parameters {
    real<lower=0> a;
    real bt;
    real<lower=0> sigma;
}
transformed parameters {
    vector[N] mu = h0 .* (a + bt * treatment);
}
model {
    a ~ lognormal(0, 0.2);
    bt ~ normal(0, 0.5);
    sigma ~ exponential(1);
    h1 ~ normal(mu, sigma);
}
generated quantities {
    vector[N] log_lik;
    for (i in 1:N)
        log_lik[i] = normal_lpdf(h1[i] | mu[i], sigma);
}
";

# ╔═╡ 84bad6d3-f2a3-4b73-b1e6-d9a49ae0919a
begin
	data_plants = (N = N_plants, h0 = h0, h1 = h1, treatment = treatment, fungus = fungus)
	q6_6s = quap(StanModel("m6.6s", stan6_6); data = data_plants, seed = 1)
	q6_7s = quap(StanModel("m6.7s", stan6_7); data = data_plants, seed = 1)
	q6_8s = quap(StanModel("m6.8s", stan6_8); data = data_plants, seed = 1)
	# Log likelihood of each observation for each quap draw (draws × observations)
	ll6_6, ll6_7, ll6_8 = [stan_variable(q.laplace, :log_lik) for q in (q6_6s, q6_7s, q6_8s)]
	size(ll6_7)
end

# ╔═╡ d2bd46c7-4c44-45f1-8ee6-7446dcea675e
md" #### Julia code snippet 7.25"

# ╔═╡ 2b2db905-7397-43f4-9f85-664c8327ece9
waic(ll6_7)

# ╔═╡ e0657eb1-4c98-4c66-a7a3-81f85d7887c3
md" #### Julia code snippet 7.26"

# ╔═╡ 4e3217eb-6248-4742-8823-eb188f3a6638
md" `compare_models()` from StatisticalRethinkingCmdStanPlutoSupport lists the models from best to worst by WAIC (or PSIS), with standard errors (`SE`), differences with the best model (`dWAIC`), the standard errors of those differences (`dSE`), the penalties (`pWAIC`) and the Akaike weights, as R's `compare()` does."

# ╔═╡ 540df381-52ac-4cc9-874d-85604494bcc3
compare_models("m6.6" => ll6_6, "m6.7" => ll6_7, "m6.8" => ll6_8)

# ╔═╡ 2372621f-d609-4e5b-8025-12b05976b9ab
md" #### Julia code snippet 7.27"

# ╔═╡ 1ce8293b-d868-4c33-8243-6c3a0cc6954b
begin
	waic6_6 = waic(ll6_6; pointwise = true).WAIC
	waic6_7 = waic(ll6_7; pointwise = true).WAIC
	waic6_8 = waic(ll6_8; pointwise = true).WAIC
	diff6_7_6_8 = waic6_7 .- waic6_8
	dse6_7_6_8 = sqrt(N_plants * var(diff6_7_6_8))
end

# ╔═╡ 7f73463e-e6bd-4897-9420-4dc6adba25e6
md" #### Julia code snippet 7.28"

# ╔═╡ 60e36489-c960-4e7e-8150-2ea1b129a984
md" The 99% interval of the difference (z = 2.6). In the book this is `40.0 + c(-1,1)*10.4*2.6`."

# ╔═╡ a57615b0-d8f0-49bb-9911-0ee1dc0de08b
sum(waic6_8 .- waic6_7) .+ [-1, 1] .* dse6_7_6_8 .* 2.6

# ╔═╡ 0019f338-004d-4d2f-98a4-c88563af00d9
md" #### Julia code snippet 7.29"

# ╔═╡ f6e5160f-1956-4202-bd96-281478e5520d
md" Filled points: in-sample deviance. Open points: WAIC, with its standard error. Triangles: the difference with the best model, with its standard error."

# ╔═╡ 1a62cfa7-8e61-460e-8728-6434058980f3
let
	cmp = compare_models("m6.6" => ll6_6, "m6.7" => ll6_7, "m6.8" => ll6_8)
	lls = Dict("m6.6" => ll6_6, "m6.7" => ll6_7, "m6.8" => ll6_8)
	dev = [-2sum(lppd(lls[m])) for m in cmp.model]
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "deviance", yticks = (1:3, cmp.model), yreversed = true,
		title = "Comparison of the fungus models")
	y = 1:3
	rangebars!(ax, y, cmp.WAIC .- cmp.SE, cmp.WAIC .+ cmp.SE; direction = :x, color = :black)
	scatter!(ax, cmp.WAIC, y; color = :white, strokecolor = :black, strokewidth = 1.5)
	scatter!(ax, dev, y; color = :black)
	yd = y[2:end] .- 0.3
	w = cmp.WAIC[2:end]
	rangebars!(ax, yd, w .- cmp.dSE[2:end], w .+ cmp.dSE[2:end]; direction = :x, color = :grey)
	scatter!(ax, w, yd; marker = :utriangle, color = :grey)
	f
end

# ╔═╡ bed48f45-d5a0-42e6-b7ec-e5dab67cf959
md" #### Julia code snippet 7.30"

# ╔═╡ 2415a64f-fc5f-4722-be85-8ba23f325129
sqrt(N_plants * var(waic6_6 .- waic6_8))

# ╔═╡ 26a45af4-3f0a-4bea-ae58-00e22b80aae4
md" #### Julia code snippet 7.31"

# ╔═╡ aeda0c25-ac23-44ae-9913-6a6bf0414ccf
md" The standard errors of all the pairwise differences."

# ╔═╡ de829ddb-275c-48a4-b38f-5394bb05a04f
let
	w = [waic6_6, waic6_7, waic6_8]
	names = ["m6_6", "m6_7", "m6_8"]
	NamedArray([i == j ? NaN : sqrt(N_plants * var(w[i] .- w[j])) for i in 1:3, j in 1:3], (names, names))
end

# ╔═╡ 54482adf-9e8c-4478-8260-506d734c80ac
md" ### 7.5.2 - Outliers and other illusions."

# ╔═╡ 5a3f849e-9ab4-4c87-9cae-aa88d6c89fa5
md" #### Julia code snippet 7.32"

# ╔═╡ ba1ea908-324b-431e-8262-a42a1b280270
begin
	waffles = CSV.read(sr_datadir("WaffleDivorce.csv"), DataFrame; delim = ';')
	scale_df_cols!(waffles, [:MedianAgeMarriage, :Divorce, :Marriage])
	A, D, M = waffles.MedianAgeMarriage_s, waffles.Divorce_s, waffles.Marriage_s
end;

# ╔═╡ 8c52df32-f777-433a-a690-3176be89f035
stan5_x = "
data {
    int N;
    int K;
    matrix[N, K] X;
    vector[N] D;
}
parameters {
    real a;
    vector[K] b;
    real<lower=0> sigma;
}
model {
    a ~ normal(0, 0.2);
    b ~ normal(0, 0.5);
    sigma ~ exponential(1);
    D ~ normal(a + X * b, sigma);
}
generated quantities {
    vector[N] log_lik;
    for (i in 1:N)
        log_lik[i] = normal_lpdf(D[i] | a + X[i] * b, sigma);
}
";

# ╔═╡ 01b4f7df-11cf-4d4e-815a-d7d7c70e6ccd
md" PSIS is sensitive to the tails of the draws. R's `PSIS()` of a `quap()` fit uses draws from the normal approximation on the constrained scale; CmdStan's Laplace draws are normal on the unconstrained scale (`log(sigma)`), which gives PSIS values about 1.5 lower. `quap_loglik()` draws as R does, from the mode and covariance of the `quap()` fit."

# ╔═╡ 1469ce83-8716-4377-a400-6e0a9325f221
# Log likelihood (draws × observations) of `D` for `n` draws of (a, b..., sigma) from the
# normal approximation of `q`, as rethinking's `PSIS()` of a `quap()` fit
function quap_loglik(q, X; n = 4000, seed = 1, dist = (mu, sigma) -> Normal(mu, sigma))
	Random.seed!(seed)
	P = permutedims(rand(MvNormal(q.mode, Matrix(Symmetric(q.vcov))), n))
	[logpdf(dist(P[s, 1] + X[i, :]' * P[s, 2:end-1], P[s, end]), D[i])
		for s in 1:n, i in eachindex(D)]
end

# ╔═╡ e843543e-6c3f-4e6e-ac83-26d5bae883fd
begin
	m5_xs = StanModel("m5.xs", stan5_x)
	waffle_data(X) = (N = length(D), K = size(X, 2), X = X, D = D)
	q5_1s = quap(m5_xs; data = waffle_data(reshape(A, :, 1)), seed = 1)
	q5_2s = quap(m5_xs; data = waffle_data(reshape(M, :, 1)), seed = 1)
	q5_3s = quap(m5_xs; data = waffle_data([M A]), seed = 1)
	ll5_1 = quap_loglik(q5_1s, reshape(A, :, 1))
	ll5_2 = quap_loglik(q5_2s, reshape(M, :, 1))
	ll5_3 = quap_loglik(q5_3s, [M A])
	model_summary(posterior_df(q5_3s), [:a, Symbol("b.1"), Symbol("b.2"), :sigma])
end

# ╔═╡ 667a96d5-073e-4788-8391-75c0a5cf3452
md" #### Julia code snippet 7.33"

# ╔═╡ a71371cc-4b84-4ee9-98c1-509e48d8bfdf
compare_models("m5.1" => ll5_1, "m5.2" => ll5_2, "m5.3" => ll5_3; criterion = :PSIS)

# ╔═╡ c33cd042-0bab-4982-b292-f00457a7e730
pk_qualify(psisloo(ll5_3)[3])

# ╔═╡ b8d5cddf-00bc-45e5-8a14-bb01956bcf25
md" #### Julia code snippet 7.34"

# ╔═╡ aff31928-85d4-4ca6-bcbf-61f4d548511b
md" Idaho (ID) and Maine (ME) are hard to predict: they have large Pareto k values and WAIC penalties."

# ╔═╡ cf0a70cd-f2c3-4588-8474-629391a55b2d
let
	ks = psisloo(ll5_3)[3]
	penalty = waic(ll5_3; pointwise = true).penalty
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "PSIS Pareto k", ylabel = "WAIC penalty", title = "Gaussian model (m5.3)")
	vlines!(ax, [0.5]; color = :grey, linestyle = :dash)
	scatter!(ax, ks, penalty; color = :white, strokecolor = :darkblue, strokewidth = 1.5)
	for i in sortperm(ks; rev = true)[1:2]
		text!(ax, ks[i], penalty[i]; text = waffles.Loc[i], offset = (5, 5))
	end
	f
end

# ╔═╡ 78ffdf73-aee1-4394-a673-cbfd97415a4c
md" #### Julia code snippet 7.35"

# ╔═╡ 478015f5-db88-4d12-8246-8b322f2ac704
md" The same model with a Student-t distribution (ν = 2), which has thicker tails."

# ╔═╡ f8eeac03-ca46-4b44-9bde-6196160868b7
stan5_3t = "
data {
    int N;
    int K;
    matrix[N, K] X;
    vector[N] D;
}
parameters {
    real a;
    vector[K] b;
    real<lower=0> sigma;
}
model {
    a ~ normal(0, 0.2);
    b ~ normal(0, 0.5);
    sigma ~ exponential(1);
    D ~ student_t(2, a + X * b, sigma);
}
generated quantities {
    vector[N] log_lik;
    for (i in 1:N)
        log_lik[i] = student_t_lpdf(D[i] | 2, a + X[i] * b, sigma);
}
";

# ╔═╡ 0a7791b2-c5e4-4d98-81dc-dd413482d5ae
begin
	q5_3ts = quap(StanModel("m5.3ts", stan5_3t); data = waffle_data([M A]), seed = 1)
	ll5_3t = quap_loglik(q5_3ts, [M A]; dist = (mu, sigma) -> mu + sigma * TDist(2))
	pk_qualify(psisloo(ll5_3t)[3])
end

# ╔═╡ 11b4ce43-9715-49ee-8a41-b77a2fa69edf
md" With the Student-t model the coefficient of `A` (`b[2]`) moves further from zero, because Idaho has less influence."

# ╔═╡ 3ed35546-06f1-401e-a771-04f2883ea34c
let
	b5_3 = posterior_df(q5_3s)[:, "b.2"]
	b5_3t = posterior_df(q5_3ts)[:, "b.2"]
	DataFrame(model = ["m5.3", "m5.3t"], mean_bA = mean.([b5_3, b5_3t]), sd_bA = std.([b5_3, b5_3t]))
end

# ╔═╡ f63eff8c-ed31-44bd-9505-1ccf0bf8c738
compare_models("m5.3" => ll5_3, "m5.3t" => ll5_3t; criterion = :PSIS)

# ╔═╡ Cell order:
# ╟─7acf1b33-5779-498a-b2f0-f1746a699784
# ╟─3b79d14f-e3d0-4705-b8fe-39f65c472b5e
# ╠═4cad09ca-3ebb-4b47-8c43-28e7cae1f9ad
# ╠═701bcd72-463a-4205-8a36-c9455d88cc7e
# ╠═4064352b-9204-4a26-ae94-3f6d1f2ac52a
# ╟─1c125173-d4a9-48f3-aad1-a2bc2b1cf6d2
# ╠═5e6c2ea5-ca1b-481f-a77a-1c8e1e9e3982
# ╟─b8d08e64-220e-43a5-8db0-548d6fd7af41
# ╟─cd1551ab-50d2-43bd-9e17-dfd235f8c2f9
# ╠═68a08bd6-709e-4d6e-a11c-f0f6325ef402
# ╠═21f49414-da93-40c7-9baf-0e24e5b47e16
# ╠═330f0f3b-cb14-49f9-a84f-0169caeba19d
# ╟─737d4e11-3f8e-42be-b0fa-02c2dfaa5a18
# ╟─f00675d6-5116-435d-84df-85f1cb38882e
# ╠═f8f1f91c-4bc8-47d4-903e-82d5da586729
# ╟─dc99445a-4f93-4cc0-b14c-7ac4bfab5da2
# ╠═483415c3-674d-4c38-bb94-d569448d0285
# ╟─89bc9db5-4aa0-486f-8775-2305ce5b4810
# ╠═e27d60b1-308f-42b4-a5b9-cfac77fab357
# ╟─9e9ceb04-2c67-4246-b6a1-8f89845073b7
# ╠═832216dc-a4e4-4cf5-9392-e3f36bd118ed
# ╟─ba13d153-dfab-426f-beb3-92ce3e531648
# ╠═924a7df6-6412-40b2-83af-825c6416c7f6
# ╟─88984a73-8a57-46b2-b05b-5ae96225323f
# ╠═c0eecc7b-b085-4676-b9a2-26692160a0d3
# ╟─b15ceb20-eaf7-4a8b-b79e-a10ac37db5d2
# ╟─f3be9453-af18-4664-83d3-820952e351af
# ╟─a110257b-fc37-4dfc-ba16-7c6e08b40c14
# ╠═1e6ed57d-a264-46a5-a8cf-6b68def2c8c1
# ╠═568180d4-3108-4486-8c4f-536328f4a672
# ╠═cadb1713-7dce-4854-8886-cd9ada5d1b32
# ╠═e635d263-d0a2-4141-abb2-ced968fcf3f8
# ╠═84bad6d3-f2a3-4b73-b1e6-d9a49ae0919a
# ╟─d2bd46c7-4c44-45f1-8ee6-7446dcea675e
# ╠═2b2db905-7397-43f4-9f85-664c8327ece9
# ╟─e0657eb1-4c98-4c66-a7a3-81f85d7887c3
# ╟─4e3217eb-6248-4742-8823-eb188f3a6638
# ╠═540df381-52ac-4cc9-874d-85604494bcc3
# ╟─2372621f-d609-4e5b-8025-12b05976b9ab
# ╠═1ce8293b-d868-4c33-8243-6c3a0cc6954b
# ╟─7f73463e-e6bd-4897-9420-4dc6adba25e6
# ╟─60e36489-c960-4e7e-8150-2ea1b129a984
# ╠═a57615b0-d8f0-49bb-9911-0ee1dc0de08b
# ╟─0019f338-004d-4d2f-98a4-c88563af00d9
# ╟─f6e5160f-1956-4202-bd96-281478e5520d
# ╠═1a62cfa7-8e61-460e-8728-6434058980f3
# ╟─bed48f45-d5a0-42e6-b7ec-e5dab67cf959
# ╠═2415a64f-fc5f-4722-be85-8ba23f325129
# ╟─26a45af4-3f0a-4bea-ae58-00e22b80aae4
# ╟─aeda0c25-ac23-44ae-9913-6a6bf0414ccf
# ╠═de829ddb-275c-48a4-b38f-5394bb05a04f
# ╟─54482adf-9e8c-4478-8260-506d734c80ac
# ╟─5a3f849e-9ab4-4c87-9cae-aa88d6c89fa5
# ╠═ba1ea908-324b-431e-8262-a42a1b280270
# ╠═8c52df32-f777-433a-a690-3176be89f035
# ╟─01b4f7df-11cf-4d4e-815a-d7d7c70e6ccd
# ╠═1469ce83-8716-4377-a400-6e0a9325f221
# ╠═e843543e-6c3f-4e6e-ac83-26d5bae883fd
# ╟─667a96d5-073e-4788-8391-75c0a5cf3452
# ╠═a71371cc-4b84-4ee9-98c1-509e48d8bfdf
# ╠═c33cd042-0bab-4982-b292-f00457a7e730
# ╟─b8d5cddf-00bc-45e5-8a14-bb01956bcf25
# ╟─aff31928-85d4-4ca6-bcbf-61f4d548511b
# ╠═cf0a70cd-f2c3-4588-8474-629391a55b2d
# ╟─78ffdf73-aee1-4394-a673-cbfd97415a4c
# ╟─478015f5-db88-4d12-8246-8b322f2ac704
# ╠═f8eeac03-ca46-4b44-9bde-6196160868b7
# ╠═0a7791b2-c5e4-4d98-81dc-dd413482d5ae
# ╟─11b4ce43-9715-49ee-8a41-b77a2fa69edf
# ╠═3ed35546-06f1-401e-a771-04f2883ea34c
# ╠═f63eff8c-ed31-44bd-9505-1ccf0bf8c738
