---
title: "Gym App — Personal Performance Experiment"
subtitle: "02 — Data tracking specification (data dictionary)"
date: "16 November 2026"
---

# 1. Purpose and principles

This document defines **every data point** the experiment records. For each one it gives the type, the allowed values, the source and the timing. It is the contract between the app (`04_ui_ux_spec`), the algorithm (`01_algorithm_spec_v1.2`) and the analysis (`03_analysis_plan`).

**Principles**

1. **Automatic first.** Anything a device or the phone can capture is never typed by hand.
2. **Raw data is kept forever.** Derived values are recomputed from raw data and never overwrite it.
3. **Missing means missing.** An unanswered field is stored as `null`, never as zero or as a default.
4. **Every row has a time.** Timestamps are ISO 8601 with UTC offset, e.g. `2026-12-01T18:42:10+01:00`.
5. **Logging budget.** Morning ≤ 30 s. Session ≤ 2 min beyond logging the sets. Evening ≤ 15 s.

**Sources**

| Code | Source |
|---|---|
| `M` | Manual entry in the app |
| `A` | Automatic in the app (timestamps, timers, computed) |
| `HC-F` | Health Connect, written by the Fitbit (Google Health) app |
| `HC-R` | Health Connect, written by the Renpho Health app |
| `CSV-R` | Renpho CSV export, imported monthly |
| `D` | Derived (computed from other fields) |

**Tier.** **Core** fields are always collected. **Optional** fields can be switched off in settings without breaking the analysis.

# 2. Experiment timeline

| Phase | Dates | Data use |
|---|---|---|
| Dry run | late Nov 2026 | App testing; data is discarded, including Health Connect and Renpho measurements, tape measurements, photos and carry tests (`00` #49); nothing before 1 Dec is imported |
| **Calibration** | 1 Dec 2026 – 10 Jan 2027 (extended on 22 Dec, `00` #53; program v2 from 22 Dec) | All data is logged and flagged `phase = calibration`; the carry calibration test is done. No wearable data: the Fitbit arrives in January 2027 and its baselines form over its first 14 days worn (`00` #48). |
| **Analysis period** | from 11 Jan 2027 (was 15 Dec 2026), at least 6 months (target 12) | All data is analysed. Rows from 15–22 Dec 2026 were relabelled `calibration` (`00` #53) |
| Quarterly reviews | ~11 Apr, 11 Jul, 11 Oct 2027, 11 Jan 2028 | `03_analysis_plan` |

Dates shift with the app's readiness. All phase boundaries are stored in settings, not hard-coded.

# 3. Settings and static configuration

| Field | Type | Values / default | Source |
|---|---|---|---|
| `program` | list | 5-day split, 37 exercises, program v2 (`01` §3; 36 in v1) | `M` (seeded) |
| `exercise.class` | enum | `R`, `U`, `B`, `T` | seeded |
| `exercise.increment_kg` | number | 2 (dumbbell/barbell), 2.5 (machine/cable) | seeded |
| `exercise.muscle_group`, `exercise.primary`, `exercise.iso` | enum / bool | per `01` §3 | seeded |
| `mode` | enum | `normal` (default), `hardcore` | `M` |
| `trigger` | enum | `total_reps` (default), `every_set` | `M` |
| `protein_factor_g_per_kg` | number | 1.7 (range 1.6–2.2) | `M` |
| `supplements[]` | list | creatine, omega-3, chia seeds (daily); vitamin D (weekly, day to be set). Each has `name`, `dose`, `unit` and `schedule`; dose and unit are **empty until confirmed**. | `M` |
| `hr_max_bpm` | int | `null`, then estimated as $208 - 0.7\times\text{age}$ until measured | `M` / `D` |
| `default_gym` | string | user-defined | `M` |
| `phase_dates` | dates | calibration start/end, analysis start | `M` |
| `algorithm_version` | string | `1.2.2` (sessions before 22 Dec 2026: `1.2.1`) | `A` |

# 4. Daily records

## 4.1 Morning check-in (core, ≤ 30 s)

| Field | Type | Values | Source |
|---|---|---|---|
| `date` | date | local date | `A` |
| `energy` | ordinal | `low`=1, `good`=2, `high`=3 | `M` |
| `mood` | ordinal | `low`=1, `good`=2, `high`=3 | `M` |
| `stress` | ordinal | `low`=1, `medium`=2, `high`=3 | `M` |
| `sleep_quality` | ordinal | 1–5 (1 = very poor, 5 = excellent) | `M` |
| `soreness` | ordinal | 0 none, 1 mild, 2 moderate, 3 severe | `M` |
| `illness` | enum | `none`, `mild`, `sick` | `M` |
| `alcohol_prev_day_units` | ordinal | 0, 1, 2, 3, 4+ (1 unit ≈ 10 g alcohol) | `M` |
| `checkin_time` | timestamp | — | `A` |

## 4.2 Through the day (core)

| Field | Type | Values | Source |
|---|---|---|---|
| `caffeine_events[]` | list | `timestamp`, `amount` = cups (default 1), `type` (`coffee` default, `espresso`, `energy drink`, `pre-workout`, `other`) | `M` (one tap) |
| `meal_events[]` | list | `timestamp`, `size` (`snack`, `meal`) | `M` (one tap, optional) |

## 4.3 Evening check-in (core, ≤ 15 s)

| Field | Type | Values | Source |
|---|---|---|---|
| `protein_target_hit` | enum | `yes`, `partly`, `no` | `M` |
| `supplements_taken[]` | list | per scheduled supplement: `taken` (bool), pre-filled as taken | `M` |
| `notes` | text | free text, optional | `M` |

## 4.4 Body composition (core, daily on waking)

**Measurement protocol:** on waking, after the toilet, before eating or drinking, same scale position, barefoot.

| Field | Unit | Source |
|---|---|---|
| `weight` | kg | `HC-R` (fallback `M`) |
| `body_fat_pct` | % | `HC-R` |
| `lean_body_mass` | kg | `HC-R` |
| `bmi` | — | `HC-R` / `D` |
| `muscle_mass`, `skeletal_muscle_pct`, `body_water_pct`, `bone_mass`, `visceral_fat`, `subcutaneous_fat_pct`, `protein_pct`, `bmr_kcal`, `metabolic_age` | as in Renpho | `CSV-R` (monthly import) |

Values from bioimpedance (BIA) are noisy. The analysis uses **7-day averages** only.

## 4.5 Wearable, daily (core, automatic)

| Field | Unit | Source |
|---|---|---|
| `sleep_start`, `sleep_end` | timestamp | `HC-F` |
| `sleep_duration` | min | `D`: session length minus awake stages |
| `sleep_stage_awake/light/deep/rem` | min | `HC-F` |
| `resting_hr` | bpm | `HC-F` |
| `hrv_rmssd` | ms | `HC-F` (nightly) |
| `steps` | count | `HC-F` |
| `hr_samples` | bpm, timestamped | `HC-F`. Kept only for workout windows plus 30 min after them, to limit storage. |

**Implementation note.** Data types are read with the Flutter `health` package. Verify that each type is supported on Health Connect in the version used. If HRV or resting HR is missing, use a small Kotlin platform channel to the Health Connect SDK.

# 5. Training records

## 5.1 Session (core)

| Field | Type | Values | Source |
|---|---|---|---|
| `session_id` | uuid | — | `A` |
| `planned_day` | enum | `push`, `pull`, `legs`, `arms_shoulders`, `chest_back` | `A` |
| `started_at` | timestamp | first tap on "Start" | `A` |
| `ended_at` | timestamp | tap on "Finish" (auto-suggested 10 min after the last set) | `A` |
| `duration_min` | number | — | `D` |
| `time_of_day_h` | number | local hour of `started_at`, decimal | `D` |
| `gym` | string | default gym, changeable | `M` |
| `last_meal` | enum | `fasted`, `<1h`, `1-2h`, `2-3h`, `3h+` (pre-filled from `meal_events`) | `M` / `D` |
| `last_meal_size` | enum | `snack`, `meal` | `M` / `D` |
| `session_rpe` | int | 1–10, asked at the end | `M` |
| `is_deload` | bool | from the algorithm | `A` |
| `algorithm_version`, `mode`, `trigger` | string | snapshot at session start | `A` |
| `phase` | enum | `calibration`, `analysis` | `A` |

## 5.2 Set (core)

| Field | Type | Values | Source |
|---|---|---|---|
| `set_id`, `session_id`, `exercise_id` | ids | — | `A` |
| `set_index` | int | 1… | `A` |
| `set_type` | enum | `warmup`, `working`, `drop`, `amrap` (`warmup` only in rows logged before 22 Dec 2026, #55) | `A` / `M` |
| `side` | enum | `both`, `left`, `right` (class U only) | `A` |
| `load_kg` | number | per dumbbell / per hand / added load (class B, may be negative) | `M` (pre-filled) |
| `bw_used_kg` | number | 7-day average bodyweight used (class B) | `A` |
| `reps` | int | — | `M` (pre-filled with the target) |
| `rir` | ordinal | 0, 1, 2, 3, 4, 5+ | `M` |
| `duration_s` | int | class T (stopwatch) | `A` |
| `completed_at` | timestamp | — | `A` |
| `target_load_kg`, `target_reps`, `target_time_s` | number | prescription snapshot | `A` |
| `pain` | int | 0–10, default 0 | `M` (only when flagged) |
| `pain_location` | enum | `shoulder`, `elbow`, `wrist`, `lower_back`, `knee`, `hip`, `other` | `M` |

## 5.3 Changes and misses (core)

| Record | Fields |
|---|---|
| `substitution` | `session_id`, `planned_exercise_id`, `used_exercise_id`, `reason` (`equipment_busy`, `pain`, `time`, `other`) |
| `skipped_exercise` | `session_id`, `exercise_id`, `reason` (same options) |
| `missed_session` | `date`, `planned_day`, `reason` (`tired`, `no_time_work`, `travel`, `injury_pain`, `illness`, `social_event`, `low_motivation`, `gym_closed_crowded`, `planned_rest`, `other`), `note` |

## 5.4 Algorithm outputs (core, automatic)

Stored per exercise and session so the analysis never needs to rerun the engine:

- **Estimates:** $E$, $\hat E$, $\hat g_i$, $g_i$, $g_s$, $d_i$, $\rho_i$.
- **Session readiness:** $\rho$ for the whole session.
- **State:** the bridge state.
- **Events:** increase, bridge, miss-drop, local reset, deload decision.
- **Next prescription.**

# 6. Periodic records

| Record | Frequency | Fields | Tier |
|---|---|---|---|
| `measurements` | every 2 weeks (Sunday morning) | waist at the navel, chest, right upper arm flexed, right mid-thigh (cm, tape) | core |
| `progress_photos` | monthly | front, side, back. Same light, time and pose. Stored locally only. | optional |
| `amrap_test` | every 6 weeks, primary lifts | last working set to failure (`set_type = amrap`), with the RIR you would have predicted before the set (stored in `rir`; the engine uses RIR 0 for it, `00` decision #34) | core |
| `carry_calibration` | once, during calibration | two loads to grip failure in one session: $w_1, t_1, w_2, t_2$ | core |
| `hr_max_test` | optional, once | highest HR seen in a hard session or test | optional |

# 7. Derived variables (computed, never typed)

| Variable | Definition |
|---|---|
| `bw_7d` | Mean bodyweight of the last 7 days, requiring ≥ 3 entries (`01` §11) |
| `protein_target_g` | `protein_factor_g_per_kg × bw_7d`, rounded to 5 g. Shown each evening. |
| `rest_before_s` | `completed_at` of this set minus that of the previous set in the session |
| `hours_since_caffeine` | `started_at` minus the last caffeine event of that day before the session (`null` if none) |
| `caffeine_cups_before` | Cups in the 6 h before `started_at` |
| `hours_since_meal` | From `meal_events`, if logged; else from `last_meal` |
| `sleep_prev_night` | Sleep session ending on the morning of the session date |
| `hrv_dev` | $\ln(\text{HRV}_{today} / \overline{\text{HRV}}_{7d})$, baseline excludes today |
| `rhr_dev` | $\text{RHR}_{today} - \overline{\text{RHR}}_{7d}$ (bpm) |
| `session_hr_avg`, `session_hr_max` | From `hr_samples` between `started_at` and `ended_at` |
| `trimp` | Banister training impulse: $\sum_t \Delta t\cdot x_t\cdot 0.64\,e^{1.92x_t}$, where $x_t = (HR_t - RHR)/(HR_{max} - RHR)$ |
| `weekly_hard_sets[muscle]` | Working sets with RIR ≤ 4 per muscle group per week |
| `adherence_*` | Share of planned sessions done; check-ins completed; supplements taken; protein `yes` |
| `missed_set` | Working set with `reps < target_reps` (or time below target) |

**Note on calories.** Wrist HR is a poor estimate of energy cost during lifting. `trimp` and `session_hr_avg` are used as **relative** load indicators only. Energy balance is inferred from the `bw_7d` trend, not from calorie numbers.

# 8. Data quality rules

| Rule | Action |
|---|---|
| Weight differs from `bw_7d` by > 2 kg | Ask for confirmation |
| Load differs from the prescription by > 30% | Ask "typo?" before saving |
| Reps > 30 or RIR > 5 | Block and correct |
| Session longer than 3 h with no set in the last 30 min | Auto-finish at the last set + 10 min, and mark `ended_auto = true` |
| Health Connect gap > 24 h | Show a banner on the home screen; no imputation. Renpho weight: after 48 h, since the scale is used once a day (`00` decision #27) |
| Morning check-in done after 12:00 | Keep it, and flag `checkin_late = true` |
| Records edited after the day ends | Keep the original value and an audit row (`edited_at`, `old_value`) |

**Completeness target:** ≥ 85% of morning check-ins and ≥ 90% of planned sessions logged (done or missed), per quarter.

# 9. Storage and export

- **Storage:** local SQLite (Drift). All tables carry `created_at`, `updated_at` and `phase`.
- **Export:** one CSV per table plus `settings.json`, zipped, sent through the Android share sheet. An automatic weekly backup file goes to a user-chosen folder (`00` decision #36). Progress photos are never exported or backed up.
- **Import:** Renpho CSV (monthly). Duplicate rows are merged by timestamp.
- **Privacy:** no cloud backend in phase 1. The phase-2 dashboard reads the exported files.
