---
title: "Gym App — Progressive Overload Algorithm"
subtitle: "01 — Algorithm specification, v1.2.1"
date: "16 November 2026"
---

# 1. Purpose and scope

> **Status:** v1.2.2 (22 Dec 2026, in the calibration phase before the analysis period). It changes only the return-after-a-break rule (§7.4) and is frozen for experiment quarter Q1 (analysis period from **11 Jan 2027**, decision #53 in `00`). Changes are made only at a quarterly review (see `03_analysis_plan`). The app stamps the version string `1.2.2` on every new session; sessions logged before carry `1.2.1`. Program v2 (§3) applies from 22 Dec 2026. Changes are listed in §16.

The app stores a fixed weekly training plan, records every working set, and prescribes the **load and rep targets for the next session** of each exercise. The goal is **muscle gain plus strength gain on compound lifts**, especially the standing barbell press.

The algorithm is **performance-driven**. It does not add a fixed percentage per week. It estimates current strength from logged sets and learns the realistic progression rate from all logged data. Load goes up when a clear rep rule is met.

This document covers the math only. App architecture, storage and UI beyond the bodyweight module are out of scope.

# 2. Glossary

## 2.1 Training terms

| Term | Meaning |
|----------|------------------------------|
| **Working set** | A set that counts toward progression. Warm-up and drop sets are excluded. |
| **Warm-up set (W)** | A light preparatory set. Ignored by the math. Program v1 listed them and they could be logged; since program v2 they are done by feel and not logged (#55). |
| **Drop set (D)** | An extra set done right after a working set at a reduced load. It is logged for volume only. |
| **1RM** | One-repetition maximum: the heaviest load liftable for exactly 1 rep. |
| **e1RM** | Estimated 1RM, calculated from a submaximal set. |
| **RIR** | Reps In Reserve: reps still possible when the set ended. RIR 2 means 2 more reps were possible. |
| **RPE** | Rate of Perceived Exertion, 1–10. $\text{RPE} = 10 - \text{RIR}$. |
| **AMRAP** | As Many Reps As Possible, a set taken to failure (RIR 0). |
| **Compound / isolation** | Multi-joint lift (press, row, squat) / single-joint lift (curl, raise). |
| **Primary lift** | A main compound lift. The app trusts its own data sooner (§8.3). |
| **Bridge** | A transition in which sets move to a new heavier load one at a time (§7.2). |
| **Deload** | A planned lighter week used to clear fatigue (§9). |
| **Plateau** | No measurable strength progress over a defined window. |
| **Notation** | `52 kg × 8 @ RIR 2` means 52 kg for 8 reps, stopping with 2 reps in reserve. |

## 2.2 Math terms

| Term | Meaning |
|----------|------------------------------|
| **Epley formula** | Standard e1RM estimate: $1\text{RM} = w\,(1 + r/30)$. |
| **EWMA** | Exponentially Weighted Moving Average. A smoothed value in which recent data weighs more. |
| **WLS** | Weighted Least Squares. A linear regression in which each point has a weight. |
| **Shrinkage** | Blending a noisy estimate toward a more reliable group average. |
| $\ln$ | Natural logarithm. A slope of $\ln x$ over time is a fractional growth rate. |
| $\lceil x \rceil$, $\lfloor x \rfloor$ | Round up / round down to an integer. |
| $\mathrm{clip}(x, a, b)$ | $x$ limited to the interval $[a, b]$. |
| $\lfloor x \rfloor_\Delta$ | $x$ rounded down to a multiple of $\Delta$: $\Delta \lfloor x/\Delta \rfloor$. |

## 2.3 Symbols

| Symbol | Meaning | Unit |
|--------|------------------------------|-------|
| $w$ | Load of a set (per dumbbell for dumbbell lifts) | kg |
| $w'$ | New load after an increase or reset | kg |
| $r$ | Reps performed | reps |
| $n$ | Number of working sets | — |
| $\Delta$ | Smallest load increment of the equipment | kg |
| $R^\ast$ | Target RIR | reps |
| $E_t$ | e1RM of session $t$, from working set 1 | kg |
| $\hat E_t$ | Smoothed e1RM trend after session $t$ | kg |
| $E^\ast$ | Target e1RM for the next session | kg |
| $\hat r(w)$ | Predicted reps at load $w$ at RIR $R^\ast$ | reps |
| $r_{need}$ | Reps needed at the current load to reach $E^\ast$ | reps |
| $\tau_j$ | Rep target for working set $j$ | reps |
| $d_i$ | Average rep loss from one working set to the next | reps |
| $g_i$ | Weekly progression rate of exercise $i$ | 1/week |
| $g_s$ | Per-session progression rate | 1/session |
| $f_i$ | Sessions per week containing exercise $i$ | — |
| $m$ | Mode growth multiplier | — |
| $k^\ast$ | Number of increments in a load increase | — |
| $\rho$ | Readiness residual (performance vs. prediction) | — |
| $\overline{BW}$ | 7-day average bodyweight | kg |
| $t$ | Duration of a timed set | s |
| $P$ | Performance index of a timed exercise | — |
| $b$ | Load–time exponent of a timed exercise | — |

# 3. Training program

5 sessions per week. Each exercise appears **once per week** ($f_i = 1$). Set notation: `2W+3` = 2 warm-up + 3 working sets, `2+1D` = 2 working + 1 drop set. Dumbbell loads are **per dumbbell**.

**Classes.** **R** = standard reps. **U** = unilateral, logged per side. **B** = bodyweight-loaded. **T** = timed. **P** marks a primary lift. *Iso* marks an isolation lift.

**Program v2** (from 22 Dec 2026, decision #52 in `00`). Rotation: **Push → Legs → Upper → Lower → Pull**. Push, Pull and Legs are unchanged from v1. Upper and Lower replace Arms & Shoulders and Chest & Back. **No warm-up sets are planned** (decision #55): warm-ups are done by feel and not logged.

| Day | Exercise | Sets | Class | $\Delta$ (kg) | Muscle group |
|-------------|----------------------|------|--------|------|---------|
| Push | Standing barbell press | 3 | R · P | 2 | Front delts |
| Push | Incline barbell bench press | 3 | R · P | 2 | Chest |
| Push | Pec fly machine | 3 | R · iso | 2.5 | Chest |
| Push | Dumbbell lateral raise | 4 | R · iso | 2 | Side delts |
| Push | Chest press machine | 2+1D | R | 2.5 | Chest |
| Push | Triceps extension machine | 3 | R · iso | 2.5 | Triceps |
| Push | Single-arm cable pushdown | 3+1D | U · iso | 2.5 | Triceps |
| Pull | T-bar row | 3 | R · P | 2 | Back |
| Pull | Lat pulldown | 3 | R · P | 2.5 | Back |
| Pull | Low row machine | 3 | R | 2.5 | Back |
| Pull | Seated cable row | 3 | R | 2.5 | Back |
| Pull | Rear delt fly machine | 3 | R · iso | 2.5 | Rear delts |
| Pull | Barbell curl | 3 | R · iso | 2 | Biceps |
| Pull | Seated curl machine | 3 | R · iso | 2.5 | Biceps |
| Pull | Dumbbell carry | 3 | T | 2 | Grip |
| Legs | Calf raise (machine) | 3 | R · iso | 2.5 | Calves |
| Legs | Leg extension machine | 3 | R · iso | 2.5 | Quads |
| Legs | Barbell squat | 3 | R · P | 2 | Quads |
| Legs | Lying leg curl (v1: "Hamstring curl machine") | 3 | R · iso | 2.5 | Hamstrings |
| Legs | Close-stance leg press | 3 | R | 2.5 | Quads |
| Legs | Weighted lunge | 3 | U | 2 | Quads |
| Upper | Chin-up | 3 | B · P | 2 | Back (counted as biceps in Insights, #50) |
| Upper | Incline dumbbell press | 3 | R · P | 2 | Chest |
| Upper | Wide-grip seated row | 3 | R | 2.5 | Back |
| Upper | Close-grip bench press | 3 | R · P | 2 | Triceps |
| Upper | Reverse-grip lat pulldown | 3 | R · P | 2.5 | Back |
| Upper | Cable fly | 3 | R · iso | 2.5 | Chest |
| Upper | Incline dumbbell curl | 3 | R · iso | 2 | Biceps |
| Upper | Skull crusher | 3 | R · iso | 2 | Triceps |
| Lower | Romanian deadlift *(new)* | 3 | R · P | 2 | Hamstrings |
| Lower | Hack squat machine *(new)* | 3 | R | 2.5 | Quads |
| Lower | Single-leg extension *(new)* | 3 | U · iso | 2.5 | Quads |
| Lower | Seated leg curl *(new)* | 3 | R · iso | 2.5 | Hamstrings |
| Lower | Seated calf raise *(new)* | 3 | R · iso | 2.5 | Calves |
| Lower | Seated dumbbell press | 3 | R · P | 2 | Front delts |
| Lower | Cable lateral raise | 4 | R · iso | 1.25 | Side delts |
| Lower | Rear delt cable fly | 4 | R · iso | 1.25 | Rear delts |

37 exercises, 110 working sets a week (Push 21, Pull 24, Legs 18, Upper 24, Lower 23). The new exercises' start loads are estimates (RDL 60, hack squat 60, single-leg extension 35 per leg, seated leg curl 45, seated calf raise 30 kg), confirmed in their first (calibration) session.

**Left the program on 22 Dec 2026** (their data stays; the app keeps them as substitutes): row machine and incline chest press machine (Chest & Back), cable rope pushdown and EZ bar curl (Arms & Shoulders).

**Program v1** (1–21 Dec 2026; the simulation, `reference/sim.py`, the worked examples and the cross-check use it): Push, Pull and Legs as above; **Arms & Shoulders**: seated dumbbell press (2W+3, P), close-grip bench press (P), chin-up (B · P), cable lateral raise (4), cable rope pushdown (iso), incline dumbbell curl (iso), rear delt cable fly (4), skull crusher (iso), EZ bar curl (iso); **Chest & Back**: reverse-grip lat pulldown (2W+3, P), incline dumbbell press (2W+3, P), wide-grip seated row, cable fly (iso), row machine, incline chest press machine.

**Program rules**

- **No repeats.** The triceps extension machine and seated curl machine repeats were replaced on Arms & Shoulders by the overhead cable triceps extension and incline dumbbell curl. On 24 Nov 2026 the owner replaced the overhead cable triceps extension with the **cable rope pushdown** (same class, Δ and start estimate; decision #44 in `00`).
- **Schedule.** Workouts are set to weekdays for calibration week 1; after it they rotate in that order on the training days, so a missed workout moves to the next training day (decision #45 in `00`). The engine's time is continuous (days / 7), so the spacing doesn't need to be weekly.
- **Repeat option (disabled).** If an exercise is ever added twice per week, it keeps one data series with $f_i = 2$. A slot offset $\beta_s$, the time-weighted mean of $\ln(E_{obs}/\hat E)$ for that slot, is added to the prediction: the slot prescription uses $\hat E e^{\beta_s}$. This accounts for fatigue when the exercise is placed later in a session.
- **Equipment assumption.** The calf raise is assumed to be a machine. The T-bar row is assumed to use 2 kg plate increments.
- **Small steps (v1.2.1).** The cable lateral raise and rear delt cable fly use 1.25 kg add-on plates. With 2.5 kg, the step from 7.5 kg is +33%, and in simulation the bridge was cancelled about 12 times a year per lift.

# 4. Logged data

| Record | Fields |
|--------|------------------------------|
| Set (R, B) | exercise, date, set type (W / working / D), load $w$, reps $r$, RIR |
| Set (U) | as R, with reps and RIR per side (L, R) |
| Set (T) | exercise, date, load per hand $w$, time $t$ (s) |
| Bodyweight | date, morning weight (kg) |
| Session flags | deload week yes/no |

The **first session** of an exercise is a calibration session. You choose the load and stop each set at RIR $R^\ast$. That session initialises $\hat E$.

# 5. Core estimates (classes R, U, B)

## 5.1 Effort-adjusted e1RM

Reps to failure equal reps done plus reps in reserve. Epley's formula then becomes

$$E = w\left(1 + \frac{r + \text{RIR}}{30}\right)$$

The session value $E_t$ comes from **working set 1**, the least fatigued set.

## 5.2 Smoothed trend

$$\hat E_t = \alpha E_t + (1 - \alpha)\,\hat E_{t-1}, \qquad \alpha = 0.4$$

This removes day-to-day noise from sleep, nutrition and RIR misjudgement. Deload sessions are excluded.

## 5.3 Predicted reps at a load

Inverting §5.1 at the target RIR gives the reps expected at load $w$:

$$\hat r(w) = 30\left(\frac{\hat E}{w} - 1\right) - R^\ast$$

## 5.4 Rep loss between sets

$d_i$ is the EWMA ($\alpha = 0.4$) of the average drop in reps between consecutive working sets at constant load. The default before data exists is $d_i = 1$.

# 6. Modes

The user selects a mode globally. It can be changed at any time without resetting data. A change applies to the very next prescription: the last decision of each exercise (§7, §10.3) is re-made under the new mode.

| Parameter | Normal | Hardcore |
|----------------|------------|------------|
| $R^\ast$ compound / isolation | 2 / 1 | 1 / 0 |
| Growth multiplier $m$ | 1.0 | 1.5 |
| Rep target after a load increase | $\lfloor \hat r(w') \rfloor$, at least 6 | at least 8 |
| Rep floor per set (below trigger), $\delta$ | last reps $-1$ | last reps $+1$ |
| Global deload threshold $\rho_{thr}$ | $-5\%$ | $-3\%$ |
| Scheduled deload | none (manual option) | none |

**Normal** keeps targets within the realistic rate learned from your data. **Hardcore** sets higher targets than predicted and accepts more misses. In simulation, Normal produced more strength gain with less than half the misses (see the simulation report), so **Normal is the recommended default**.

# 7. Prescription logic (classes R, U, B)

The next session is decided in this order: the deload rules in §9 first, then trigger (A), otherwise rep progression (B), with the miss rule (C) checked last.

## 7.1 (A) Increase trigger

**Rule (total-reps trigger).** If the reps of all working sets **sum to at least $10n$**, the load increases, regardless of RIR:

$$\sum_{j=1}^{n} r_j \ge 10\,n$$

Examples: 12/10/8 (3 sets, 30 reps), 11/10/10/9 (4 sets, 40 reps), 2 sets of 10 for the chest press machine. Only straight sets at one load qualify, so the trigger is not checked during a bridge.

**How much.** The increase is one increment, or more if strength clearly allows it while still keeping 8 reps:

$$k^\ast = \max\left\{k \ge 1 : \hat r(w + k\Delta) \ge 8\right\}, \quad k^\ast = 1 \text{ if no such } k$$

$$w' = w + k^\ast \Delta$$

**Rep target at the new load:**

$$\tau = \begin{cases} \mathrm{clip}\left(\lfloor \hat r(w') \rfloor,\ 6,\ 10\right) & \text{Normal} \\ \mathrm{clip}\left(\max(8, \lfloor \hat r(w') \rfloor),\ 6,\ 10\right) & \text{Hardcore} \end{cases}$$

**Per-set targets after the increase:** $\tau_j = \tau - \lfloor d_i (j-1) \rfloor$.

The jump may exceed 5%. That is intended.

**Alternative setting (off).** The v1.1 rule required every set to reach 10 or more reps. It was replaced because it stalls lifts whose reps drop 2 or more per set. In simulation the total-reps trigger raised strength gain by +0.4 percentage points per year.

## 7.2 Bridge rule (large relative jumps)

If $\hat r(w') < 6$, the jump is too large for all sets at once. This is typical of light dumbbells, where 10 → 12 kg is +20%. In that case:

1. **Session 1:** working set 1 at $w'$ with target 6. The remaining sets stay at $w$ with target 10.
2. **Each later session:** if every set at $w'$ reached ≥ 6 reps, one more set moves to $w'$.
3. The bridge ends when all sets are at $w'$. Normal rules then apply.

## 7.3 (B) Rep progression (trigger not met)

**Target strength:**

$$E^\ast = \hat E\,(1 + m\,g_s), \qquad g_s = \frac{g_i}{f_i}$$

**Reps needed at the current load:**

$$r_{need} = \left\lceil 30\left(\frac{E^\ast}{w} - 1\right) - R^\ast \right\rceil$$

**Target for working set $j$**, where $r^{last}_j$ is last session's reps on that set:

$$\tau_j = \min\Big(10,\ \max\big(r_{need} - \lfloor d_i (j-1) \rfloor,\ r^{last}_j + \delta\big)\Big), \quad \delta = \begin{cases}-1 & \text{Normal}\\ +1 & \text{Hardcore}\end{cases}$$

Every target is at least 1 rep (this matters only after a 1-rep set).

**Execution rule.** $\tau_j$ is a **minimum**. Each set continues until RIR equals $R^\ast$, up to 12 reps. Above 12 reps, Epley's accuracy drops. Extra reps raise the logged $E$, so progress shows up even in sessions where the target equals last time's reps.

## 7.4 (C) Miss rule

- **At a stable load:** if working set 1 falls below 6 reps on 2 consecutive sessions, then $w' = w - \Delta$ and $\tau = \mathrm{clip}(\lfloor \hat r(w') \rfloor, 6, 10)$.
- **In a bridge:** if a set at $w'$ falls below 6 reps on 2 consecutive sessions, one set moves back to $w$. If only one set was at $w'$, the bridge is cancelled.
- **Return after a break (v1.2.2):** if, since the exercise was last done, there was a stretch of **more than 14 days without any training**, or the exercise itself has not been done for **more than 28 days**, it resumes at $\lfloor 0.9\,w \rfloor_\Delta$. A workout that only slipped in the rotation while training went on is not a break. (v1.2.1: the exercise's own gap > 14 days, which cut the Chest & Back loads on 21 Dec 2026 after 19 days of slipped rotation while 5 other sessions were trained; decision #54 in `00`.)
- **Load floor:** no rule may set a load below one increment $\Delta$ (class B excepted: its added load may go negative, meaning assistance).

# 8. Progression rate from all data

The weekly rate $g_i$ is not fixed. It is learned from the full history of every exercise.

## 8.1 Time-weighted slope per exercise

Each past session of exercise $i$ gets the weight

$$\omega_t = 2^{-a_t / H}, \qquad H = 6 \text{ weeks}$$

where $a_t$ is the age of the session in weeks. With $y_t = \ln \hat E_t$ and $x_t$ the time in weeks, the WLS slope is

$$\hat g_i = \frac{\sum \omega_t (x_t - \bar x)(y_t - \bar y)}{\sum \omega_t (x_t - \bar x)^2}$$

where $\bar x$ and $\bar y$ are the $\omega$-weighted means. $\hat g_i$ is the fractional strength gain per week: 0.005 means 0.5%/week. It needs at least 3 sessions; with fewer, $N_i = 0$.

## 8.2 Hierarchical pooling

The estimates are pooled at three levels: **exercise → muscle group → global**. An exercise with little data borrows the trend of its muscle group, and the group borrows from the global trend.

$$g_{glob} = \frac{N_{glob}\,\hat g_{glob} + k\, g_0}{N_{glob} + k}$$

$$g_m = \frac{N_m\,\hat g_m + k\, g_{glob}}{N_m + k}$$

$$g_i = \frac{N_i\,\hat g_i + k\, g_m}{N_i + k}$$

- $\hat g_m$ and $\hat g_{glob}$ are the means of the exercise slopes in the group and overall, weighted by $N_i$.
- $N$ is the number of sessions behind each estimate.
- $g_0 = 0.005$/week is the starting prior, a typical rate for advanced lifters.
- $k = 6$, or $k = 3$ for primary lifts, which therefore follow their own data sooner.

## 8.3 Rate used for prescriptions

$$g_s = \frac{\mathrm{clip}(g_i,\ 0,\ 0.015)}{f_i}$$

The cap of 1.5%/week prevents runaway targets after an outlier session. A negative $g_i$ is not prescribed; it is handled by the fatigue rules in §9.

**Simulation note.** The learned rate tracked the true rate within about 0.1%/week. Its influence on outcomes was small, because rep floors and the "train to target RIR" rule dominate set targets. $H$, $k$, $g_0$ and the cap are kept at their defaults.

# 9. Fatigue management

## 9.1 Readiness residual

For each exercise in a session, the gap between performance and prediction is

$$\rho_i = \ln\frac{E_{obs}}{\hat E_{t-1}(1 + g_s)}$$

For timed exercises, $\rho_i = P_{obs} - (\hat P_{t-1} + g_s)$ (§10.3). $P$ is already on a log scale, so the growth rate is added, not multiplied. The session readiness $\rho$ is the mean over all exercises in the session.

## 9.2 Deload and reset rules

| Rule | Condition | Action |
|--------|----------------|----------------|
| **Global deload** | Mean $\rho$ of the last 5 sessions $< \rho_{thr}$ (§6), counting only sessions after the last deload | Next week is a deload week. The readiness window is then cleared. |
| **Manual deload** | User choice (for example travel or soreness) | Next week is a deload week |
| **Local reset** | WLS slope of $\ln \hat E_i$ over the last **8 weeks** $\le -1\%$/week, no load change for that exercise in those 8 weeks, and no global deload due | $w' = \lfloor 0.9\,w \rfloor_\Delta$ for that exercise only. Rebuild with rules A–C. |

**Deload week**

- Load: $\lfloor 0.9\,w \rfloor_\Delta$.
- Working sets: $\lceil \tfrac{2}{3} n \rceil$.
- Effort: stop at RIR ≥ 3.
- No progression decisions are made.
- Deload sessions are excluded from $\hat E$, the slopes and $\rho$.

## 9.3 Volume monitor

Hard sets per muscle group per week are counted as working sets with RIR ≤ 4. They are displayed for hypertrophy tracking only and do not change prescriptions. The display counts the chin-up for the biceps, while its pooling group (§8) stays the back (decision #50 in `00`).

# 10. Special exercise classes

## 10.1 Unilateral (U): single-arm pushdown, lunge

- Each side is logged separately.
- **Session e1RM:** $E = \min(E_L, E_R)$. The weaker side drives progression.
- **Trigger:** the rep total reaches ≥ $10n$ on **each side**.

## 10.2 Bodyweight-loaded (B): chin-up

**Total load:**

$$w = \overline{BW} + a$$

where $a$ is the added load (belt or dumbbell), negative for assistance, and $\overline{BW}$ is the 7-day average bodyweight on the session date (§11).

- All of §5–§9 is applied to the total load $w$.
- **Prescribed added load:** $a' = w' - \overline{BW}$, with $\Delta = 2$ kg.
- A bodyweight change therefore updates $E$ automatically: the same reps at a higher bodyweight count as a stronger session.

## 10.3 Timed (T): dumbbell carry

Carries have no reps, so the timed model replaces reps with time.

**Parameters**

- $T_{min} = 30$ s and $T_{max} = 60$ s.
- $\Delta = 2$ kg per hand.
- The load is per hand.

**Load–time relation.** Carry time falls as load rises, modelled as a power law:

$$t \propto w^{-b}$$

**Performance index.** This makes sessions at different loads comparable, and plays the role of $\ln \hat E$:

$$P = \ln w + \frac{\ln t}{b}$$

- $P$ uses the time of set 1.
- **Trend:** $\hat P$ is the EWMA of $P$ ($\alpha = 0.4$).
- **Slope:** $g_i$ is computed as in §8, using $\hat P$ instead of $\ln \hat E$.

**Exponent $b$**

- Default $b = 2$, a placeholder.
- **Recommended calibration test:** once, carry two loads to grip failure in one session, with full rest in between (for example 20 kg and 28 kg). Then $b = \ln(t_1/t_2) / \ln(w_2/w_1)$, clipped to $[1, 4]$.
- **Fallback fit:** once at least 3 different loads are logged, fit $\ln t = c + s\,x - b \ln w$ on sets below $T_{max}$, where $x$ is time in weeks. Clip $b$ to $[1, 4]$.
  - The time term separates load from strength growth. Capped sets carry no information about $b$, so they are excluded.
  - In simulation this fit remained imprecise (error about ±0.6), so the calibration test is preferred.

**Trigger.** All 3 sets reach ≥ $T_{max}$. Then $w' = w + \Delta$, and the new time target is

$$t' = \mathrm{clip}\left(5\left\lfloor \frac{t\,(w/w')^{b}}{5} \right\rfloor,\ T_{min},\ T_{max}\right)$$

**Below the trigger.** The target for all sets is

$$t_{next} = \mathrm{clip}\left(5\left\lceil \frac{t_{last}(1 + b\,m\,g_s)}{5} \right\rceil,\ T_{min},\ T_{max}\right)$$

- **Why the factor $b$:** raising $P$ by $g_s$ at a fixed load means multiplying $t$ by $e^{b g_s} \approx 1 + b\,g_s$.
- **Rounding:** targets are rounded to 5 s, so a target never moves by less than 5 s.
- **Floor (v1.2.1):** a target is never below $T_{min}$, even after a very short set.

**Miss.** If any set falls below $T_{min}$ on 2 consecutive sessions, then $w' = w - \Delta$.

# 11. Bodyweight module

## 11.1 Math

- **Daily entry:** one morning value per day. A new entry on the same day replaces the old one.
- **7-day average,** used in all calculations:

$$\overline{BW}_d = \frac{1}{|S_d|} \sum_{i \in S_d} BW_i$$

  - $S_d$ is the set of days with an entry in the 7 days ending on day $d$.
  - It requires $|S_d| \ge 3$. Otherwise the most recent available $\overline{BW}$, or the last entry, is used.
- **Weekly change:**

$$\Delta BW_{wk} = \overline{BW}_{\text{this week}} - \overline{BW}_{\text{last week}}, \qquad \%\Delta = \frac{\Delta BW_{wk}}{\overline{BW}_{\text{last week}}}$$

- **Typo guard:** if an entry differs from $\overline{BW}$ by more than 2 kg, the app asks for confirmation before saving.

## 11.2 UI requirements

The bodyweight source is the Renpho scale via Health Connect (`02_data_tracking`), with manual entry as fallback. The full UI is specified in `04_ui_ux_spec`.

| Element | Behaviour |
|--------|------------------------------|
| Quick entry | One numeric field (0.1 kg steps), pre-filled with the last value, one-tap save. Optional morning reminder. |
| Trend chart | Daily entries as dots plus a 7-day average line. Ranges: 4 weeks, 3 months, all. |
| Weekly summary | Weekly average, change in kg and %, number of days logged. |
| Missing days | Marked on the chart. Below 3 entries per 7 days, a warning shows that the fallback value is in use. |
| History | List of all entries, editable and deletable. Recalculation is automatic. |
| Link to training | Chin-up prescriptions show the $\overline{BW}$ value used. |

# 12. Worked examples

All numbers were recomputed in code.

**Example 1: load increase, standing barbell press (P, $\Delta = 2$).** Logged 50 kg × 10/10/10, set 1 at RIR 1.

- $E = 50\,(1 + 11/30) = 68.33$. Assume $\hat E = 68.33$.
- **Normal ($R^\ast = 2$):**
  - $\hat r(52) = 30\,(68.33/52 - 1) - 2 = 7.42$, which is below 8, so $k^\ast = 1$.
  - Next session: **52 kg × 7**.
- **Hardcore ($R^\ast = 1$):**
  - $\hat r(52) = 8.42 \ge 8$, but $\hat r(54) = 6.96 < 8$, so $k^\ast = 1$.
  - Target $\max(8, 8)$. Next session: **52 kg × 8**.

**Example 2: rep progression, same lift.** Logged 52 kg × 9/8/7, set 1 at RIR 2. Previous $\hat E = 68.33$; $g_i = 0.006$, $f_i = 1$, $d_i = 1$.

- $E = 52\,(1 + 11/30) = 71.07$, so $\hat E = 0.4 \cdot 71.07 + 0.6 \cdot 68.33 = 69.43$.
- **Normal:**
  - $E^\ast = 69.84$, so $r_{need} = \lceil 30\,(69.84/52 - 1) - 2 \rceil = 9$.
  - Targets **9 / 8 / 7** as minimums. Progress comes from going on to RIR 2.
- **Hardcore:**
  - $E^\ast = 69.43 \cdot 1.009 = 70.05$, so $r_{need} = 10$.
  - Targets are $\max(r_{need} - j + 1,\ r^{last}_j + 1)$: **10 / 9 / 8**.

**Example 3: bridge, dumbbell lateral raise (iso, $\Delta = 2$).** Logged 10 kg × 4×10, set 1 at RIR 1.

- $E = 13.67$.
- $\hat r(12) = 3.17$ in Normal and $4.17$ in Hardcore. Both are below 6, so the bridge applies.
- Next session: **set 1 at 12 kg × 6, sets 2–4 at 10 kg × 10**.

**Example 4: bodyweight-loaded, chin-up (Normal, $R^\ast = 2$).** $\overline{BW} = 78$ kg, added 8 kg, logged 3×10, set 1 at RIR 2.

- $w = 86$, so $E = 86\,(1 + 12/30) = 120.4$.
- $\hat r(88) = 9.0$, $\hat r(90) = 8.13$, $\hat r(92) = 7.26$, so $k^\ast = 2$.
- Next session: **added 12 kg × 8**.

**Example 5: timed, dumbbell carry ($b = 2$).**

- **Trigger met.** Logged 24 kg × 3×60 s, so $w' = 26$ kg.
  - $t' = 60\,(24/26)^2 = 51.1$, rounded down to **50 s**.
- **Below the trigger.** Next time at 26 kg, set 1 lasted 50 s, with $g_s = 0.005$ (Normal).
  - $50 \cdot 1.01 = 50.5$, rounded up to **55 s**.

**Example 6: pooling.** An exercise has $\hat g_i = 1.2\%$/week from 4 sessions, and its muscle group has $g_m = 0.5\%$/week.

- **Standard lift ($k = 6$):** $g_i = (4 \cdot 1.2 + 6 \cdot 0.5)/10 = 0.78\%$/week.
- **Primary lift ($k = 3$):** $g_i = 0.90\%$/week.

# 13. Default parameters

| Parameter | Value | Section |
|------------------|----------------|-----|
| EWMA factor $\alpha$ | 0.4 | 5.2 |
| Multi-increment threshold | $\hat r \ge 8$ | 7.1 |
| Rep floor | 6 | 7.1–7.4 |
| Rep ceiling per set | 12 | 7.3 |
| Default rep loss $d_i$ | 1 | 5.4 |
| Slope half-life $H$ | 6 weeks | 8.1 |
| Minimum sessions for a slope | 3 | 8.1 |
| Prior rate $g_0$ | 0.5%/week | 8.2 |
| Shrinkage $k$ (standard / primary) | 6 / 3 | 8.2 |
| Rate cap | 1.5%/week | 8.3 |
| Global deload threshold | Normal $-5\%$ / Hardcore $-3\%$, mean of 5 sessions | 9.2 |
| Scheduled deload | none | 9.2 |
| Local reset | 8-week slope $\le -1\%$/week, no load change in window | 9.2 |
| Rep floor $\delta$ | Normal $-1$ / Hardcore $+1$ | 7.3 |
| Increase trigger | total working-set reps ≥ $10n$ (option: every set ≥ 10) | 7.1 |
| Deload | load −10%, sets ×2/3, RIR ≥ 3 | 9.2 |
| Break threshold | > 14 days without any training, or > 28 days without the exercise; then −10% (v1.2.1: 14 days per exercise) | 7.4 |
| Carry $T_{min}$ / $T_{max}$ | 30 s / 60 s; time targets stay in this range | 10.3 |
| Per-exercise rep range (target max / rep cap) | none by default; all exercises 10 / 12 (see open item in `00`) | 7.1, 7.3 |
| Carry exponent $b$ | 2 until the calibration test (range 1–4) | 10.3 |
| Bodyweight average | 7 days, at least 3 entries | 11.1 |
| Typo guard | ±2 kg vs. $\overline{BW}$ | 11.1 |

# 14. Limitations and calibration

- **Epley accuracy.** Epley is reliable at roughly 3–12 reps to failure. Some machines and isolation lifts deviate. A per-exercise correction factor can later be fitted from AMRAP sets.
- **RIR accuracy.** Self-rated RIR is less accurate further from failure. An **AMRAP final set every 4–6 weeks** on primary lifts recalibrates $\hat E$.
- **Carry model.** The exponent $b = 2$ is an assumption until enough loads are logged. Grip, not total strength, usually limits the carry.
- **Machines.** Loads are not comparable between different machines or gyms. Each machine is its own exercise.
- **Hypertrophy.** The algorithm progresses load and reps. Weekly hard sets are monitored (§9.3) but not prescribed.
- **Validation.** The parameters in §13 were tuned in a Monte Carlo simulation of a synthetic lifter (see the simulation report). They are to be re-checked against real logs after 6–8 weeks.

# 15. Implementation notes (for the app build)

- **Engine:** a pure Dart module with no UI or storage dependencies. Its input is the exercise history plus settings; its output is the next prescription (loads, targets) and the derived values ($E$, $\hat E$, $g_i$, $\rho$).
- **Order per finished session:**
  1. Compute $E$ (or $P$) and $\rho$.
  2. Update $\hat E$, the history, $\hat g_i$ and $d_i$.
  3. Bridge handling.
  4. Trigger (A) or rep progression (B).
  5. Miss rule (C).
  6. Local-reset check.
- **Global checks per training day:** readiness window, deload decision for the next week, return after a break.
- **Deload sessions** are logged but skipped by every update step.
- **Configuration:** all §13 parameters live in one JSON object stored with the version string, so a quarterly change creates a new config, not new code.
- **Acceptance tests:** every worked example in §12 must reproduce exactly.
  - The simulation code (`sim.py`, class `Algo`, parameters `V11` plus `trigger="total"`) is the reference implementation for cross-checking on random histories. `engine/tool/crosscheck/spec_reference.py` adds this spec's adaptations to it (per-side unilateral trigger, per-exercise calibration day, v1.2.1 changes, the v1.2.2 break rule); `engine/test/crosscheck_test.dart` replays its histories.
- **Wearable data** (HRV, resting HR, sleep) is recorded but **not used** by v1.2 prescriptions. Whether to use it is a Q1 review decision.

# 16. Changelog

## v1.2.1 → v1.2.2 and program v2 (22 Dec 2026, in the calibration phase)

| # | Change | Reason |
|---|---|---|
| 1 | Return after a break (§7.4) only after a real break: > 14 days without any training since the exercise was last done, or > 28 days without the exercise. Config: `breakDays` 14 (now the no-training stretch) and the new `breakDaysExercise` 28 | Owner, after the first 3 weeks: the rotation slipped Chest & Back by 19 days while training went on, and the −10% targets were too light (overridden on every exercise); decision #54 |
| 2 | Program v2 (§3): Upper and Lower replace Arms & Shoulders and Chest & Back; 5 new exercises; 4 leave the program; rotation Push → Legs → Upper → Lower → Pull | Owner's program change, decision #52 |
| 3 | No warm-up sets in program v2 (§3); the logger no longer offers them (rows logged before stay). Warm-up sets were never passed to the engine, so prescriptions are unchanged | Owner: warm-ups depend on the day's state and mood, so they are neither planned nor recorded; decision #55 |

The cross-check fixtures are **unchanged**: in the simulated histories every gap is either a weekly slot or the full 3-week break of scenario D, which both rules treat alike. The new rule is covered by `rules_test.dart` ("a workout that slipped while training went on is no break"). The cross-check and worked examples keep program v1 (`programV1` in `engine/lib/src/program.dart`). Sessions are replayed with the current config, so the 21 Dec 2026 session no longer shows a break return in a replay; its logged loads are unchanged.

No change to the rep targets: the main compound lifts reached their targets at RIR 0 rather than 2 in the first three weeks, but the owner chose to observe this through the extended calibration first (decision #53).

## Program change (24 Nov 2026, no algorithm change)

Arms & Shoulders: cable rope pushdown replaces the overhead cable triceps extension (`00` #44). Algorithm version stays 1.2.1; the cross-check fixtures are unchanged (same exercise parameters).

## v1.2 → v1.2.1 (17 Nov 2026, before the experiment start)

| # | Change | Reason |
|---|---|---|
| 1 | Carry time targets below the trigger are clipped to $[T_{min}, T_{max}]$ | User decision: a target under 30 s contradicted the miss threshold |
| 2 | A mode or trigger change applies to the next prescription immediately | User decision |
| 3 | Optional per-exercise rep range (target ceiling, trigger reps per set, execution cap) in the config; none set by default | Mechanism for the cable-lift stall (open item in `00`) |
| 4 | Rep targets are at least 1 | Guard for 1-rep sets; no effect in simulation |
| 6 | Cable lateral raise and rear delt cable fly: $\Delta$ = 1.25 kg | Simulation, 40 runs per option (Normal): strength gain 17.2% vs 14.2% (2.5 kg) and ≈ 12.3% (rep range 15–20) |
| 5 | Unilateral trigger stated precisely: each side's total ≥ $10n$ (the reference simulation summed the weaker side per set) | Spec text §10.1 kept; reference adapted |

## v1.1 → v1.2

| # | Change | Reason |
|---|---|---|
| 1 | Total-reps trigger ($\sum r_j \ge 10n$) is the default. The every-set rule is now an option. | User decision after simulation: +0.4 pp per year, fewer stalled lifts |
| 2 | Version freeze per experiment quarter; implementation notes added | Experiment protocol (`03_analysis_plan`) |

## v1.0 → v1.1

Every change below comes from the simulation.

| # | Change | Reason |
|---|---|---|
| 1 | Readiness window cleared after each deload | v1.0 re-triggered deloads from stale residuals |
| 2 | Local reset: 8-week window, slope ≤ −1%/week, no recent load change (was 3–4 weeks, slope ≤ 0) | v1.0 reset each exercise about 14×/year, 67–76% of them false, producing a sawtooth with no net load gain |
| 3 | Scheduled deload removed. Global threshold Normal −5%, Hardcore −3%. | Fixed deloads cost strength in simulation. The triggered deload still catches real fatigue. |
| 4 | Normal rep floor = last reps − 1 (was last reps) | A single good day no longer sets a floor that forces misses |
| 5 | Carry residual: $P_{obs} - (\hat P + g_s)$ | v1.0 formula multiplied a log-scale value |
| 6 | Carry exponent: calibration test, or a fit with a time term on uncapped sets | v1.0 fit was confounded and stuck at the lower bound |
| 7 | Load floor of one increment | v1.0 resets could drive loads toward zero |
| 8 | Per-set targets after an increase defined; optional total-reps trigger added | The previous text was ambiguous. The every-set-≥-10 rule stalls lifts with steep rep drop. |
