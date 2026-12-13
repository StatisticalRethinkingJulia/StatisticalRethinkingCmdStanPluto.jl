### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 6fbe488b-f265-49a9-89c8-f5d11c45a907
using Pkg

# ╔═╡ 9dbace63-a018-4d16-96e2-c9a8ce35c14f
Pkg.activate(expanduser("~/.julia/dev/StatisticalRethinkingCmdStanPluto"))

# ╔═╡ ba53534c-c088-4b75-a220-36c09b375978
begin
	# Graphics specific
	using CairoMakie
    using LaTeXStrings

	# Support functions, data and CmdStan.jl
	using StatisticalRethinkingCmdStanPlutoSupport
end

# ╔═╡ 4e70810c-ff28-41f3-a8e5-44ba1856f58c
md" ## Chapter 4.4 Linear predictions"

# ╔═╡ 10b69453-56ac-48bb-b780-1176c6a38e7e
md" ##### Set page layout for notebooks."

# ╔═╡ a6d75e53-c7d7-4888-a46b-87b3f0321ec7
notebook_layout(left = "max(80px, 0%)", right = "max(200px, 38%)")


# ╔═╡ 2f5c0721-d7ee-4073-a026-2d8febf0f400
md" ##### Used packages in this notebook."

# ╔═╡ 6e93c98d-55d7-4a30-b9cf-1b411ad7ef3c
md" #### Julia code snippet 4.37"

# ╔═╡ 5e32911e-2aa3-43b1-9741-db17042bf344
begin
    d = CSV.read(sr_datadir("Howell1.csv"), DataFrame)
    d2 = d[d.age .>= 18,:]
end

# ╔═╡ 90dc4bbc-8574-40ab-bdd1-a8999391c09b
let

	f = Figure(;size=default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel="Weight", ylabel="Height", title="Scatter plot of Howell1 data")
	Makie.scatter!(d2.weight, d2.height)
	f
end

# ╔═╡ b17401c9-c278-4525-8ffd-36b2274115dc
md" #### Julia code snippet 4.38"

# ╔═╡ a23d3abd-3376-4122-b210-a71f1dbbf444
begin
    Random.seed!(2971)
    N = 100
    a = rand(Normal(178, 20), N)
    b = rand(Normal(0, 10), N);
end;

# ╔═╡ 3233d3f9-768a-4197-8b67-ef59e298d133
md" #### Julia code snippet 4.39"

# ╔═╡ 00bc00c5-981c-4158-aeb4-17437ac48fe4
let
	# As 4.39: the prior lines, with the y-axis from -100 to 400
	f = Figure(;size=default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel="weight", ylabel="height", title="b ~ dnorm(0,10)")
	xlims!(extrema(d2.weight)...)
	ylims!(-100, 400)
	hlines!([0]; color=:black, linestyle=:dash)
	hlines!([272]; color=:black, linewidth=0.5)
    x_mean = mean(d2.weight)
	x = collect(extrema(d2.weight))
    for (α, β) ∈ zip(a, b)
        lines!(x, α .+ β .* (x .- x_mean); color=(:black, 0.2))
    end
	f
end

# ╔═╡ c8a99130-4fef-469b-a661-43ebc9396d72
stan4_3a = "
parameters {
 real alpha;                       // Intercept
 real beta;                        // Slope (regression coefficients)
}

model {
    alpha ~ normal(178, 20);
    beta ~ normal(0, 10);
}
";

# ╔═╡ 10b52ae1-b8e2-4cf7-95e1-85e92b1b0b47
stan4_3b = "
parameters {
 real alpha;                       // Intercept
 real<lower=0> beta;               // Slope (regression coefficients)
}

model {
    alpha ~ normal(178, 20);
    beta ~ lognormal(0, 1);
}
";

# ╔═╡ 021527e0-2917-47bf-87c0-865e25881fef
md" ##### Prior predictive simulation with Stan.

The models `stan4_3a` and `stan4_3b` have no data block: sampling them gives draws from the priors of snippets 4.38 and 4.41. `quap()` gives the quadratic approximation of those priors."

# ╔═╡ 3961ff19-fa00-4268-9d80-f7ee22eee3b7
# ╠═╡ show_logs = false
begin
    init = Dict(:alpha => 170.0, :beta => 2.0)
    m4_3as = StanModel("m4.3as", stan4_3a)
    q4_3as = quap(m4_3as; init)
    map4_3as = q4_3as.optimize
    quap4_3as_df = posterior_df(q4_3as)
	post4_3as_df = posterior_df(stan(m4_3as, Sample(); init))
    m4_3bs = StanModel("m4.3bs", stan4_3b)
    q4_3bs = quap(m4_3bs; init)
    map4_3bs = q4_3bs.optimize
    quap4_3bs_df = posterior_df(q4_3bs)
	post4_3bs_df = posterior_df(stan(m4_3bs, Sample(); init))
end;

# ╔═╡ d1794441-ecd9-46c7-930e-c9249506746b
md" ###### Quadratic approximation of the prior of stan4_3a"

# ╔═╡ d4aef9a6-55d3-4c24-88da-449f12635a65
model_summary(quap4_3as_df, [:alpha, :beta])

# ╔═╡ ac96511d-4844-42de-a701-812eaac8bac7
md" ###### Stan draws from the prior of stan4_3a"

# ╔═╡ af7a1862-d0f5-4c00-8690-f78c07b603a5
model_summary(post4_3as_df, [:alpha, :beta])

# ╔═╡ 808ef1b2-dec2-4c7e-937e-8b467b085d95
md" ###### Quadratic approximation of the prior of stan4_3b"

# ╔═╡ 772910c7-aae5-4af3-bd85-a095f6f7243f
model_summary(quap4_3bs_df, [:alpha, :beta])

# ╔═╡ b9865650-eca2-45cb-864f-7d6b13630b4c
md" ###### Stan draws from the prior of stan4_3b"

# ╔═╡ 334866d3-6e28-469b-beb9-3db79cc413a9
model_summary(post4_3bs_df, [:alpha, :beta])

# ╔═╡ 7fb1a1a1-7b74-43dd-8c1b-bd8af4a5ec43
md" ###### Modes of the priors (optimize result behind the quadratic approximations)"

# ╔═╡ d96e4240-d65f-4e4e-9632-4573d0edfeb3
map4_3as

# ╔═╡ dc05de5c-17fb-4d39-a165-ca1b4b05f760
map4_3bs

# ╔═╡ f5dfab0a-fd89-4d6d-b1a7-da23721458ad
md" ## snippet 4.40"

# ╔═╡ 6071f58d-29cc-4acc-83ee-5cc79f8bd230
let
	# As dens(rlnorm(1e4, 0, 1), xlim = c(0, 5), adj = 0.1)
	b = rand(LogNormal(0, 1), 10_000)
	f = Figure(;size=default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel="b", ylabel="Density")
	density!(b; bandwidth = 0.1 * KernelDensity.default_bandwidth(b), npoints = 512,  # as R's density()
		color=(:blue, 0.2), strokecolor=:blue, strokewidth=2)
	xlims!(0, 5)
	f
end

# ╔═╡ 2880d9f6-b2d4-4314-9009-92b61a030c32
md" ### snippets 4.39 & 4.41"

# ╔═╡ a3c00d6d-f96e-424a-85cb-5dd17d07c4e1
let
	begin
	    x = range(30.0, stop=70.0, length=50)
	    xbar = mean(x)

		f = Figure(;size=default_figure_resolution)
		ax = Axis(f[1, 1]; ylabel="height [cm]", xlabel="weight [kg]", title="beta ~ Normal(0, 10)")
	    ylims!(ax, -100, 400)
	    for i in 1:30
	        lines!(x, post4_3as_df.alpha[i] .+ post4_3as_df.beta[i] .* (x .- xbar), color=:grey)
	    end
	    hlines!([0.0, 272.0]; color=:darkred)
	    text!("Embryo", position=(30.0, 1), color=:darkblue)
	    text!("World's largest person (272 cm)", position=(30.0, 273.0), color=:darkblue)
		
	    ax = Axis(f[1, 2]; ylabel="height [cm]", xlabel="weight [kg]", title="beta ~ LogNormal(0, 1)")
		ylims!(ax, -100, 400)
	    for i in 1:30
	        lines!(x, post4_3bs_df.alpha[i] .+ post4_3bs_df.beta[i] .* (x .- xbar), color=:grey)
	    end
	    hlines!([0.0, 272.0]; color=:darkred)
	    text!("Embryo", position=(30.0, 1), color=:darkblue)
	    text!("World's largest person (272 cm)", position=(30.0, 273.0), color=:darkblue)
	
	    f
	end
end

# ╔═╡ ba589d82-dc1f-4f22-b7de-2e62e8792e9a
stan4_3c = "
parameters {
 real alpha;                       // Intercept
 real log_beta;                    // Slope (regression coefficients)
}

model {
    alpha ~ normal(178, 20);
    log_beta ~ normal(0, 1);
}
";

# ╔═╡ c0d81a89-2f17-40c7-b17f-8d3e2b82161d
begin
    q4_3cs = quap("m4.3cs", stan4_3c; init)
    quap4_3cs_df = posterior_df(q4_3cs)
    model_summary(quap4_3cs_df, [:alpha, :log_beta])
end

# ╔═╡ 096d9aab-be97-471f-99b4-cd678f4dc05b
let
	begin
	    x = range(30.0, stop=70.0, length=50)
	    xbar = mean(x)

		f = Figure(;size=default_figure_resolution)
	    ax = Axis(f[1, 1]; ylabel="height [cm]", xlabel="weight [kg]", title="beta ~ LogNormal(0, 1)")
		ylims!(ax, -100, 400)
	    for i in 1:30
	        lines!(x, post4_3bs_df.alpha[i] .+ post4_3bs_df.beta[i] .* (x .- xbar), color=:grey)
	    end
	    hlines!([0.0, 272.0], color=:darkred)
	    text!("Embryo", position=(30.0, 1), color=:darkblue)
	    text!("World's largest person (272 cm)", position=(30.0, 273.0), color=:darkblue)
	
		ax = Axis(f[1, 2]; ylabel="height [cm]", xlabel="weight [kg]", title="beta = exp(log_beta), log_beta ~ Normal(0, 1)")
	    ylims!(ax, -100, 400)
	    for i in 1:30
	        lines!(x, quap4_3cs_df.alpha[i] .+ exp(quap4_3cs_df.log_beta[i]) .* (x .- xbar), color=:grey)
	    end
	    hlines!([0.0, 272.0], color=:darkred)
	    text!("Embryo", position=(30.0, 1.0), color=:darkblue)
	    text!("World's largest person (272 cm)", position=(30.0, 273.0), color=:darkblue)
		
	    f
	end
end

# ╔═╡ ddb36e05-9bb1-40eb-8292-042a3560054e
md" ## 4.4.2 - Finding the posterior distribution."

# ╔═╡ d37c0497-ffef-424b-a613-22c919060ede
md" #### Julia code snippet 4.42"

# ╔═╡ a643515e-7b2b-456c-82e7-739bc945a1fb
stan4_3 = "
data {
    int N;
    vector[N] weight;
    vector[N] height;
    real xbar;
}
parameters {
    real a;
    real<lower=0> b;
    real<lower=0, upper=50> sigma;
}
model {
    a ~ normal(178, 20);
    b ~ lognormal(0, 1);
    sigma ~ uniform(0, 50);
    height ~ normal(a + b * (weight - xbar), sigma);
}
";

# ╔═╡ 76769598-5f3c-42d1-b31f-737942ceafed
begin
	xbar = mean(d2.weight)
	data4_3 = (N = nrow(d2), weight = d2.weight, height = d2.height, xbar = xbar)
	m4_3s = StanModel("m4.3s", stan4_3)
	init4_3 = (a = 178.0, b = 1.0, sigma = 10.0)
	q4_3s = quap(m4_3s; data = data4_3, seed = 1, init = init4_3)
end

# ╔═╡ 10e2be36-3ca9-4cd8-9bae-69d8944ac83e
md" #### Julia code snippet 4.43"

# ╔═╡ 3cf916cd-b9f2-4491-a1a8-2479d6320988
md" The same model with `log_b` as parameter. `exp(log_b)` has the same posterior as `b` above."

# ╔═╡ 4fa71402-02fb-4bb6-bc2d-d13fcbec5225
let
	stan4_3log_b = "
	data { int N; vector[N] weight; vector[N] height; real xbar; }
	parameters { real a; real log_b; real<lower=0, upper=50> sigma; }
	model {
	    a ~ normal(178, 20);
	    log_b ~ normal(0, 1);
	    sigma ~ uniform(0, 50);
	    height ~ normal(a + exp(log_b) * (weight - xbar), sigma);
	}"
	q = quap("m4.3log_b", stan4_3log_b; data = data4_3, seed = 1, init = (a = 178.0, log_b = 0.0, sigma = 10.0))
	post = posterior_df(q)
	post.b = exp.(post.log_b)
	model_summary(post, [:a, :log_b, :b, :sigma])
end

# ╔═╡ ca1a7de6-3ad0-49b0-8975-54ecc3003cd9
md" ## 4.4.3 - Interpreting the posterior distribution."

# ╔═╡ 3a50d8c9-c13f-4168-b1d5-2cf6d5bdf7ea
md" #### Julia code snippet 4.44"

# ╔═╡ 487db3c0-73ec-4eb3-a138-a562c69c7a40
begin
	post4_3s = posterior_df(q4_3s)
	model_summary(post4_3s, [:a, :b, :sigma])
end

# ╔═╡ c46adef2-0a18-410b-bcd8-034d2c963632
md" #### Julia code snippet 4.45"

# ╔═╡ fb1a903f-c213-4d0d-8c66-006960e68eae
round.(q4_3s.vcov; digits = 3)

# ╔═╡ 5a5727f7-5f4c-4e9b-9d36-76148674cde3
md" #### Julia code snippet 4.46"

# ╔═╡ 5455ce0a-8848-4072-b3f2-dbd7cacf5f55
let
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "weight [kg]", ylabel = "height [cm]", title = "Posterior mean line of m4.3")
	scatter!(d2.weight, d2.height)
	x = range(extrema(d2.weight)...; length = 50)
	lines!(x, mean(post4_3s.a) .+ mean(post4_3s.b) .* (x .- xbar); color = :black)
	f
end

# ╔═╡ 01b0acf9-a94e-4c06-842c-d8f7aa20ee5b
md" #### Julia code snippet 4.47"

# ╔═╡ 71890b75-4fe9-4f77-8ec9-cb35680c54bd
first(post4_3s, 5)

# ╔═╡ c32d5af2-c435-4c9a-9e92-e7b5db8f6fcc
md" #### Julia code snippets 4.48 and 4.49"

# ╔═╡ 9aa95a9c-b56c-4f79-985b-f4f273ca0450
md" 20 lines from the posterior, fitted to the first N people."

# ╔═╡ 8d5d322f-edc8-470f-9e69-26ddb9b4a233
let
	f = Figure(; size = default_figure_resolution)
	for (i, N) in enumerate([10, 50, 150, 352])
		dN = d2[1:N, :]
		xbarN = mean(dN.weight)
		data = (N = N, weight = dN.weight, height = dN.height, xbar = xbarN)
		post = posterior_df(quap(m4_3s; data, seed = 1, draws = 20, init = init4_3))
		ax = Axis(f[fldmod1(i, 2)...]; title = "N = $N", xlabel = "weight [kg]", ylabel = "height [cm]")
		xlims!(ax, extrema(d2.weight)...)
		ylims!(ax, extrema(d2.height)...)
		scatter!(dN.weight, dN.height)
		x = range(extrema(d2.weight)...; length = 2)
		for r in eachrow(post)
			lines!(x, r.a .+ r.b .* (x .- xbarN); color = (:black, 0.3))
		end
	end
	f
end

# ╔═╡ 36fbd183-8295-4e6a-866a-de4bfe649b72
md" #### Julia code snippet 4.50"

# ╔═╡ e338e6c2-fd82-4ecd-b60c-cdd1b63da0aa
mu_at_50 = post4_3s.a .+ post4_3s.b .* (50 - xbar);

# ╔═╡ 8d442660-4f2f-4e2b-a480-026b5448d700
md" #### Julia code snippet 4.51"

# ╔═╡ 1870e25b-fdb2-40e0-94c7-3afeefb15f19
let
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "mu | weight = 50", ylabel = "density")
	density!(mu_at_50)
	f
end

# ╔═╡ e003bab2-3e69-4e12-b1b5-a56c16f41bbf
md" #### Julia code snippet 4.52"

# ╔═╡ de2a1ac8-fdc8-4dc8-9af1-38fc2460d734
PI(mu_at_50)

# ╔═╡ f497bd86-11f9-405d-ad3c-3af58e114abe
md" #### Julia code snippets 4.53 and 4.54"

# ╔═╡ d5a26cc7-9cb3-4ae6-b895-d9af92208103
md" `link()` computes `mu` for each draw of the posterior (here: 4000) and each weight in `weight_seq`. It returns one vector per weight."

# ╔═╡ 322d0fe1-c033-40de-a3c6-b00e6d069199
begin
	weight_seq = 25:70
	mu = link(post4_3s, (r, x) -> r.a + r.b * (x - xbar), weight_seq)
	size(mu), size(mu[1])
end

# ╔═╡ d941cd7c-8f63-4e91-adb1-7cca739a238e
md" #### Julia code snippet 4.55"

# ╔═╡ 881c3842-417c-4956-8b97-e57a73e20b62
let
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "weight [kg]", ylabel = "height [cm]", title = "mu for the first 100 draws")
	for i in 1:100
		scatter!(weight_seq, getindex.(mu, i); color = (:darkblue, 0.1), markersize = 6)
	end
	f
end

# ╔═╡ 79c86d25-b1de-49d5-a294-abaa1ed9b154
md" #### Julia code snippet 4.56"

# ╔═╡ 44be9a16-e3c8-4633-acf8-b0e1df31c4b8
begin
	mu_mean = mean.(mu)
	mu_PI = PI.(mu)
	mu_HPDI = hpdi.(mu)
end;

# ╔═╡ 97214041-14a4-4ebd-af83-2f38618c9eb3
md" #### Julia code snippet 4.57"

# ╔═╡ e97a1c68-3980-47b6-935b-c7b871ef6516
let
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "weight [kg]", ylabel = "height [cm]", title = "Mean mu and 89% PI of mu")
	scatter!(d2.weight, d2.height; color = (:darkblue, 0.5))
	band!(weight_seq, first.(mu_PI), last.(mu_PI); color = (:grey, 0.5))
	lines!(weight_seq, mu_mean; color = :black)
	f
end

# ╔═╡ 2089d329-d43b-4d77-8776-6191087d78ea
md" #### Julia code snippet 4.58"

# ╔═╡ aa38d864-3d86-467f-b537-c768c511205a
md" What `link()` does, written out."

# ╔═╡ 832fef31-388d-4d85-9fc1-5a3d8d8e8063
let
	mu_link(weight) = post4_3s.a .+ post4_3s.b .* (weight - xbar)
	mu = mu_link.(weight_seq)
	mean.(mu) ≈ mu_mean
end

# ╔═╡ 7240fada-e69a-40f6-a6b5-54fda7f55da5
md" #### Julia code snippet 4.59"

# ╔═╡ 5becae00-4f66-4a82-bb27-7ecf909b2127
md" `simulate()` draws heights for each draw of the posterior and each weight. It returns one vector per weight, as `link()` does."

# ╔═╡ 2cc2d469-b991-4153-9513-702974d33fe6
begin
	sim_height = simulate(post4_3s, (r, x) -> Normal(r.a + r.b * (x - xbar), r.sigma), weight_seq; seed = 1)
	size(sim_height), size(sim_height[1])
end

# ╔═╡ 2ca8025c-ba61-47c0-b29a-87a021f2e53d
md" #### Julia code snippet 4.60"

# ╔═╡ ac1a04db-0777-445b-93d4-8d14ac2e6372
height_PI = PI.(sim_height);

# ╔═╡ f95cfd89-c4b3-4daf-bbc1-f04d442752e2
md" #### Julia code snippet 4.61"

# ╔═╡ 871af637-4aff-4291-b0b2-c4b27a6f1278
let
	f = Figure(; size = default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "weight [kg]", ylabel = "height [cm]",
		title = "89% HPDI of mu (dark) and 89% PI of simulated heights (light)")
	scatter!(d2.weight, d2.height; color = (:darkblue, 0.5))
	band!(weight_seq, first.(height_PI), last.(height_PI); color = (:grey, 0.3))
	band!(weight_seq, first.(mu_HPDI), last.(mu_HPDI); color = (:grey, 0.6))
	lines!(weight_seq, mu_mean; color = :black)
	f
end

# ╔═╡ 7c61cfac-95b3-4b72-b30b-50af3cb9f03f
md" #### Julia code snippet 4.62"

# ╔═╡ c0b9978d-0276-4d11-9707-d910ec705f76
md" More draws give smoother interval boundaries."

# ╔═╡ bfb85b6a-114d-4a1a-85a9-c98185fcc17b
let
	post = posterior_df(quap(m4_3s; data = data4_3, seed = 1, draws = 10_000, init = init4_3))
	sim = simulate(post, (r, x) -> Normal(r.a + r.b * (x - xbar), r.sigma), weight_seq; seed = 1)
	PI.(sim)[[1, end]]
end

# ╔═╡ 0bc6d757-3f3a-472a-bc9d-2b6e689f8e14
md" #### Julia code snippet 4.63"

# ╔═╡ 5936433e-c9d2-4cf5-bbfd-884e4cf111b6
md" What `simulate()` does, written out."

# ╔═╡ 6e92a50a-7649-4f5c-862d-e14e0f610a09
let
	sim = [rand.(Normal.(post4_3s.a .+ post4_3s.b .* (w - xbar), post4_3s.sigma)) for w in weight_seq]
	PI.(sim)[[1, end]]
end

# ╔═╡ Cell order:
# ╟─4e70810c-ff28-41f3-a8e5-44ba1856f58c
# ╟─10b69453-56ac-48bb-b780-1176c6a38e7e
# ╠═a6d75e53-c7d7-4888-a46b-87b3f0321ec7
# ╟─2f5c0721-d7ee-4073-a026-2d8febf0f400
# ╠═6fbe488b-f265-49a9-89c8-f5d11c45a907
# ╠═9dbace63-a018-4d16-96e2-c9a8ce35c14f
# ╠═ba53534c-c088-4b75-a220-36c09b375978
# ╟─6e93c98d-55d7-4a30-b9cf-1b411ad7ef3c
# ╠═5e32911e-2aa3-43b1-9741-db17042bf344
# ╠═90dc4bbc-8574-40ab-bdd1-a8999391c09b
# ╟─b17401c9-c278-4525-8ffd-36b2274115dc
# ╠═a23d3abd-3376-4122-b210-a71f1dbbf444
# ╟─3233d3f9-768a-4197-8b67-ef59e298d133
# ╠═00bc00c5-981c-4158-aeb4-17437ac48fe4
# ╠═c8a99130-4fef-469b-a661-43ebc9396d72
# ╠═10b52ae1-b8e2-4cf7-95e1-85e92b1b0b47
# ╟─021527e0-2917-47bf-87c0-865e25881fef
# ╠═3961ff19-fa00-4268-9d80-f7ee22eee3b7
# ╟─d1794441-ecd9-46c7-930e-c9249506746b
# ╠═d4aef9a6-55d3-4c24-88da-449f12635a65
# ╟─ac96511d-4844-42de-a701-812eaac8bac7
# ╠═af7a1862-d0f5-4c00-8690-f78c07b603a5
# ╟─808ef1b2-dec2-4c7e-937e-8b467b085d95
# ╠═772910c7-aae5-4af3-bd85-a095f6f7243f
# ╟─b9865650-eca2-45cb-864f-7d6b13630b4c
# ╠═334866d3-6e28-469b-beb9-3db79cc413a9
# ╟─7fb1a1a1-7b74-43dd-8c1b-bd8af4a5ec43
# ╠═d96e4240-d65f-4e4e-9632-4573d0edfeb3
# ╠═dc05de5c-17fb-4d39-a165-ca1b4b05f760
# ╟─f5dfab0a-fd89-4d6d-b1a7-da23721458ad
# ╠═6071f58d-29cc-4acc-83ee-5cc79f8bd230
# ╟─2880d9f6-b2d4-4314-9009-92b61a030c32
# ╠═a3c00d6d-f96e-424a-85cb-5dd17d07c4e1
# ╠═ba589d82-dc1f-4f22-b7de-2e62e8792e9a
# ╠═c0d81a89-2f17-40c7-b17f-8d3e2b82161d
# ╠═096d9aab-be97-471f-99b4-cd678f4dc05b
# ╟─ddb36e05-9bb1-40eb-8292-042a3560054e
# ╟─d37c0497-ffef-424b-a613-22c919060ede
# ╠═a643515e-7b2b-456c-82e7-739bc945a1fb
# ╠═76769598-5f3c-42d1-b31f-737942ceafed
# ╟─10e2be36-3ca9-4cd8-9bae-69d8944ac83e
# ╟─3cf916cd-b9f2-4491-a1a8-2479d6320988
# ╠═4fa71402-02fb-4bb6-bc2d-d13fcbec5225
# ╟─ca1a7de6-3ad0-49b0-8975-54ecc3003cd9
# ╟─3a50d8c9-c13f-4168-b1d5-2cf6d5bdf7ea
# ╠═487db3c0-73ec-4eb3-a138-a562c69c7a40
# ╟─c46adef2-0a18-410b-bcd8-034d2c963632
# ╠═fb1a903f-c213-4d0d-8c66-006960e68eae
# ╟─5a5727f7-5f4c-4e9b-9d36-76148674cde3
# ╠═5455ce0a-8848-4072-b3f2-dbd7cacf5f55
# ╟─01b0acf9-a94e-4c06-842c-d8f7aa20ee5b
# ╠═71890b75-4fe9-4f77-8ec9-cb35680c54bd
# ╟─c32d5af2-c435-4c9a-9e92-e7b5db8f6fcc
# ╟─9aa95a9c-b56c-4f79-985b-f4f273ca0450
# ╠═8d5d322f-edc8-470f-9e69-26ddb9b4a233
# ╟─36fbd183-8295-4e6a-866a-de4bfe649b72
# ╠═e338e6c2-fd82-4ecd-b60c-cdd1b63da0aa
# ╟─8d442660-4f2f-4e2b-a480-026b5448d700
# ╠═1870e25b-fdb2-40e0-94c7-3afeefb15f19
# ╟─e003bab2-3e69-4e12-b1b5-a56c16f41bbf
# ╠═de2a1ac8-fdc8-4dc8-9af1-38fc2460d734
# ╟─f497bd86-11f9-405d-ad3c-3af58e114abe
# ╟─d5a26cc7-9cb3-4ae6-b895-d9af92208103
# ╠═322d0fe1-c033-40de-a3c6-b00e6d069199
# ╟─d941cd7c-8f63-4e91-adb1-7cca739a238e
# ╠═881c3842-417c-4956-8b97-e57a73e20b62
# ╟─79c86d25-b1de-49d5-a294-abaa1ed9b154
# ╠═44be9a16-e3c8-4633-acf8-b0e1df31c4b8
# ╟─97214041-14a4-4ebd-af83-2f38618c9eb3
# ╠═e97a1c68-3980-47b6-935b-c7b871ef6516
# ╟─2089d329-d43b-4d77-8776-6191087d78ea
# ╟─aa38d864-3d86-467f-b537-c768c511205a
# ╠═832fef31-388d-4d85-9fc1-5a3d8d8e8063
# ╟─7240fada-e69a-40f6-a6b5-54fda7f55da5
# ╟─5becae00-4f66-4a82-bb27-7ecf909b2127
# ╠═2cc2d469-b991-4153-9513-702974d33fe6
# ╟─2ca8025c-ba61-47c0-b29a-87a021f2e53d
# ╠═ac1a04db-0777-445b-93d4-8d14ac2e6372
# ╟─f95cfd89-c4b3-4daf-bbc1-f04d442752e2
# ╠═871af637-4aff-4291-b0b2-c4b27a6f1278
# ╟─7c61cfac-95b3-4b72-b30b-50af3cb9f03f
# ╟─c0b9978d-0276-4d11-9707-d910ec705f76
# ╠═bfb85b6a-114d-4a1a-85a9-c98185fcc17b
# ╟─0bc6d757-3f3a-472a-bc9d-2b6e689f8e14
# ╟─5936433e-c9d2-4cf5-bbfd-884e4cf111b6
# ╠═6e92a50a-7649-4f5c-862d-e14e0f610a09
