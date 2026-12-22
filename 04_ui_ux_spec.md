---
title: "Gym App — Personal Performance Experiment"
subtitle: "04 — UI/UX and app build specification"
date: "16 November 2026"
---

# 1. Goal

A year-long experiment fails when logging becomes a chore. The app is designed so that **daily logging takes under 1 minute** and **workout logging feels faster than a paper notebook**.

**Friction budget**

| Moment | Max time | Max taps |
|---|---|---|
| Morning check-in | 30 s | 8 |
| Logging one set (no changes) | 2 s | 1 |
| Logging one set (changed reps or RIR) | 5 s | 3 |
| Session start + end questions | 30 s | 5 |
| Evening check-in | 15 s | 2 |
| Missed session | 10 s | 2 |

# 2. Design principles

1. **Pre-fill everything.** Prescribed load, target reps, "supplements taken", default gym. The user only corrects what differs.
2. **One tap = one fact.** Chips and steppers, no keyboards, except for optional notes and an exact load typed on purpose (decision #43).
3. **Automatic capture.** Timestamps, rest intervals, session duration, bodyweight, sleep, HR, steps.
4. **Never block training.** Every question can be skipped, and skipped answers stay `null`.
5. **Gym-proof.** Large targets (≥ 56 dp), one-handed use, works with sweaty hands, screen stays on during a workout, dark theme by default, readable at arm's length. Buttons are rectangular with soft corners (10 dp), not pills, with room between a control, its value and its helper text (decision #30 in `00`). Look (decision #46, replacing the grey brand colour of #32): inspired by the Nothing phone. Black background, tiles `#141414` with a 1 dp `#262626` line and 24 dp corners, white text, grey `#8A8A8E` secondary text, white primary buttons. **Red `#D71921` only for alerts** (missed day, typo check, rest past 3:00) **plus one decorative dot** under the active tab, which moves on a spring. Type: dot digits (Doto) for big numbers ≥ 28 dp, Inter (light headings, regular body), Space Mono for labels, chips and buttons (labels upper case). Progress as dots (sets, protein days, the week, steps); Today is a tile grid. Free fonts (SIL OFL) bundled in the app; iOS-style page transitions.
6. **Offline-first.** Everything works without a network; Health Connect syncs in the background.
7. **Show the why.** Each prescription shows its reason in one line, e.g. "+2 kg: 31 reps last time (≥ 30)", on the Train tab before the start. In the logger the exercise card shows only the name (owner, decision #46).
8. **No guilt UI.** Missed days are recorded neutrally; no streak shaming. A missed day's red dot is information (it also moves the workout along, #45), never a streak or a score.

# 3. Navigation

Bottom bar with 4 tabs: **Today · Train · Body · Insights**. Settings sit behind the top-right icon.

# 4. Screens and flows

## 4.1 Today (home)

Cards in time order. A card disappears once done.

| Card | Shown | Content |
|---|---|---|
| Morning check-in | until done | 7 rows of chips (§4.2) and a Done button |
| Today's workout | until today's session is done | The workout due (rotation, decision #45), exercise count, deload badge if any, **Start** button; on a rest day "Rest day · next workout on Thu 10 Dec" |
| Quick log | always | **Coffee now** (one tap logs the time and 1 cup; long-press for type and cups) · **Meal now** (snack / meal). Long-press any button to set the time for something logged late; tap a logged entry to change its time or delete it (decision #41) |
| Evening check-in | from 19:00 | Protein target "≈ 105 g today": yes / partly / no · supplements list, all pre-ticked · Done |
| Missed session | after 21:00 on a training day with no session | Reason chips (`02` §5.3) |
| Periodic tasks | when due | Measurements (every 2 weeks), photos (monthly), AMRAP week, carry calibration |
| Data status | on issues | "No Fitbit data for 26 h", "Renpho import due" |

## 4.2 Morning check-in (one screen, no scrolling)

```
Energy      [ low ] [ good ] [ high ]
Mood        [ low ] [ good ] [ high ]
Stress      [ low ] [ medium ] [ high ]
Sleep       [1] [2] [3] [4] [5]        Fitbit: 7 h 12 min
Soreness    [none] [mild] [moderate] [severe]
Illness     [none] [mild] [sick]
Alcohol yesterday  [0] [1] [2] [3] [4+]
                                   [ Done ]
```

- Defaults: **none** for soreness and illness, **0** for alcohol. These defaults are applied only when **Done** is tapped, which counts as confirmation.
- Energy, mood, stress and sleep have **no default**, so the answer is always deliberate.
- Today's weight and sleep are shown read-only from Health Connect, as a sanity check.

## 4.3 Train: workout logger

**Day picker** (before a session): "Due today: Pull" (or the next training day), the five workouts as chips in rotation order with the due one selected, and a **Weekly plan** button (decision #45).

**Session start** is a single sheet: "Last meal?" with chips (pre-filled from the Meal-now log) and gym (default). Tapping **Start** stamps `started_at`.

**Exercise list:** cards in program order. Each card shows its prescription line, for example:

> **Standing barbell press** · 42 kg · targets 9 / 8 / 7 · *"+2 kg: 31 reps last time"*

**Set row:**

```
Set 1   [ 42 kg ]   [−] 9 [+]   RIR [0][1][2][3][4][5+]   [ ✓ ]
```

On the phone this is laid out as the set name on its own line, then `[ 42 kg ] [−] 9 [+] [ ✓ ]`, then the RIR chips (decision #42 in `00`).

- Load and reps are pre-filled from the prescription. Tap the load to change it with ±increment and ±5×increment buttons; the number in that sheet can also be tapped to **type an exact load** (number keyboard, comma or point, 0.01 kg, at most 500 kg; decision #43). A changed load carries to the later sets of the exercise that had the same load (#42).
- **RIR is required** and has no default. ✓ stays disabled until an RIR chip is tapped, because this is the most important input.
- **The target RIR is shown, not pre-selected:** each working set's name line shows `TARGET RIR r*` (deload `r*+`) and the r* chip has a red outline; AMRAP sets show none (decision #51 in `00`).
- **✓** stamps `completed_at` and starts the **rest timer**, which shows elapsed time with a soft vibration at 2:00 and 3:00. Its ring of 60 dots has a red dot going round once in 2:00, leaving white dots behind; from 2:00 the whole ring is red (#46).
- **Swipe left** on a set: drop set, pain flag (0–10 slider and location), note.

**Class-specific rows**

| Class | UI |
|---|---|
| U | Each set has L and R sub-rows; the weaker side is logged first |
| B | Shows "BW 63.1 kg (7-day) + added [ 2 kg ]". Negative added load shows as "assist 4 kg". |
| T | Big stopwatch: Start / Stop per set, with the target time shown |
| Bridge | Sets at the new load are highlighted, e.g. "Set 1 · 14 kg (new)" |
| AMRAP | Banner: "Calibration set: go to failure. Predict your RIR first." |

**Exercise menu (three-dot button):** substitute (with reason chips; also after sets, for the remaining sets), skip (with reason chips), reorder ("Do this next", "Move to the end"; decision #38 in `00`).

**Finish:** tapping **Finish** (or the auto-suggestion 10 min after the last set) opens:

1. Session RPE: a 1–10 chip row (one tap).
2. Summary: targets hit, load increases earned, new best $\hat E$, next session's headline changes.

## 4.4 Body

- **Weight chart:** daily dots plus a 7-day line. Ranges: 4 weeks, 3 months, all.
- **Composition:** body fat %, lean mass, and Renpho CSV extras after each import.
- **Measurements:** 4 fields with ±0.5 cm steppers, the previous values shown, entered every 2 weeks.
- **Photos:** camera with a ghost overlay of the previous photo for pose matching. Stored only in app-private storage. Charts, measurements, photos and the periodic rules: decisions #33, #34 and #37 in `00`.
- **Protein:** today's target from the factor × 7-day weight, and the weekly adherence.

## 4.5 Insights (in-app, light)

Weekly view (tap a day to add or correct its check-ins, decision #39): sessions done or missed, missed-set rate, hard sets per muscle, readiness timeline, sleep, HRV and resting HR against baseline, adherence. The full analysis lives in the phase-2 dashboard (`03` §7). Definitions: decision #35 in `00`.

## 4.6 Settings

**Weekly plan** (decision #45: until calibration week 1 ends, the weekday of each workout, which sets the order; afterwards the next workout, the locked order and the training weekdays) · program editor · mode (Normal / Hardcore) · trigger · protein factor · supplement stack (name, dose, unit, schedule; doses empty until set) · HR max · notification times · Health Connect permissions · Renpho CSV import · export / backup · default gym (saved as typed, no Save button) · phase dates · algorithm version (read-only) · **delete dry-run data** (shown until it is used; decision #29 in `00`).

# 5. Notifications

| Notification | Time | Action buttons |
|---|---|---|
| Morning check-in | 07:30 (adjustable), or 15 min after the first Renpho weigh-in arrives | Opens check-in |
| Training reminder | Optional, user-set per weekday; only while the day has no session (decision #40) | Start session |
| Evening check-in | 21:00 | Protein **Yes** / **Partly** / **No** directly in the notification |
| Missed session | 21:30 on a training day with no session | Opens reason chips |
| Periodic | Sunday 09:00 when due | Measurements, photos, AMRAP week |
| Sync issue | When the Health Connect gap exceeds 24 h: added to the morning reminder's text (decision #27 in `00`); the Today data status card has the buttons | Open the Fitbit or Renpho app |

Rule: at most 3 notifications per day. The evening and missed-session notifications merge when both are due: one notification at the evening time, with the protein buttons (decision #23 in `00`).

**Home-screen widget:** Coffee now · Meal now · Snack now: three square buttons that log in the background without opening the app; the tapped button shows ✓ briefly (`home_widget`, decision #31).

# 6. Health Connect integration

- **Read permissions:** weight, body fat, lean body mass, BMI (Renpho); sleep sessions and stages, heart rate, resting heart rate, HRV, steps, exercise (Fitbit).
- **Sync:** on app open, plus a background job every 3 h. Only new records are read, using the last sync time per data type.
- **Source attribution:** each record stores its origin app (data origin), so Renpho and Fitbit weights are never mixed.
- **Onboarding:** one permissions screen that explains why each type is needed. The app works fully without the permissions (manual fallback).

# 7. Technical architecture

| Layer | Choice |
|---|---|
| Framework | Flutter (Android only, phase 1) |
| State | Riverpod |
| Database | Drift (SQLite), tables as in `02` |
| Health data | `health` package (Health Connect), with a Kotlin platform channel for any missing type |
| Background jobs | `workmanager` |
| Notifications | `flutter_local_notifications` |
| Charts | `fl_chart` |
| Home-screen widget | `home_widget` (owner approved, decision #31) |
| Export | CSV zip via the share sheet; weekly auto-backup to a user-chosen folder |
| Algorithm engine | Pure Dart package `engine/`, no Flutter imports, 100% unit-tested |

**Module structure**

```
lib/
  data/        drift tables, DAOs, health_connect sync, csv import/export
  engine/      algorithm v1.2.2 (pure Dart), config JSON, tests
  features/    today/, train/, body/, insights/, settings/
  shared/      widgets (chips, steppers, set row), theme
```

**Engine tests**
1. Every worked example in `01` §12 must reproduce exactly.
2. Property tests: loads never fall below the increment; deload sessions don't change $\hat E$.
3. Cross-check against `sim.py` on random histories (tolerance ±0.01 kg on $\hat E$).

# 8. Build milestones (for the coding session)

| # | Milestone | Done when |
|---|---|---|
| M1 | Data model, program seed, workout logger | Full session logged offline; CSV export works |
| M2 | Algorithm engine v1.2.1 and prescriptions in the logger | All engine tests pass; reasons are shown |
| M3 | Today screen: check-ins, quick logs, missed sessions, supplements, notifications | One full day logged within the friction budget |
| M4 | Health Connect sync (Renpho, Fitbit) and Renpho CSV import | Weight, sleep, HRV, resting HR and steps appear automatically |
| M5 | Body tab, measurements, photos, insights, backup | Weekly view correct on test data |
| M6 | Dry run | 1 week of real use before 1 Dec; fix friction issues |

**Acceptance for experiment start:** M1–M4 complete. M5 may finish during the calibration weeks (1–14 Dec).
