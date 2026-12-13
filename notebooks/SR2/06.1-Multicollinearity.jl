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
	using GraphViz
	using CausalInference

	# Stan specific
	
	# Project support libraries
	using StatisticalRethinkingCmdStanPlutoSupport
end

# ╔═╡ 645d4df3-af64-489b-b2b0-e710d8917680
md" ## 6.1 - Multicollinearity."

# ╔═╡ 234d835c-b651-4b16-9f2e-986eda90a1a8
md" ##### Set page layout for notebook."

# ╔═╡ fbc882d4-18b0-4f08-a1b1-ec4c4f78635d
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

# ╔═╡ 4b4ddf89-b54a-4744-a7e2-2c06b0ebcc80
md" #### Julia code snippet 6.01"

# ╔═╡ 9f4b7ba8-802d-4686-bdf3-860381daed91
let
	N = 200

	# The proposals of R's 6.1 (set.seed(1914)). In Julia:
	#   nw = rand(Normal(), N); tw = rand(Normal(), N)
	nw = [
		-0.3787, 0.1297, 0.3338, -1.8871, 2.0509, 2.5438, -0.1931, 1.0532, -1.9561, 0.1043,
		1.0575, 0.3391, -0.3778, -0.2011, -0.0210, 1.1887, 0.7887, 0.1535, -1.2706, 1.5681,
		-1.1156, 0.0185, -0.0047, -0.2854, -0.3451, -0.7782, -0.7261, -0.7400, 1.1593, -0.8810,
		-0.8585, 1.5567, 0.4462, -1.7191, -0.6678, -0.2580, 0.7276, 0.0318, 0.5346, 0.1051,
		0.1253, -1.8880, -0.3856, 0.9729, -0.1175, -0.4040, -1.2023, -0.7926, 0.6571, 0.2195,
		-1.2885, -0.3520, -0.5596, -0.8690, -1.2183, 0.3457, -0.3894, 1.1207, 0.3090, 0.7824,
		0.5241, -0.0340, -1.6720, 0.0375, 0.5070, 0.2767, 1.9292, -0.1344, -0.0980, -0.9593,
		1.2832, -2.0473, -0.8442, 0.0377, -0.7353, -1.1726, -0.0235, -0.4064, 0.4414, -0.7925,
		-1.7999, 0.1890, 0.9450, -0.3679, 0.5348, 0.0038, 2.0118, 0.4340, 0.3192, -2.1662,
		1.1614, -0.0503, -0.0375, -1.6824, 0.3543, 0.0960, -0.3445, 1.5440, -1.0087, -1.7562,
		0.1713, 0.2163, -0.8139, -0.5211, 1.1238, 1.1605, -1.1986, -1.9212, 0.4376, 1.8219,
		-0.1544, 0.2072, -0.7435, -2.1536, 1.5427, 0.7774, -2.1522, 0.5046, 3.6635, -0.1860,
		-0.5852, 0.3905, -0.1742, -0.3270, -1.3395, -0.1395, -0.7537, 0.6713, 0.4503, 0.4185,
		0.8089, -1.5061, -1.4235, 0.1987, 0.8323, -0.0520, -1.8943, -0.1551, -1.5516, -0.0318,
		0.0526, 0.4987, -0.6776, 0.6917, 0.7993, -0.1195, -0.8040, -1.3213, 1.1092, 0.9008,
		-0.7872, -1.0261, -2.6382, 0.1438, 0.9100, -1.0560, -1.4734, -0.8501, -1.9798, 1.1309,
		0.7206, 0.3115, -0.7503, 1.0489, -1.0023, -0.9005, -1.5474, 0.6985, 0.2277, -0.2311,
		0.5624, 0.8333, 2.4341, 0.4562, -1.8295, 0.6424, -1.1118, -0.2742, 0.6598, -2.1043,
		0.5843, -0.7367, -1.2186, 0.2235, -1.1908, 1.4509, 0.8492, -0.8127, -0.1625, -1.0460,
		0.7312, -0.5499, 2.3569, -0.6733, 0.7045, -0.8919, 0.6024, 2.2007, -1.3157, 0.8806
	]
	tw = [
		-1.2029, 0.5038, 0.5324, -0.5937, 0.0672, 1.0151, 0.5042, -0.5478, 0.0990, -1.0010,
		-0.6471, -1.6028, 0.5952, -0.0794, -0.2280, 0.5550, 1.8130, 1.5111, -1.0548, -1.1379,
		-0.4087, -1.5011, 0.9331, -0.1191, 0.2481, 0.1640, 1.2301, -0.1417, 0.9117, 0.3893,
		0.4775, 0.6823, 2.1794, -0.0724, 0.2961, 0.1408, -1.3016, -0.3349, 1.1507, 0.0644,
		0.0976, 0.3940, 0.4357, -0.0774, -3.2320, 1.7330, 0.2186, 0.3441, 0.8894, -0.3711,
		0.4620, -0.1747, -0.2889, 1.2337, 0.6903, -0.2792, 0.4685, -0.2805, 0.0453, -1.2116,
		0.0914, -1.9828, 0.8415, -1.8555, 1.8997, -0.8159, 1.7179, 1.9146, 1.0659, -1.4239,
		0.7580, -1.0719, -0.3522, 1.4091, 0.6815, -0.5058, -0.0297, 2.8307, 1.5437, -0.6688,
		-0.2221, -1.4946, -0.7764, 2.0799, 0.5558, 0.8589, -1.8528, 0.8232, -0.5693, -0.3748,
		-0.7674, -0.7564, -0.5759, -0.4065, -0.9056, -1.0870, 0.3745, -0.7329, -1.8794, 2.1605,
		0.2481, -1.0371, 0.1940, 0.5979, -1.0631, 1.8479, 1.9162, 0.0028, 0.6864, 0.9468,
		-0.5276, -1.6843, 1.4414, 0.8556, -0.8729, -1.0074, 0.4991, 0.0126, -0.2916, 0.2746,
		0.2477, -0.5513, -0.3342, -0.2778, -1.7597, -0.8830, 0.2058, -1.3261, -0.8021, 0.0046,
		-0.0746, -0.6616, 0.6655, -0.6547, -0.2738, -1.2337, -0.0347, 0.4159, -0.1091, -0.3661,
		-0.3033, 1.6140, 0.5925, -0.8220, -0.7703, -1.8672, 0.5835, -1.0591, -0.4771, -0.7633,
		0.5442, 0.2250, 0.8074, -1.1159, -0.6496, 1.4166, 1.2076, 0.3068, -0.1940, -1.5792,
		0.1475, 0.5087, -0.6537, -2.1492, -0.8348, 0.9299, -0.4685, 1.7091, -0.0874, 0.4211,
		-0.6639, -0.2767, -0.3488, -0.2736, 0.9718, -0.6620, -0.3799, 0.4418, -0.6429, -0.1412,
		0.2000, 1.8347, -2.1569, 0.4811, -1.2102, -0.2007, 1.3664, -2.3064, -1.4737, 1.3814,
		1.6413, -0.6247, 1.7961, 1.3914, 0.6035, 1.5213, 0.0286, -0.8393, 0.7383, -0.7378
	]
	global df1 = DataFrame(; nw, tw)
	df1.s = df1.tw + df1.nw
	scale_df_cols!(df1, [:s, :nw, :tw])
end

# ╔═╡ a3be015a-8fc5-4010-a038-87b0dacef222
begin
	prob = 0.1
	q = quantile(df1.s, 1-prob)
	selected_df = filter(row -> row.s > q, df1)
	unselected_df = filter(row -> row.s <= q, df1)

	cor(selected_df.nw, selected_df.tw)
end

# ╔═╡ dea4219b-e413-4109-a41b-758ea1ef0cc4
stan6_0 = "
data {
  int <lower=1> N;
  vector[N] nw;
  vector[N] tw;
}
parameters {
  real a;
  real aS;
  real <lower=0> sigma;
}
model {
  vector[N] mu;
  mu = a + aS * nw;
  a ~ normal(0, 5.0);
  aS ~ normal(0, 1.0);
  sigma ~ exponential(1);
  tw ~ normal(mu, sigma);
}
";

# ╔═╡ 0c2f165e-a03d-4533-907b-c0a456ac6351
begin
	m6_0s = StanModel("m6.0s", stan6_0)
	m_6_0_data = Dict(
	  :nw => selected_df.nw_s,
	  :tw => selected_df.tw_s,
	  :N => size(selected_df, 1)
	)
	fit6_0s = stan(m6_0s, Sample(); data=m_6_0_data)
	fit_summary(fit6_0s, [:a, :aS, :sigma])
end

# ╔═╡ c9f5c0d4-7381-413d-ac3b-d53fcd718204
begin
	post6_0s_df = posterior_df(fit6_0s)
	ms6_0s = model_summary(post6_0s_df,  [:a, :aS, :sigma])
end

# ╔═╡ 9663a596-fa19-4b32-8186-acffcd722695
let
	begin
		x = -2.0:0.01:3.0
		f = Figure(;size=default_figure_resolution)
		ax = Axis(f[1, 1]; xlabel="newsworthiness", ylabel="trustworthiness",
			title="Science distortion (selection distortion)")
		sel = scatter!(selected_df[:, :nw], selected_df[:, :tw], color=:blue)
		uns = scatter!(unselected_df[:, :nw], unselected_df[:, :tw], color=:lightgrey)
		lines!(x, summary_value(ms6_0s, :a, :mean) .+ summary_value(ms6_0s, :aS, :mean) .* x)
	
		Legend(f[1, 2], [sel, uns], ["Selected", "Unselected"])
		
		f
	end
end

# ╔═╡ a1f4602b-ec6d-4800-ac59-7ed6dbf0115a


# ╔═╡ d1e551e0-075f-464b-a1ee-20db753e89c3
begin
	x_range = -2.0:0.01:3.0
	f = Figure(;size=default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel="newsworthiness", ylabel="trustworthiness",
		title="Science distortion")

	res = link(post6_0s_df, (r, x) -> r.a + r.aS * x, x_range)
	res = hcat(res...)
	m, l, u = estimparam(res)
	band!(x_range, l, u; color=(:grey, 0.3))

	sel = scatter!(selected_df[:, :nw], selected_df[:, :tw], color=:blue)
	uns = scatter!(unselected_df[:, :nw], unselected_df[:, :tw], color=:lightgrey)
	lines!(x_range, summary_value(ms6_0s, :a, :mean) .+ summary_value(ms6_0s, :aS, :mean) .* x_range)
	f
end

# ╔═╡ 32defe65-4d99-48b9-be5f-8ef5f6c5ba67
md" #### Julia code snippets 6.02"

# ╔═╡ 620f642e-cf8d-4e14-8a8a-c8174e27ad09
let
	N = 100
	# The legs of R's 6.2 (set.seed(909)), so m6.1 and m6.2 can be compared with the book.
	# In Julia:
	#   height = rand(Normal(10, 2), N)
	#   leg_prop = rand(Uniform(0.4, 0.5), N)
	#   leg_left = leg_prop .* height + rand(Normal(0, 0.02), N)
	#   leg_right = leg_prop .* height + rand(Normal(0, 0.02), N)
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
	]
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
	]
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
	]
	global df2 = DataFrame(; height, leg_left, leg_right)
end;

# ╔═╡ d7230c9d-208e-442c-8668-df7a009baa61
md" #### Julia code snippet 6.03"

# ╔═╡ ce5081a1-9306-4250-b03d-0be07e0b45b5
stan6_1 = "
data {
  int <lower=1> N;
  vector[N] H;
  vector[N] LL;
  vector[N] LR;
}
parameters {
  real a;
  real bL;
  real bR;
  real <lower=0> sigma;
}
model {
  vector[N] mu;
  mu = a + bL * LL + bR * LR;
  a ~ normal(10, 100);
  bL ~ normal(2, 10);
  bR ~ normal(2, 10);
  sigma ~ exponential(1);
  H ~ normal(mu, sigma);
}
";

# ╔═╡ 41932d73-b9a3-4932-827c-2693d8a8f1f2
begin
	m6_1s = StanModel("m6.1s", stan6_1)
	m_6_1_data = Dict(
	  :H => df2[:, :height],
	  :LL => df2[:, :leg_left],
	  :LR => df2[:, :leg_right],
	  :N => size(df2, 1)
	)
	fit6_1s = stan(m6_1s, Sample(); data=m_6_1_data)
	fit_summary(fit6_1s, [:a, :bL, :bR, :sigma])
end

# ╔═╡ 20afccf4-f9e1-4682-b81d-bbb28bedb239
md" #### Julia code snippet 6.04"

# ╔═╡ 2ae79c69-95a0-4863-ac08-e7b858b6ecb7
begin
	(s0, p0) = plot_model_coef([fit6_1s], [:a, :bL, :bR, :sigma];
		title="Multicollinearity between bL and bR")
	p0
end

# ╔═╡ 878a3dbc-1fbd-45ab-946b-4d728f074cae
s0

# ╔═╡ 69941224-7440-4673-98db-19a75b63dab7
begin
	post6_1s_df = posterior_df(fit6_1s)
	ms6_1s = model_summary(post6_1s_df, [:a, :bL, :bR, :sigma])
end

# ╔═╡ a4bc4bc8-d981-4e4b-a428-77bda3d48dd5
md" #### Julia code snippets 6.05 and 6.06"

# ╔═╡ def404fb-e927-4d1b-b7a4-207315dd1913
let
	begin
	
		# Fit a linear regression
		m = lm(@formula(bL ~ bR), post6_1s_df)
	
		# Get coefficients from the model
		coefs = coef(m)

		f = Figure(;size=default_figure_resolution)
		
		ax = Axis(f[1, 1]; xlabel="bR", ylabel="bL", title="bL ~ bR")
		lines!(post6_1s_df[:, :bR], post6_1s_df[:, :bL])

		ax = Axis(f[1, 2]; xlabel="sum of bL and bR", ylabel="Density", title="Density bL + bR")
		density!(post6_1s_df.bR + post6_1s_df.bL)
			
		f
	end
end

# ╔═╡ f20df555-79a9-4b27-b634-5d0f6daea0f9
md" #### Julia code snippet 6.07"

# ╔═╡ 3aa5e3e2-f16a-4144-95d0-3b41e5adea35
stan6_2 = "
data {
  int <lower=1> N;
  vector[N] H;
  vector[N] LL;
}
parameters {
  real a;
  real bL;
  real <lower=0> sigma;
}
model {
  vector[N] mu;
  mu = a + bL * LL;
  a ~ normal(10, 100);
  bL ~ normal(2, 10);
  sigma ~ exponential(1);
  H ~ normal(mu, sigma);
}
";

# ╔═╡ 7b4b5dac-4192-493f-9373-3339ceb50b76
begin
	m6_2s = StanModel("m6.2s", stan6_2)
	m_6_2_data = Dict(
	  :H => df2[:, :height],
	  :LL => df2[:, :leg_left],
	  :N => size(df2, 1)
	)
	fit6_2s = stan(m6_2s, Sample(); data=m_6_2_data)
	fit_summary(fit6_2s, [:a, :bL, :sigma])
end

# ╔═╡ b2d0baff-68bd-4a73-bf55-7e5d3dd8e497
md" ## Multicollinear milk."

# ╔═╡ 9ec9a4bf-3070-435e-9399-b0ee75758bf4
md" #### Julia code snippet 6.08"

# ╔═╡ 96bc6f4e-4730-49e1-ad0a-a37a7bbd5774
begin
	# As 6.8: all 29 rows (the neocortex column, with its missing values, isn't used)
	df4 = CSV.read(sr_datadir("milk.csv"), DataFrame; delim=';')
	scale_df_cols!(df4, [:kcal_per_g, :perc_fat, :perc_lactose])
	df5 = DataFrame()
	df5.K = df4.kcal_per_g_s
	df5.F = df4.perc_fat_s
	df5.L = df4.perc_lactose_s
	describe(df5)
end

# ╔═╡ f81204eb-0f80-42a9-93c7-e4bf4f5e0f03
md" #### Julia code snippet 6.09"

# ╔═╡ 59b1d119-35cd-4bc5-8ebc-e432b2804949
stan6_3 = "
data {
 int < lower = 1 > N; // Sample size
 vector[N] K; // Outcome
 vector[N] F; // Predictor
}
parameters {
 real a; // Intercept
 real bF; // Slope (regression coefficients)
 real < lower = 0 > sigma;    // Error SD
}
model {
  vector[N] mu;               // mu is a vector
  a ~ normal(0, 0.2);           //Priors
  bF ~ normal(0, 0.5);
  sigma ~ exponential(1);
  mu = a + bF * F;
  K ~ normal(mu , sigma);     // Likelihood
}
";

# ╔═╡ b91c9745-8510-4a81-8b17-cd06d15a2114
stan6_4 = "
data {
 int < lower = 1 > N; // Sample size
 vector[N] K; // Outcome
 vector[N] L; // Predictor
}
parameters {
 real a; // Intercept
 real bL; // Slope (regression coefficients)
 real < lower = 0 > sigma;    // Error SD
}
model {
  vector[N] mu;               // mu is a vector
  a ~ normal(0, 0.2);           //Priors
  bL ~ normal(0, 0.5);
  sigma ~ exponential(1);
  mu = a + bL * L;
  K ~ normal(mu , sigma);     // Likelihood
}
";

# ╔═╡ 1d6c5de6-b5ef-442d-b724-24eca9cf5d84
begin
	m6_3s = StanModel("m6.3s", stan6_3)
	m6_3_data = Dict(:N => size(df5, 1), :K => df5.K, :L => df5.L, :F => df5.F)
	fit6_3s = stan(m6_3s, Sample(); data=m6_3_data)
	fit_summary(fit6_3s, [:a, :bF, :sigma])
end

# ╔═╡ b7c81f74-c86a-4209-bbc1-e2e415fbdef3
begin
	m6_4s = StanModel("m6.4s", stan6_4)
	m6_4_data = Dict(:N => size(df5, 1), :K => df5.K, :L => df5.L, :F => df5.F)
	fit6_4s = stan(m6_4s, Sample(); data=m6_4_data)
	fit_summary(fit6_4s, [:a, :bL, :sigma])
end

# ╔═╡ 2c33a5e2-fa00-4f0d-9da9-c43b22e38949
md" #### Julia code snippet 6.10"

# ╔═╡ d48cd6f8-c16e-455e-9ca2-66d5171efbec
stan6_5 = "
data {
 int < lower = 1 > N; // Sample size
 vector[N] K; // Outcome
 vector[N] L; // Predictor
 vector[N] F; // Predictor
}
parameters {
 real a; // Intercept
 real bL; // Slope (regression coefficients)
 real bF; // Slope (regression coefficients)
 real < lower = 0 > sigma;    // Error SD
}
model {
  vector[N] mu;               // mu is a vector
  a ~ normal(0, 0.2);         //Priors
  bL ~ normal(0, 0.5);
  bF ~ normal(0, 0.5);
  sigma ~ exponential(1);
  mu = a + bL * L + bF * F;
  K ~ normal(mu , sigma);     // Likelihood
}
";

# ╔═╡ 55f6e10a-66e0-409d-9052-a3e706e5ab33
begin
	m6_5s = StanModel("m6.5s", stan6_5)
	m6_5_data = Dict(:N => size(df5, 1), :K => df5.K, :L => df5.L, :F => df5.F)
	fit6_5s = stan(m6_5s, Sample(); data=m6_5_data)
	fit_summary(fit6_5s, [:a, :bL, :bF, :sigma])
end

# ╔═╡ 4ede6b7c-b3c1-4c8f-9fa5-fe003f68199e
let
	begin
		(s0, p0) = plot_model_coef([fit6_5s], [:a, :bL, :bF, :sigma];
			title="Multicollinearity between bL and bF")
		p0
	end
end

# ╔═╡ d0927331-80c4-42fd-9afe-893ffe2fd0ed
md" #### Julia code snippet 6.11"

# ╔═╡ 4c6c6163-0e2a-4ba0-9712-2480a5092fbb
# As base R's `pairs()` of the raw variables: the names on the diagonal, scatter plots
# on both sides
pairplot(df4[:, [:kcal_per_g, :perc_fat, :perc_lactose]]; diag = :name, lower = :scatter)

# ╔═╡ 941b7ad2-ee03-4089-b05b-df415eda890c
md" #### Julia code snippet 6.12"

# ╔═╡ 9b74bd87-10bb-4b63-b3ad-29a5734a68c3
let
	global df6 = DataFrame()
	df6.K = df4.kcal_per_g
	df6.F = df4.perc_fat
end

# ╔═╡ 23b567e0-f2a9-410f-8c9c-bf3f191e9172
function sim_coll(df::DataFrame, r::Float64=0.9)
	df_tmp = copy(df)
	v = sqrt( (1-r^2) * var(df_tmp.F))
	df_tmp.X = [rand(Normal(r * df_tmp.F[i], v), 1)[1] for i in 1:nrow(df_tmp)]
	m = lm(@formula(K ~ F + X), df_tmp)
	sqrt(diag(vcov(m))[2])
end

# ╔═╡ bef40760-df4c-4612-b672-9d6d07d6158b
function rep_sim_coll(df::DataFrame, r::Float64=0.9, n::Int=100)
	sv = [sim_coll(df, r) for i in 1:n]
	mean(sv)
end

# ╔═╡ 771c6cd6-5eae-4b53-a43b-b1921d52f3ac
sim_coll(df6)

# ╔═╡ fad88bb8-602a-49c6-94a5-c18571f79bba
rep_sim_coll(df6, 0.9, 5)

# ╔═╡ 563c3e43-3efe-47a9-bf72-0aadcea56b71
r_range = 0:0.01:0.99

# ╔═╡ a344c898-26a6-4e4c-8027-0f87a440e18a
stddev = [rep_sim_coll(df6, r) for r in r_range]

# ╔═╡ 14da1e75-bcbe-41f4-af28-b9cec3ffedd9
let
	f = Figure(;size=default_figure_resolution)
	ax = Axis(f[1, 1]; xlabel = "correlation", ylabel = "stddev")
	lines!(r_range, stddev; linewidth = 2)
	f
end

# ╔═╡ Cell order:
# ╟─645d4df3-af64-489b-b2b0-e710d8917680
# ╟─234d835c-b651-4b16-9f2e-986eda90a1a8
# ╠═fbc882d4-18b0-4f08-a1b1-ec4c4f78635d
# ╠═16ddb41a-fc59-11ea-1631-153e3466c75c
# ╠═76b6ce64-9f9b-48fa-8ef4-8ee1a0723bf0
# ╠═d65dd2b2-fc58-11ea-2300-4db47ec9a789
# ╟─4b4ddf89-b54a-4744-a7e2-2c06b0ebcc80
# ╠═9f4b7ba8-802d-4686-bdf3-860381daed91
# ╠═a3be015a-8fc5-4010-a038-87b0dacef222
# ╠═dea4219b-e413-4109-a41b-758ea1ef0cc4
# ╠═0c2f165e-a03d-4533-907b-c0a456ac6351
# ╠═c9f5c0d4-7381-413d-ac3b-d53fcd718204
# ╠═9663a596-fa19-4b32-8186-acffcd722695
# ╠═a1f4602b-ec6d-4800-ac59-7ed6dbf0115a
# ╠═d1e551e0-075f-464b-a1ee-20db753e89c3
# ╟─32defe65-4d99-48b9-be5f-8ef5f6c5ba67
# ╠═620f642e-cf8d-4e14-8a8a-c8174e27ad09
# ╟─d7230c9d-208e-442c-8668-df7a009baa61
# ╠═ce5081a1-9306-4250-b03d-0be07e0b45b5
# ╠═41932d73-b9a3-4932-827c-2693d8a8f1f2
# ╟─20afccf4-f9e1-4682-b81d-bbb28bedb239
# ╠═2ae79c69-95a0-4863-ac08-e7b858b6ecb7
# ╠═878a3dbc-1fbd-45ab-946b-4d728f074cae
# ╠═69941224-7440-4673-98db-19a75b63dab7
# ╟─a4bc4bc8-d981-4e4b-a428-77bda3d48dd5
# ╠═def404fb-e927-4d1b-b7a4-207315dd1913
# ╟─f20df555-79a9-4b27-b634-5d0f6daea0f9
# ╠═3aa5e3e2-f16a-4144-95d0-3b41e5adea35
# ╠═7b4b5dac-4192-493f-9373-3339ceb50b76
# ╠═4ede6b7c-b3c1-4c8f-9fa5-fe003f68199e
# ╟─b2d0baff-68bd-4a73-bf55-7e5d3dd8e497
# ╟─9ec9a4bf-3070-435e-9399-b0ee75758bf4
# ╠═96bc6f4e-4730-49e1-ad0a-a37a7bbd5774
# ╟─f81204eb-0f80-42a9-93c7-e4bf4f5e0f03
# ╠═59b1d119-35cd-4bc5-8ebc-e432b2804949
# ╠═b91c9745-8510-4a81-8b17-cd06d15a2114
# ╠═1d6c5de6-b5ef-442d-b724-24eca9cf5d84
# ╠═b7c81f74-c86a-4209-bbc1-e2e415fbdef3
# ╟─2c33a5e2-fa00-4f0d-9da9-c43b22e38949
# ╠═d48cd6f8-c16e-455e-9ca2-66d5171efbec
# ╠═55f6e10a-66e0-409d-9052-a3e706e5ab33
# ╟─d0927331-80c4-42fd-9afe-893ffe2fd0ed
# ╠═4c6c6163-0e2a-4ba0-9712-2480a5092fbb
# ╟─941b7ad2-ee03-4089-b05b-df415eda890c
# ╠═9b74bd87-10bb-4b63-b3ad-29a5734a68c3
# ╠═23b567e0-f2a9-410f-8c9c-bf3f191e9172
# ╠═bef40760-df4c-4612-b672-9d6d07d6158b
# ╠═771c6cd6-5eae-4b53-a43b-b1921d52f3ac
# ╠═fad88bb8-602a-49c6-94a5-c18571f79bba
# ╠═563c3e43-3efe-47a9-bf72-0aadcea56b71
# ╠═a344c898-26a6-4e4c-8027-0f87a440e18a
# ╠═14da1e75-bcbe-41f4-af28-b9cec3ffedd9
