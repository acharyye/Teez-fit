---
title: "Gym App — Personal Performance Experiment"
subtitle: "03 — Analysis plan and interpretation guide"
date: "16 November 2026"
---

# 1. Purpose

The experiment is an **n-of-1 longitudinal study**: one person, followed for at least 6 months and ideally 12. It answers three kinds of question:

1. **Does the algorithm work for me?** Calibrate and validate `01_algorithm_spec_v1.2`.
2. **What moves my performance?** Daily and session factors against lift performance.
3. **How does my body respond over time?** Strength, size, body composition, recovery.

The hypotheses below are fixed **before** data collection, which keeps chance findings from being mistaken for effects. Anything not listed is **exploratory** and labelled so.

# 2. Outcomes

| Level | Outcome | Definition |
|---|---|---|
| **Primary** | Readiness residual $\rho_{ij}$ | Performance of exercise $i$ in session $j$ relative to its own trend (`01` §9.1). 0 = as expected, −0.05 = 5% below. |
| Secondary | Missed sets | Working sets below target (`02` §7) |
| Secondary | Strength trend | WLS slope of $\ln \hat E$ per primary lift, in %/week |
| Secondary | Size and body | 7-day weight, body fat %, lean mass; tape measurements |
| Secondary | Recovery | Next-night HRV deviation, resting-HR deviation, sleep duration |

$\rho$ is the right primary outcome for daily factors because it is already **detrended**: a good day means "above my own trend", not "stronger than in January".

# 3. Pre-registered hypotheses

**Daily and session factors.** The outcome is $\rho$ unless stated otherwise.

| ID | Hypothesis | Predictor | Expected |
|---|---|---|---|
| H1 | Energy predicts performance and missed sets | `energy` (low vs good) | low: lower $\rho$, more missed sets |
| H2 | Sleep duration the previous night predicts performance | `sleep_prev_night` | + |
| H3 | HRV deviation predicts performance | `hrv_dev` | + |
| H3b | HRV predicts better than self-rated energy | model comparison | HRV > energy |
| H4 | Elevated resting HR predicts lower performance | `rhr_dev` | − |
| H5 | Time of day changes performance | `time_of_day_h` (morning / afternoon / evening) | two-sided |
| H6 | Caffeine 0.5–3 h before training improves performance | `hours_since_caffeine` | + |
| H7 | Meal timing matters: fasted vs 1–3 h after a meal | `last_meal` | fasted: − |
| H8 | High stress lowers performance | `stress` | − |
| H9 | Alcohol the previous day lowers performance and HRV | `alcohol_prev_day_units` | − |
| H10 | Mood relates to performance independently of energy | `mood` | + |

**Recovery and body.**

| ID | Hypothesis | Analysis |
|---|---|---|
| H11 | Session load (`trimp`, hard sets) lowers that night's HRV and raises next-day resting HR | Next-night recovery vs session load |
| H12 | Protein adherence and a rising weight trend go with size gain | Monthly change in measurements and lean mass vs adherence and weight trend |
| H13 | Consistent supplement intake shows no detectable short-term performance effect | Creatine-missed days vs $\rho$ (expected null: creatine acts over weeks) |

**Algorithm validation.**

| ID | Question | Method | Pass criterion |
|---|---|---|---|
| A1 | Does Epley's 30 fit my rep curve? | Fit $\kappa_i$ from AMRAP sets: $\kappa = r_{fail}/(\hat E/w - 1)$ | $\kappa$ within 25–35 for most lifts |
| A2 | How biased is my RIR rating? | Predicted RIR vs actual reps to failure in AMRAP sets | Mean bias within ±1 rep |
| A3 | Do deloads trigger only on real fatigue? | Readiness before deloads vs HRV, resting HR, sleep at the time | ≥ 2 of 3 recovery markers below baseline |
| A4 | Is the missed-set rate acceptable? | Missed working sets | ≤ 25% (Normal) |
| A5 | Does progression match the simulation? | Observed strength slope vs simulated 0.2–0.5%/week | Within or above that range |
| A6 | Do bridges and load increases work? | Bridge length, reverted bridges | Mean ≤ 4 sessions; ≤ 20% reverted |
| A7 | Carry exponent $b$ | Calibration test | Recorded; replaces the default 2 |

**Calendar and program (`00` #52–#54).** The analysis period starts on **11 Jan 2027** (was 15 Dec 2026). Program v2 (Upper and Lower replace Arms & Shoulders and Chest & Back) and algorithm v1.2.2 apply from 22 Dec 2026, so the whole analysis period runs on one program and one algorithm version. Sessions from 1 Dec 2026 to 10 Jan 2027 are calibration data. Moved exercises keep one data series; their position in the session changed on 22 Dec, which the calibration weeks absorb.

**Wearable start (`00` #48).** The Fitbit arrives in January 2027, around the start of the analysis period. H2, H3, H3b, H4, H11 and A3 use only sessions after its first 14 days worn (its baselines); the other hypotheses use the whole analysis period. The fixed hypotheses are unchanged.

# 4. Statistical methods

## 4.1 Main model

A linear **mixed-effects model** on all working sessions in the analysis period:

$$\rho_{ij} = \beta_0 + \boldsymbol\beta^\top \mathbf{x}_j + u_i + \varepsilon_{ij}$$

- $\mathbf{x}_j$: the session's predictors (H1–H10), standardised.
- $u_i$: a random intercept per exercise, because some lifts are noisier than others.
- **Control variables, always included:** `rest_before_s` (mean rest in the session), `session_rpe`, day of week, weeks since the start (trend), and `is_deload` (excluded rows).
- **Lags.** Sleep, HRV and resting HR use the night **before** the session. Alcohol uses the previous day.

Each hypothesis is also tested alone (one predictor plus controls), and then all together. This shows which factors overlap; energy and sleep, for example, are expected to.

## 4.2 Effect sizes and decisions

| Concept | Rule |
|---|---|
| Report | Effect size with 95% confidence interval, never p-values alone |
| Smallest effect that matters | $|\Delta\rho| \ge 2\%$, which is ≈ 0.6 rep on a set of 10 |
| Multiple testing | Benjamini–Hochberg false discovery rate 10% across H1–H13 |
| Confirmed | CI excludes 0 **and** the effect is ≥ 2%, at the 6-month analysis |
| Preliminary | Same criteria at a 3-month review. Act only if a change is cheap and reversible. |

## 4.3 Statistical power (realistic expectations)

- **Volume:** about 60 sessions per quarter, or ≈ 400 exercise-sessions.
- **Effective sample:** session-level factors effectively have about 60 data points per quarter, so a quarter can only detect **moderate** effects (correlation of about 0.3 or more).
- **6 months:** halves the uncertainty roughly by √2. That is when results become confirmatory.
- **Rare predictors:** factors with few observations (illness, alcohol, fasted training) may stay unresolved. That is reported as "insufficient data", not "no effect".

## 4.4 Pitfalls handled

| Pitfall | Handling |
|---|---|
| Confounding, e.g. evening sessions follow workdays and more coffee | Shared controls; tested both alone and together |
| Reverse causation, e.g. feeling low because of a bad session | All predictors are logged **before** the session |
| Trend and autocorrelation | $\rho$ is detrended; a time trend term is added; robust standard errors |
| Missing data | Analysed as missing; completeness reported. If over 15% is missing, results are flagged. |
| Algorithm changes mid-quarter | Not allowed. Sessions carry `algorithm_version`. |
| Measurement noise (BIA, wrist HRV) | 7-day averages and deviation from own baseline only |

## 4.5 Follow-up experiments (randomised, from Q2)

Correlations cannot prove causes. The strongest candidates become **randomised single-person trials**, with the condition assigned by the app's random schedule:

- **Caffeine:** coffee 1 h before vs none, randomised per session for 6–8 weeks.
- **Protein factor:** 1.7 vs 2.0 g/kg in alternating 8-week blocks, with measurements and lean mass as outcomes.
- **Time of day:** morning vs evening, if the schedule allows randomising it.

# 5. Quarterly review procedure

1. **Freeze the data.** Export the CSV bundle and archive it as `Qn_export.zip`.
2. **Completeness check** against the targets in `02` §8.
3. **Run the analysis script:** the hypothesis table, algorithm checks A1–A7, plots.
4. **Write a review note** of one page: findings, flags, decisions.
5. **Decide on algorithm changes** using the decision rules (§6).
   - A change is accepted only if it is (a) supported by data, and (b) beneficial when the simulation is rerun with **your fitted parameters**: $\kappa_i$, RIR bias, growth rate, $b$.
6. **Release a new version** (e.g. `1.3`) for the next quarter, and update the decision log in `00`.

# 6. Interpretation guide — what results mean and what to do

| Result | Meaning | Action |
|---|---|---|
| Low-energy days: $\rho$ −5%, confirmed | Self-rating predicts performance | v1.3: lower rep floors on low-energy days |
| HRV explains more than energy (H3b) | The wearable beats feeling | v1.3: use `hrv_dev` in readiness and deload decisions |
| Energy and HRV both null | Day-to-day state matters less than consistency | Keep the algorithm; drop "readiness" features |
| Clear time-of-day effect (e.g. evening +4%) | Circadian or schedule effect | Schedule key lifts at the better time; consider a randomised check |
| No time-of-day effect | Train whenever it fits | Remove it as a planning constraint |
| Caffeine before training: +3% | Performance aid | Use it consistently; randomised check in Q2 |
| Fasted: −4% | Fuel matters | Eat 1–3 h before training |
| $\kappa_i$ ≠ 30 for some lifts (A1) | Epley is mis-calibrated there | v1.3: per-exercise $\kappa_i$ in place of 30 |
| RIR bias below −1 rep (A2) | You rate sets as harder than they are | v1.3: correct logged RIR by the bias before computing $E$ |
| Missed sets > 30% (A4) | Targets too aggressive | Rep floor −1 → −2, or lower $m$ |
| Missed sets < 10% (A4) | Targets too easy | Rep floor −1 → 0 |
| Strength slope < 0.1%/wk on primaries (A5) | Stagnation | Check volume, sleep, protein adherence, then the program |
| Deloads without recovery-marker support (A3) | False alarms | Lower the deload threshold (e.g. −5% → −6%) |
| High session load predicts poor sleep and HRV (H11) | Recovery limit found | Cap hard sets per session, or move the hardest day |
| Weight rising, measurements flat (H12) | Gain is mostly fat or water | Check protein and calorie surplus |
| Protein adherence < 70% | Protein effect cannot be judged | Fix the habit before testing the 1.7 vs 2.0 factor |

# 7. Phase-2 analytics dashboard (after app launch)

A local web page fed by the export bundle (static HTML plus a data folder), with an option to deploy it later.

| Panel | Content |
|---|---|
| Strength | $\hat E$ trend and prescribed load per lift; primary lifts highlighted |
| Readiness | Session $\rho$ timeline, deload weeks, threshold line |
| Targets | Missed-set rate per week and per exercise |
| Volume | Hard sets per muscle per week |
| Body | 7-day weight, body fat %, lean mass; tape measurements |
| Recovery | Sleep, HRV and resting HR against their own baselines; `trimp` per session |
| Factors | Effect of each H1–H10 predictor on $\rho$ with confidence intervals (pre-registered vs exploratory clearly labelled) |
| Adherence | Check-ins, sessions, supplements, protein, missed-session reasons |
| Report | One-click quarterly summary (§5) |

# 8. Final outcome (6–12 months)

1. **Personal parameters:** $\kappa_i$ per lift, RIR bias, growth rate, carry $b$, recovery baselines.
2. **Ranked list** of factors that measurably change *your* performance, with effect sizes.
3. **Algorithm v2 decision:** what to personalise, simplify or drop.
4. **Product decision:** whether the app and algorithm generalise beyond one lifter, based on which features earned their place.
