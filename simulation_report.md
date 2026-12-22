---
title: "Gym App — Simulation Report"
subtitle: "Monte Carlo validation and tuning of the progressive overload algorithm"
date: "16 November 2026"
---

# 1. Summary

- **Method.** A synthetic lifter, with hidden true strength, fatigue, noisy RIR ratings and bodyweight, trained the 5-day program for 52 weeks. The algorithm saw only logged data.
  - Coverage: 5 scenarios, 2 modes, 200 runs each, plus a 17-point parameter sweep.
  - Starting loads come from your numbers (§3).
- **v1.0 had four logic defects:**
  1. Deload re-trigger loop.
  2. Local-reset spiral: about 14 resets per exercise per year, 67% of them false.
  3. A carry formula that multiplied a log-scale value.
  4. A carry exponent fit stuck at its bound.
- **v1.1 fixes them.** Normal mode, baseline scenario:
  - True strength gain rises from **11.0% to 13.8% per year** (+2.8 pp).
  - Working loads rise **+12.2%** instead of **+4.7%**.
  - Deload weeks fall from 11.5 to 0.8 per year.
- **Normal beats Hardcore.** Normal gives 13.8% vs 11.7% gain, with 20.5% vs 49.3% missed sets. Normal is the recommended default.
- **Adaptive rate.** The learned rate tracks the true rate within **0.08%/week**. Its parameters ($H$, $k$, $g_0$, cap) barely change outcomes (≤ 0.01 pp).
- **Your trigger rule.** "Every set ≥ 10" stalls lifts where reps drop 2 or more per set. An optional **total-reps trigger** (sum ≥ $10n$) adds +0.4 pp per year. This is your decision (§7).

# 2. Method

## 2.1 Synthetic lifter (ground truth)

| Component | Model |
|---|---|
| Strength | True 1RM $C_i$ per exercise, ceiling $1.3\,C_{i,0}$, gains shrink near the ceiling |
| Adaptation | Per session $C \leftarrow C\,(1 + \gamma\, S\, h\, e)$. $S = \sum_{sets}$ proximity × intensity. Proximity is 1 at RIR 0 and falls to 0 at RIR 6. Intensity is 0.3–1, highest at ≥ 80% 1RM. |
| Fatigue | Local ($\tau$ = 4 d), systemic ($\tau$ = 6 d), chronic ($\tau$ = 28 d). Sets near failure add more. Performance $= C\,(1 - \text{fatigue})$. |
| Efficiency | $e = 1 - \text{fatigue}/25\%$. High fatigue blunts adaptation. |
| Rep curve | True reps to failure $= \kappa_i (P/w - 1)$, with $\kappa_i \sim N(30, 3)$ (×1.07 for isolation). Epley assumes 30, so it is deliberately wrong per exercise. |
| Set fatigue | Each set ≈ 2.5% weaker than the previous one, giving a 1–2 rep drop |
| Noise | Daily ±3%, per exercise ±1.5% |
| RIR rating | Perceived RIR $= 0.75 \times$ true $+ N(0, 1)$: under-reporting, worse far from failure |
| Execution | Reach the target reps if possible, then continue to perceived RIR $R^\ast$, max 12 reps |
| Bodyweight | 62.7 kg, +1 kg/year, daily ±0.5 kg, 10% of days unlogged |
| Carry | $t = 60\,(Q/w)^{b}$ with true $b \sim U(2.2, 3.0)$, 8% grip loss per set |

The adaptation rate was set to about 0.5%/week at the start, typical for a trained lifter.

## 2.2 Scenarios

| ID | Scenario |
|---|---|
| A | Baseline |
| B | Poor RIR accuracy: perceived $= 0.6 \times$ true $+ N(0, 2)$ |
| C | Overreaching or illness spike at week 20 (systemic fatigue +10%) |
| D | 3-week break, weeks 26–28, with detraining |
| E | Bulk +4 kg over 26 weeks, then cut −4 kg (affects chin-ups) |
| F | Light-dumbbell bridges, measured inside all runs (lateral raise and dumbbell lifts) |

**Runs.** 200 runs per scenario × mode × version. The sweep used 160 paired runs per setting (scenarios A, C, D, E with identical random seeds), so differences are measured within the same simulated lifters.

## 2.3 Metrics

- **True strength gain:** mean over 36 exercises of $C_{end}/C_{start} - 1$.
- **Miss rate:** share of working sets below target.
- **Deload weeks per year.** A deload counts as *false* when true fatigue was not elevated.
- **Local resets per exercise per year.** A reset counts as *false* when true strength still rose by more than 0.5% over the window.
- **Load change:** change in working load over the year.
- **Rate error:** $|g_i - g_{true}|$, in %/week.

# 3. Starting point

"Given" = your numbers, with set-1 RIR assumed to be 1. "Assumed" = estimated from your given lifts, with RIR 2. Please correct any that are far off; the simulation can be rerun from them.

| Exercise | Load (kg) | Reps | Source |
|---|---|---|---|
| Standing barbell press | 40 | 8/7/7 | given |
| Incline barbell bench press | 60 | 9/8/7 | given |
| Pec fly machine | 65 | 8/7/7 | given |
| Dumbbell lateral raise | 12 | 10/10/10/9 | given (4th set assumed) |
| Chest press machine | 70 | 9/8 | assumed |
| Triceps extension machine | 20 /hand | 12/12/12 | given |
| Single-arm cable pushdown | 15 | 10/9/9 | assumed |
| T-bar row | 50 | 9/8/8 | assumed |
| Lat pulldown | 80 | 10/8/8 | given |
| Low row machine | 70 | 9/8/8 | assumed |
| Seated cable row | 65 | 9/8/8 | assumed |
| Rear delt fly machine | 40 | 10/9/9 | assumed |
| Barbell curl | 30 | 9/8/8 | assumed |
| Seated curl machine | 35 | 9/8/8 | assumed |
| Dumbbell carry | 24 /hand | 45/41/38 s | assumed |
| Calf raise machine | 80 | 10/9/9 | assumed |
| Leg extension machine | 80 | 9/9/8 | given |
| Barbell squat | 70 | 9/8/8 | given |
| Hamstring curl machine | 50 | 9/8/8 | assumed |
| Close-stance leg press | 140 | 9/8/8 | assumed |
| Weighted lunge | 14 /hand | 9/8/8 | assumed |
| Seated dumbbell press | 18 | 9/8/8 | assumed |
| Close-grip bench press | 50 | 8/7/7 | assumed |
| Chin-up | BW + 0 | 8/7/6 | assumed |
| Cable lateral raise | 7.5 | 10/9/9/8 | assumed |
| Overhead cable triceps extension | 20 | 10/9/9 | assumed |
| Incline dumbbell curl | 14 | 9/8/8 | from 16 kg dumbbell curl |
| Rear delt cable fly | 7.5 | 10/9/9/8 | assumed |
| Skull crusher | 25 | 9/8/8 | assumed |
| EZ bar curl | 30 | 9/8/8 | assumed |
| Reverse-grip lat pulldown | 70 | 9/8/8 | assumed |
| Incline dumbbell press | 22 | 9/8/8 | assumed |
| Wide-grip seated row | 60 | 9/8/8 | assumed |
| Cable fly | 15 | 10/9/9 | assumed |
| Row machine | 65 | 9/8/8 | assumed |
| Incline chest press machine | 60 | 9/8/8 | assumed |

# 4. Defects found in v1.0

| Defect | Evidence (Normal, scenario A) | Fix in v1.1 |
|---|---|---|
| **Deload loop.** The readiness window kept pre-deload residuals, so a deload re-triggered the next one. | 11.5 deload weeks/year, 1.6 of them false | Window cleared after each deload. Thresholds −5% (Normal) and −3% (Hardcore). No scheduled deloads. |
| **Reset spiral.** A 3-point slope is mostly noise at one session per week. | 14.4 resets per exercise per year, 67% false; 16.7 increases offset by the resets, so the net load gain was only +4.7% | 8-week window, slope ≤ −1%/week, no reset within 8 weeks of a load change: 0.4 resets/year |
| **Carry residual.** $\hat P(1+g_s)$ multiplied a log-scale value. | Biased readiness for the carry | $P_{obs} - (\hat P + g_s)$ |
| **Carry exponent fit.** Load and strength both rise over time, which confounds the fit. | Fit collapsed to the bound $b = 1$ (error 1.64) | Time covariate plus uncapped sets only (error 0.63). A calibration test is recommended. |
| **Load could reach zero.** | Seen in reset spirals | Load floor of one increment $\Delta$ |

# 5. Results

![True strength gain by scenario, v1.0 vs v1.1.](figures/fig2_gain_by_scenario.png)

**Scenario A, 200 runs**

| Metric | v1.0 Normal | **v1.1 Normal** | v1.0 Hardcore | v1.1 Hardcore |
|---|---|---|---|---|
| True strength gain, all lifts | 11.0% | **13.8%** | 11.5% | 11.7% |
| Primary lifts | 10.1% | **12.9%** | 11.2% | 11.6% |
| Standing press / squat | 11.0 / 10.1% | **14.5 / 12.4%** | 12.3 / 11.1% | 13.6 / 10.9% |
| Working load change | +4.7% | **+12.2%** | +9.4% | +13.7% |
| Missed sets | 14.2% | **20.5%** | 29.3% | 49.3% |
| Load increases per exercise per year | 16.7 | **3.3** | 18.1 | 3.2 |
| Local resets per exercise per year | 14.4 | **0.4** | 15.9 | 0.1 |
| Deload weeks per year (false) | 11.5 (1.6) | **0.8 (0.1)** | 5.9 (2.4) | 5.5 (2.2) |
| Mean fatigue | 5.6% | 8.4% | 8.1% | 10.6% |
| Rate error | 0.07%/wk | 0.08%/wk | 0.07%/wk | 0.08%/wk |

**Reading the table**

- **v1.0's many load increases were illusory.** Most were undone by false resets, producing a sawtooth (press chart in §8).
- **v1.1 makes fewer but lasting increases.**
- **Missed sets in Normal stay within the 25% limit.** They rise in v1.1 because loads are no longer reset down.
- **Hardcore** reaches lower failure RIR. That adds fatigue (10.6%), and fatigue blunts adaptation, so gains are lower and nearly half of all sets are missed.

**Selection rule applied:** maximize true gain, subject to missed sets ≤ 25% (Normal) and fewer than 1 false deload per 10 weeks. Changes below 0.2 pp were treated as noise-level, and defaults were kept for simplicity.

# 6. Sensitivity

![One-at-a-time parameter changes, Normal mode, 95% confidence intervals.](figures/fig5_sensitivity.png)

- **Deload policy is the only strong lever.**
  - Removing scheduled deloads: +0.47 pp.
  - Threshold −5% instead of −3%: +0.21 pp.
  - Hardcore is the exception: there, −3% is best, because its higher fatigue makes the triggered deloads pay off (−5% costs 0.15 pp).
- **Rate-learning parameters are inert.**
  - Half-life $H$, shrinkage $k$, prior $g_0$ and the cap each change gain by ≤ 0.01 pp.
  - Reason: rep floors and the "continue to target RIR" execution rule dominate set targets.
  - The pooled rate is still useful for readiness predictions and the app display.
- **Smoothing $\alpha$.** 0.25 gives +0.15 pp in Normal but −0.12 pp in Hardcore, so 0.4 is kept.

This is consistent with a 2024 supervised-training study, in which a planned deload week did not improve muscle gain and slightly lowered strength gain. The model, however, does not capture joint or tendon recovery, so a **manual deload** option is kept.

# 7. Scenario findings

**C: fatigue spike.** Readiness fell below the threshold within a week of the spike. A deload followed immediately, and performance rebounded. Deload weeks rose from 0.8 to 1.7 per year. The week-1 deload in the figure is a start-up effect, while the first sessions calibrate.

![Scenario C: 5-session readiness and deload weeks for one simulated lifter.](figures/fig3_readiness_C.png)

**D: 3-week break.** The return rule (−10%) restarted every lift without misses spiking. The year's gain was 12.6% vs 13.8%, with the loss coming from the missed training weeks.

**E: bulk and cut.** Chin-up total load follows the 7-day bodyweight average, so the same added weight correctly counts as more total load during the bulk. In the run shown:

- **Week 19:** a miss-rule drop to 2 kg assistance.
- **Week 32:** a double increment (+4 kg) after 12/12/12.

![Scenario E: bodyweight average and total chin-up load.](figures/fig4_chinup_E.png)

**F: light-dumbbell bridges.** A bridge took **3.8 sessions** on average in Normal and 5.2 in Hardcore. No bridge collapsed back permanently. Lateral raises (12 → 14 kg, +17%) progressed through bridges as designed.

**Carry exponent.** Even with the improved fit, $b$ stays imprecise (±0.6) from routine data. Do the one-time **two-load calibration test** (spec §10.3).

**Estimate bias.** $\hat E$ sits about 13% below true 1RM, because RIR under-reporting makes logged sets look harder than they are. The algorithm works on relative changes, so this offset does not distort prescriptions.

# 8. Decision for you: the increase trigger

![Standing press, one simulated lifter: v1.0 sawtooth, v1.1, and v1.1 with the total-reps trigger.](figures/fig1_press_load.png)

**The problem**

- With your rule (every set ≥ 10), a lift that drops 2 reps per set needs about 14 reps on set 1 before set 3 reaches 10.
- At that point the load is light, around 65% of 1RM. Your press (8/7/7) and incline bench (9/8/7) are in this group.

**The options**

| Trigger | Gain | Increases per exercise per year | Missed sets |
|---|---|---|---|
| Every set ≥ 10 (your rule, default) | 13.4% | 3.5 | 20.9% |
| Total reps ≥ 10 × sets (e.g. 12/10/8) | **13.7%** | 4.2 | 21.0% |

Both values are Normal mode over scenarios A, C, D and E. The total-reps trigger is in spec v1.1 as an **optional setting, off by default**.

# 9. Limitations

- **The ground truth is a model.** Ceiling, fatigue time constants and the efficiency penalty are assumptions. Absolute gains (12–14% per year) are model-dependent; the **comparisons** between versions and settings are the useful output.
- **Not modelled:** injury risk, joint and tendon recovery, motivation, exercise-order effects, and true technique-driven plateaus. Local resets are therefore kept as a conservative safety net, not removed.
- **Starting loads** for 27 of 36 exercises are estimates.
- **Next step:** after 6–8 weeks of real logging, refit $\kappa_i$, RIR bias and $b$ from your data, and rerun this simulation from your actual numbers.
