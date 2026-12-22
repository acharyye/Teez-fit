# Handoff: gym-app build

**Session 8 (22 Dec 2026).** Experiment running since 1 Dec. Work in this order:
- **#50** chin-up hard sets count for the biceps in Insights (`hardSetGroupOverrides` in `features/insights/weekly.dart`, display only; `muscle_group` stays `back` for the engine's pooling). **#51** target RIR shown on working sets (`RepSetRow`: `TARGET RIR r*`, `rirTarget-…` key; `ChoiceRow.marked` red outline; not pre-selected; none on AMRAP). Both **installed on the phone 22 Dec 17:18** (`gym-s8-rir-arm64.apk`).
- **Data review** of the owner's export (pulled from `/sdcard/Download/Telegram/gym_export_2026-12-22_1655.zip` into the session scratchpad, not kept): main compound lifts (chin-up, close-grip bench, seated DB press, lat pulldown) reach rep targets at RIR 0 instead of 2 (−1.4 reps on average, worse each set; E flat/down); isolation and machine lifts are easy (+1.4; owner stops at 10 reps at RIR 2–3); owner ramps loads across sets (engine uses set 1); 7 missed days, Push done once; Chest & Back's 19-day slip triggered the −10% break rule on 21 Dec.
- **#52 program v2**, **#53 calendar restart**, **#54 algorithm v1.2.2** (see `00`, `01` §3/§7.4/§13/§16, `02` §2, `03`):
  - Engine: `TrainingDay` gains `upper`, `lower` (+ `retired` getter; `armsShoulders`/`chestBack` kept for old rows). `programV1` = old list (cross-check, worked examples use it); `defaultProgram` = v2 (37 exercises; new: `romanian_deadlift`, `hack_squat_machine`, `single_leg_extension` (U), `seated_leg_curl`, `seated_calf_raise`, start loads are estimates; `hamstring_curl_machine` named "Lying leg curl"). Break rule: `_longestIdle(s.lastDay, day) > breakDays (14)` or `gap > breakDaysExercise (28)`; config version `1.2.2`. `spec_reference.py` mirrors it; regenerated fixtures were byte-identical (not rewritten). New test in `rules_test.dart`.
  - App: `syncProgram()` now also moves program exercises (day, position, name, set counts) and puts removed ones after the program in order; `migrateToProgramV2()` (runs on open, no-op once settings are v2) → `toProgramV2()` in `settings.dart` (`rotationV2` Push→Legs→Upper→Lower→Pull on the same weekdays; `analysisStartV2` 2027-01-11) and relabels `analysis` rows created before 11 Jan as `calibration`. Default schedule Mon Push, Tue Legs, Wed Upper, Thu Lower, Fri Pull. Day names `Upper`/`Lower` in `plan.dart`, `planner.dart`; plan screen lists only non-retired days.
  - Tests: engine 58 pass; app **151 pass** (also fixed the 2 old `today_flow_test` failures by backdating the seed). Schedule, weekly plan and data-layer tests updated; new: v1→v2 sync, migration-once, `toProgramV2`.
  - **Checked on the owner's real export** (throwaway test in scratchpad loading the CSVs into an in-memory DB): rotation becomes Tue Push, Wed Legs, Fri Upper, Sat Lower, Sun Pull; next workout Push; 2 analysis sessions → calibration; 9 sessions replay; prescriptions sane. Note: Upper's incline DB press shows 22 kg (set 1 of the owner's 22→28→30 ramp) and wide-grip row 54 kg: the ramp pattern, the owner can pick loads.
- **Owner's choices still in force:** "calibrate the main lifts more" = observe only (no algorithm change for RIR-0 targets now; **review the calibration data before 11 Jan**).
- **Installed on the phone 22 Dec 18:27** (`gym-s8-program-v2-arm64.apk`, `install -r`, data kept; the phone was still connected at 192.168.178.22:44019, no pairing needed). The owner opened the app; screenshots only (no taps): Train shows "Due today: Push" with day chips Push/Legs/Upper/Lower/Pull; Weekly plan shows "Next: Push today", order Push → Legs → Upper → Lower → Pull, days Tue/Wed/Fri/Sat/Sun. The analysis → calibration relabel was not checked on the phone (only on the export in tests); check it in the next export.
- **#55 no warm-up sets** (owner, while deciding the Upper warm-ups: "warm-ups are optional, based on state and mood; don't record or plan them; remove the button"). Found first: the logger never read the program's `warmupSets`; warm-up rows appeared only via a "+ Warm-up" button. Now: `defaultProgram` routes every v1 exercise through `_v1`, which leaves out `warmupSets` (so all v2 counts are 0; the Lower consts lost theirs); `programV1` keeps its counts (cross-check). `exercise_card.dart`: `extraWarmups` and the button are gone; warm-up rows already logged still show (load from the logged row). The drop-set button is unchanged. Tests: `data_layer_test` sync test checks every program exercise has 0 warm-ups; `logger_flow_test` checks no warm-up row and no "Warm-up" text. Engine 58, app 151 pass; analyze clean. Specs: `00` #55, `01` §2 (glossary), §3 (v2 table: all `nW+3` → `3`, note under the v2 heading), §16 row 3; `02` §5.2 (`set_type warmup` only in rows before 22 Dec).
- **Installed on the phone 22 Dec 18:38** (`gym-s8-nowarmup-arm64.apk`, `install -r`, data kept). Not checked on screen: the missing button shows only inside a running workout; the owner sees it at the next session.
- PDFs not regenerated. Everything committed and pushed at the end of the session (private repo, see the rules below).

**Session 7 (1 Dec 2026):** decision **#49**. The owner had tapped "Delete dry-run data", but the Body weight charts still showed the dry run's Renpho weights, which #29 kept on purpose. Now:
- `deleteDryRunData` (`lib/data/dry_run.dart`) deletes **every** `phase = dry_run` row: also scale weights, `health_records`, `renpho_measurements`, `measurements`, `progress_photos` (and their files in `photoDir`, passed from `DryRunSection` only when photos exist) and `carry_calibrations`. The owner chose "remove everything", photos included. `DryRunCounts` has `healthData`, `measurements`, `photos`, `carryTests`, so the Settings → Dry run section reappears while such rows exist.
- `HealthSync` never reads before `calibrationStart` (`_from` clamps the window, `_store` gets only points from the start on). Otherwise the 7-day look-back would re-import 24–30 Nov from Health Connect, which keeps its own copy. `importRenpho` leaves out pre-start rows (`RenphoImportResult.earlier`).
- Tests: `settings_flow_test.dart` (all kinds deleted, photo file gone; calibration rows untouched), `sync_test.dart` (pre-start points ignored on a full sync; the look-back test now checks the clamp and the look-back), `renpho_csv_test.dart`. 142 app tests pass; **2 fail for a reason unrelated to #49**: `today_flow_test` "missed session card…" and "a missed training day…" use 30 Nov while the seed's `createdAt` is the real clock, so since 1 Dec, 30 Nov is "before first use". Fix: backdate the exercises' `createdAt` in those tests.
- **Installed on the phone 1 Dec 23:26** (`build/phone/gym-s7-reset-arm64.apk`, `install -r`, data kept). The owner taps Settings → Dry run → Delete dry-run data again; never trigger it over adb. Old weekly backup zips (if any) still hold the dry-run rows; they were not touched.
- Specs: `00` #49, `02` §2. PDFs not regenerated.

**Session 6 (29 Nov 2026):** decision **#48**: the Fitbit Air is postponed to January 2027. The experiment starts on 1 Dec without wearable data; prescriptions are unaffected. Recorded in `00` (§3, #48, §5), `02` §2 and `03` §3. No code change. The PDFs of these specs were not regenerated.

**Session 5 (24 Nov 2026)**, from the owner's testing on the phone. Three changes are built and tested. **Installed on the phone on 24 Nov at 18:25** (`build/phone/gym-s5-plan-arm64.apk`, `install -r`, data kept); the owner checks them there:
- **#43** an exact load can be typed in the load sheet (`parseLoad`, `_LoadSheet` in `features/train/set_rows.dart`).
- **#44** Arms & Shoulders: the cable rope pushdown (`cable_rope_pushdown`) replaces the overhead cable triceps extension. `AppDatabase.syncProgram()` runs on every open: it adds new program exercises and sets `in_program = false` on removed ones, deleting nothing.
- **#45** weekly plan and rotation:
  - `Settings.rotationStart` (calibration start + 7 days), `rotation`, `trainingWeekdays`/`trainingDays`, `trainsOn`, `nextAfter`, `plannedOn(d, lastDone:)` and `nextTrainingDate`; `assignWorkout()` (swap/move).
  - UI in `features/settings/plan_screen.dart` (`WeeklyPlanScreen`), opened from Settings and the Train app bar.
  - `lastFinishedProvider` moved to `app/providers.dart`; new `lastWorkoutBeforeProvider(date)`. `planReminders(lastWorkout:)` projects later days. `weekInsights` continues the rotation from the last session before the week.
  - Tests: `test/data/schedule_test.dart`, `test/features/weekly_plan_test.dart`, and new cases in `set_row_test.dart` and `data_layer_test.dart`. 140 app tests and 57 engine tests pass.
  - The UI was checked only in widget tests at phone size, not on the emulator.
- **Data check (24 Nov, from the owner's CSV export):**
  - 7 days of check-ins, 3 sessions, Renpho weight and fat % via Health Connect, all stored correctly with local offsets.
  - Steps come from Health Connect's own phone counter (`com.android.healthconnect.phone.*`), not Samsung Health; there are none for 18 and 20 Nov in Health Connect itself. The Fitbit will be preferred automatically (`stepsOn`).
  - Renpho wrote the 23 Nov weigh-in twice, 8 s apart. The first-weigh-in rule handles it.
  - Fixed: a sync no longer rewrites unchanged Health Connect rows, so `updated_at` means "last changed" (`DoUpdate where`, test in `sync_test.dart`). Not yet on the phone.
  - Open questions for the owner: the 2-minute Legs test session on 18 Nov (calf raise 80 kg would become the start load on 1 Dec); chin-ups logged as +14/+20 kg added weight; the default gym is empty.
- **Redesign (#46), built 24 Nov; installed on the phone 21:23 (`build/phone/gym-s5-design-arm64.apk`, also carries the `updated_at` sync fix):**
  - Tokens and text roles are in `shared/theme.dart` (`kTile`, `kLine`, `kGrey`, `kRed`, `kTileRadius`, `numberStyle()`, `kLabelStyle`). Fonts are in `assets/fonts/` with their OFL texts, registered in `main.dart`.
  - Shared parts: `shared/dots.dart`. Today tiles: `features/today/tiles.dart`.
  - Restyled: the nav bar (red spring dot), quick log (3 tiles), the set row (Doto kg via `loadLabel`, white ✓), the exercise card (mono name, set dots), the rest timer (`DotRing` in the bottom bar), the Train day picker (exercise tiles).
  - Checked on the emulator at A55 size: Today and the Train picker. The logger in a running session was not checked visually (widget tests only).
  - Second round, after the owner's phone check (24 Nov, 21:40, `gym-s5-design2-arm64.apk` installed):
    - Selected chips were white on white (the supplements). The chip label colour is now a `WidgetStateColor`; test in `test/shared/theme_test.dart`.
    - Insights: each section is a tile. Day cells are dots like Today's (red for missed or not logged). Adherence has dot rows; hard sets are dot bars.
    - Body: each section is a tile, with the 7-day average in dot digits.
    - Empty values show 4 empty dots instead of a dot-digit "--".
    - Checked on the phone by screenshots.
  - Third round (owner, 24 Nov, during a dry-run workout; installed on the phone 21:54 as `gym-s5-design3-arm64.apk`):
    - Logger cards show only the exercise name.
    - The rest ring is now 60 dots with a red seconds hand, one lap in 2:00 (`restRingState` in `shared/dots.dart`, tested in `test/shared/theme_test.dart`); from 2:00 the whole ring is red.
  - **App icon (#47):** the rest ring, installed on the phone 22:06 (`gym-s5-icon-arm64.apk`). Files: `res/mipmap-anydpi-v26/ic_launcher.xml`, `res/drawable/ic_launcher_foreground.xml`, `ic_launcher_monochrome.xml`, `ic_stat_gym.xml` (the notification icon, used in `reminders.dart`), `res/values/ic_launcher_colors.xml`, `res/raw/keep.xml` (keeps `ic_stat_gym` in release), and the legacy `mipmap-*/ic_launcher.png`. They were generated by a Pillow script in the session scratchpad (not kept); to change the icon, edit the vector XML directly.
  - Still open: the charts (fl_chart) are lines and dots, not dot-matrix; the home-screen widget is not restyled; the logger during a running workout hasn't been seen on a real screen.
  - The mockup: https://claude.ai/artifact/8ZyKnP3d5ktXUAYxm5rpqP.
  - Tests: 141 pass. Test helpers read `Text.rich` via `textSpan.toPlainText()`; tab and Start labels are upper case.

Updated 19 Nov 2026, end of session 4. **M5 is built** (Body charts, measurements, progress photos, periodic card + Sunday notification, AMRAP week, carry calibration, Insights weekly view, weekly auto-backup; decisions #33–#37) and checked on the emulator. Then, at the owner's request ("close the gaps before the dry run"), the remaining spec 04 gaps: exercise reorder and substitution after sets in the logger (#38), adding/correcting check-ins from Insights (#39), the optional training reminder (#40). Then quick-log times (#41): set the time when logging late, change or delete a logged coffee/meal. Then, from the owner's first workout on the phone: the set row's kg button was squeezed to 44 dp on the A55 and couldn't be used; fixed with the set name on its own line, and a changed kg now carries to the later sets (#42). The APK with all of this, `build/phone/gym-m5-gaps3-arm64.apk`, was **installed on the phone on 19 Nov at 18:32** (`adb install -r`, data kept; package `com.atech.gym_app`). The on-phone checks are still open (see Next steps). Before that, M1–M4 were built and are in use on the owner's phone.

> **UI review pending (owner, 18 Nov):** "It is okay for now, but the UI overall needs work. The detailed review will be done once we make further progress." Don't start a broad redesign on your own: build M5 in the current style (#30, #32), keep UI code tidy and themeable (colours, spacing and shapes from `shared/theme.dart`, no hard-coded values in screens), and collect UI issues you notice in "Known gaps → UI" for that review.

## Rules from the owner (standing)

- **Git:** the owner had the project committed and pushed on 22 Dec 2026 (first commit `fce35bf`) to the **private** GitHub repo `ParahatAtekov/gym-app` (remote `origin`, SSH). Commit or push again only when the owner asks. Keep the repo private: HANDOFF and the specs hold the owner's body data and phone details.
- **Ask before adding any dependency** that spec `04` §7 doesn't name. Approved so far: `flutter_riverpod`, `drift`, `drift_flutter`, `path_provider`, `share_plus`, `archive`, `uuid`, `wakelock_plus`, `flutter_local_notifications` (added in M3), `timezone` (approved in session 2; only `tz.UTC` is used), `health` and `workmanager` (added in M4, named by the spec), `home_widget` 0.10 (owner approved 18 Nov), `fl_chart` 1.3 (named by the spec, added in M5), `camera` 0.12 (owner approved 19 Nov for the photos; the plugin's `RECORD_AUDIO` is removed in the manifest), and the dev tools `drift_dev` and `build_runner`.
- **Machine and phone rules:** read [.claude/ENVIRONMENT.md](.claude/ENVIRONMENT.md) before any build, emulator or device step.
  - The machine has 7 GB RAM: never run Gradle and the emulator at the same time.
  - The owner's phone is reachable only over Wi-Fi adb, only this app may be touched, and nothing on it is ever deleted.
- **Tooling** follows an evidence rule: skills and optimisations need evidence and must not hurt performance. The decisions are in [.claude/TOOLING.md](.claude/TOOLING.md). Don't add skills or a generated `CLAUDE.md`.
- **The specs are the source of truth.** Read [00_decisions_and_index.md](00_decisions_and_index.md) first. When the algorithm changes, update spec `01` and its §16 changelog plus the decision log in `00`.

## Status by milestone (spec 04 §8)

| # | Status |
|---|---|
| Engine (M2 core) | **Done.** Algorithm **v1.2.2** (since 22 Dec), a pure-Dart package in `engine/`; 58 tests (coverage last measured at 100% with 57) |
| M1 data model, seed, logger, CSV export | **Done.** 13 app tests; release APK built; checked on the emulator, including offline resume after a force-stop |
| M2 prescriptions in the logger, with reasons | **Done**, as part of M1 |
| M3 Today: check-ins, quick logs, missed sessions, supplements, notifications | **Built in session 2; in use on the phone since 18 Nov** (morning and evening check-ins, quick logs and a missed-session answer logged by the owner). Reminders are exact since session 3 (#28). 42 app tests, including friction-budget tests (morning 5 taps, evening 2, missed 2, coffee 1). Release APK checked on the emulator: v1→v2 migration on the M1 data, permission prompt, alarms registered, evening notification fired, its **Yes** button saved the check-in from the background isolate. Still untested on the phone: the 07:30 reminder and the evening notification buttons with the app closed |
| M4 Health Connect (Renpho, Fitbit), Renpho CSV import | **Built in session 3; checked on the phone with Renpho.** 69 app tests in total now (sync with a fake Health Connect, CSV formats, daily weight, M4 widget flows). Checked on the emulator with a profile build: v2→v3 migration, the permission dialog (read + background), 54 test records written, sync read every type, Fitbit sleep in the morning card. **Phone (18 Nov):** installed fresh (`adb install`), all 10 permissions granted, a real Renpho weigh-in arrived (64.5 kg, 16.9 % fat) on Today and Body. Not yet tried: Fitbit, a real Renpho CSV, the closed-app background sync |
| Extras after M4 (session 3) | Delete-dry-run action (#29), UI feedback round (#30), home-screen widget (#31, on the phone), black/grey look and motion (#32). A full UI review is pending (see the note at the top) |
| M5 Body tab (charts, measurements, photos), Insights, backup | **Built in session 4** (#33–#37). 126 app tests now (after the gap work, #41 and #42), including the done-when test "weekly view correct on test data" (`test/features/insights_test.dart`, numbers checked by hand) and M5 flows at phone size. Emulator (profile build): v3→v4 migration on the session-3 data, Today periodic card, Body charts with the emulator's Health Connect data, Insights on real rows, measurements screen, camera (permission dialog → viewfinder → photo kept → ghost overlay on the next one). **Not yet on the phone**: camera on the A55 (ghost orientation with the front camera), the folder picker and a real backup file, the Sunday notification |
| M6 dry run | Late Nov; experiment start 1 Dec 2026. M1–M4 are required before the start |

## Decisions made in session 4 (M5; in `00` §4 as #33–#42)

- **#33 Body charts:** dots = daily values, line = 7-day mean (≥ 3 entries, else a gap), one range control for all charts. Lean mass measured (HC, else CSV) or **derived** weight × (1 − fat %) with a label (Renpho writes no lean mass to HC). e1RM: session E dots, Ê line, primary lifts, deload sessions excluded. Body also shows Renpho CSV extras and protein (target + last 7 days).
- **#34 Periodic + AMRAP:** measurements due from the first Sunday ≥ 12 days after the last, photos ≥ 26 days; carry calibration in the calibration phase until done; "Not now" → hidden until next Sunday (AMRAP note: next Monday). Sunday 09:00 notification (`ReminderKind.periodic`, added last so other ids stay), lowest priority under the cap. AMRAP week = every 6th Monday week from the week containing `calibrationStart` (first **4–10 Jan 2027**); deload moves it a week. The last working set of each primary lift starts as AMRAP (swipe → "Make this a normal set"); marks live in `amrapMarksProvider` so they survive the lazy session list. **The stored RIR of an AMRAP set is the prediction; the replay feeds RIR 0** (note: the session E comes from working set 1, spec 01 §5.1, so a last-set AMRAP doesn't change E; it matters for analysis A1/A2). The carry test feeds `engine.addCarryCalibration` (b), and outputs are recomputed when it is saved. Tape: a never-measured site is typed once (number keyboard), then ±0.5 steppers.
- **#35 Insights:** see `00` #35 for every definition (missed set, hard set, baseline = 28 days before the week, adherence window).
- **#36 Backup:** SAF folder through `gym/platform` (`pickFolder`, `folderWritable`, `writeFile` in `MainActivity.kt`), persisted permission, on app open/resume when ≥ 7 days old; `gym_backup_<date>_<hhmm>.zip`; old files kept; errors shown in Settings → Weekly backup. Not from the background job (it has no access to the activity's channel).
- **#37 Photos:** `camera` package, front camera default, 10 s timer, ghost at `kGhostOpacity`; files in `getApplicationSupportDirectory()/progress_photos/`, excluded from Android cloud backup (`res/xml/data_extraction_rules.xml`), never exported or backed up. The DB row holds only the file name. Delete-dry-run keeps measurements, photos and carry tests.

- **#43–#45 (session 5):** see the top of this file and `00` §4.
- **#38 Logger reorder and late substitution:** `sessionSlots()` in `features/train/plan.dart` builds the cards (a substitution after sets keeps the original card and inserts the substitute after it; a stored order wins, new cards follow their slot); `moveCard()`; order in `key_values` `session.order.<id>` (UI state; not exported). Menu items `moveNext` / `moveEnd` / `substitute` ("Switch for the rest" once sets exist). The substitute picker excludes exercises already in the session (it used to allow duplicates).
- **#39 Check-in edits:** `DailyRepository.editMorning` / `editEvening` (create if missing; audit rows per changed field when the date isn't today; `_audit`). UI `features/insights/day_screen.dart`, opened by tapping a day cell in Insights (days up to today).
- **#42 Set row and carried loads:** `RepSetRow` (set name line, then kg Expanded · 8 dp · `NumberStepper` · 8 dp · ✓); `TimedSetRow` got the 8 dp gap before ✓. `LoadDrafts` (`loadDraftsProvider`, keys `session|exercise|index|side`) holds loads changed on open sets; `ExerciseCard._work(drafts)` applies them, `_loadChanged` carries to later open sets with the same load, `_prescribed(ps)` gives the original load for the typo check and `target_load_kg`; `typoConfirmed` per card. Rows sync `load` in `didUpdateWidget` when the planned load changes. Tests: `test/features/set_row_test.dart` (widths and gaps at 384 dp, carry, typo once, target stays). Emulator-checked at the A55's size (`wm size 1080x2340`, `wm density 450`, reset afterwards).
- **#41 Quick-log times:** `DailyRepository.editCaffeine/editMeal` (date and phase follow the new time) and the pure `pastTime(minutes, now)` (a time ahead of now = yesterday). UI in `lib/features/today/quick_log_card.dart`: `_Entry`, `_EntrySheet` (keys `entryTime`, `entryTimeValue`, `entrySave`, `entryDelete`, chips `entry-<id>`, meal/snack `size-<x>`). Tests: `test/features/quick_log_time_test.dart`. Emulator-checked (hold Snack → 14:15 → Log; chips; the coffee edit sheet).
- **#40 Training reminder:** `ReminderTimes.training` (weekday → minutes, JSON `"training": {"1": "17:00"}`), `ReminderKind.training` (appended), action `start` with `showsUserInterface`; payload `training:<date>` opens Train (`_openToday` in `app.dart`). Settings → Reminders lists the training weekdays (Off by default).

## Decisions made in session 3 (M4; in `00` §4 as #26–#32)

- **#26 Health Connect storage and sync:**
  - All raw values go into `health_records` with their data origin, keyed `<record id>|<type>|<start ms>`, upserted. Each type is re-read from its last sync minus **7 days** (Fitbit uploads late, or days late if its app was offline; 48 h missed test data on the emulator); the first sync and "Re-read the last 30 days" read 30 days.
  - Steps: one total per day and origin (end = the last interval's end, so it also shows freshness). Heart rate only for workouts + 30 min. BMI isn't read.
  - Health Connect weights are copied into `body_weights` (id `hc:…`). The engine's day weight is the **first scale weigh-in**, otherwise the manual entry (`lib/data/weights.dart`).
  - Sleep duration = session minus awake stages; a night is the longest session ending on that date.
  - Origins: wearable = package containing "fitbit"; scale = "renpho" or "qingniu"; all origins as the fallback. Phone check 18 Nov: Renpho writes as **`com.renpho.health`** (matched as scale) and writes only weight and body fat to Health Connect (no lean mass; extras come from the CSV). Samsung Health shared nothing (no sync option offered); not needed once the Fitbit arrives. Fitbit package name still to check.
- **#27 Data status and Renpho CSV:** warn when Fitbit data is > 24 h old or the Renpho weight > 48 h, only after the source has delivered data. The sync issue goes into the morning reminder's text (no extra notification). The morning reminder moves to weigh-in + 15 min when earlier than its time (rarely fires with a 3-hourly sync). Renpho CSV: own table merged by timestamp, raw row kept as JSON, columns by name, kg/lb, several date formats; "import due" after 30 days; file picked through the `gym/platform` channel. `minSdk` 26.
- **#28 Exact reminders** (owner): `USE_EXACT_ALARM` + `exactAllowWhileIdle`, inexact only as a fallback.
- **#29 Delete dry-run data** (Settings → Dry run, shown while dry-run rows exist): deletes the app's own `phase = dry_run` logs (workouts, sets, check-ins, quick logs, supplements, missed answers, manual weights, audit). Keeps the program, settings, Health Connect/CSV measurements and scale weights. Each exercise trained in the dry run gets its heaviest working load and last reps as `startLoad`/`startReps`. Code: `lib/data/dry_run.dart`, UI in `lib/features/settings/data_section.dart`. **The owner taps it on 1 Dec morning (or 30 Nov evening); never trigger it over adb.**
- **#30 UI** (owner feedback on the phone): `kRadius` 10 for buttons/chips/segments/stepper buttons (no pills), spacing scale `kPage`/`kGapS`/`kGapM`/`kGapL` and `screenPadding(context)` in `shared/theme.dart` (bottom inset included, the app is edge to edge); stepper value has 12 dp each side (4 dp in the set rows, where width is tight); transparent system navigation bar without the contrast scrim, set through `appBarTheme.systemOverlayStyle` (Flutter takes nav-bar style from the AppBar's region when no bottom region exists). Default gym: `DefaultGymField` saves while typing (600 ms) and on dispose.
- **#31 Home-screen widget** (`home_widget` 0.10): `android/.../GymWidgetProvider.kt` (RemoteViews, `res/layout/gym_widget.xml`: three 64 dp square buttons Coffee · Meal · Snack, evenly spaced, no text line; `res/xml/gym_widget_info.xml`, 4×1, horizontal resize). Each button → `HomeWidgetBackgroundIntent` `gym://<action>` → Dart `onWidgetAction` in `lib/widget/home_widget.dart` (background isolate via the plugin's WorkManager worker; `openAppDatabase`; `logFromWidget` logs like the Quick log buttons), then the button shows ✓ for 1.5 s (`done` key).
- **#32 Look and motion:** explicit dark `ColorScheme` in `shared/theme.dart` (black surfaces, `kBrandGrey` #757575 primary, white on-colours, chip/segment selection in brand grey); `shared/nav_bar.dart`: `GymNavBar` (square 52 dp highlight moved by a `SpringSimulation`, stretches with velocity) and `TabSwitch` (fade + settle on tab change); `CupertinoPageTransitionsBuilder` for Android (import from `flutter/cupertino.dart`); `NoSplash`; launch background black. Tests find the bar with `find.byType(GymNavBar)`; tap tab labels scoped to it (the hidden screens' titles have the same text).

## Decisions made in session 2 (M3; in `00` §4 as #23–#25)

- **#23 Reminders:**
  - On a training day with no session, the evening and missed-session reminders **merge** into one notification at the evening time (21:00), with Protein Yes / Partly / No buttons. If the evening check-in is already done, the missed-session reminder fires alone at 21:30. Spec `04` §5 now says so.
  - The plan covers 7 days ahead and is rebuilt whenever today's records, the settings, the weight average or the minute tick change, and on resume.
  - Alarms are one-off and **inexact** (`inexactAllowWhileIdle`, no exact-alarm permission). Each local time is converted to a UTC instant, so DST needs no time zone database.
  - The Yes / Partly / No buttons save the evening check-in in a background isolate, with all due supplements as taken (same as the pre-ticked card).
  - `workmanager` is not used yet; M4 adds it for the 3-hourly Health Connect sync, and that job should also call the planner.
- **#24 Today:**
  - The day turns at **04:00**: until then an unanswered evening check-in counts for the day before, and the morning card is hidden.
  - A missed training day gets a card after 21:00 that day and all of the next day; never for days before the first app use (the program seed date).
  - Quick log has three one-tap buttons: Coffee, Meal, Snack. Long-press any of them for the entry sheet (type and cups for coffee, meal/snack, and the time). Every quick action shows an Undo bar. Logged entries show as chips; tapping one edits its time/type/size or deletes it (#41).
  - A weekly supplement without a weekday is not asked (the vitamin D weekday is still open).
  - Missed-session Save needs a reason chip (Other exists); the note is optional.
- **#25 Build:** `timezone` dependency approved; `home_widget` deferred; `compileSdk = 37` (plugin needs it; targetSdk stays 36). The Android app label is now **"Gym"** (it was `gym_app`; it shows on every notification).

## Decisions made in session 1 (already in the specs)

- **#20 Algorithm v1.2.1:**
  - Carry time targets never go below 30 s.
  - A mode or trigger switch applies to the next prescription immediately.
  - Per-exercise rep ranges (`RepRange`) can be set in the config; none are set by default.
  - Rep targets are at least 1.
- **#21 Engine validation:** the engine reproduces every example in spec `01` §12 and matches the Python reference on 10 one-year histories.
- **#22 1.25 kg steps:** the cable lateral raise and rear delt cable fly use 1.25 kg steps (add-on plates).
  - The 2.5 kg step (+33%) stalled both lifts in simulation.
  - A wider rep range simulated *worse*: ≈ 12.3% gain vs 17.2% with 1.25 kg.
  - The script is `engine/tool/crosscheck/rep_range_experiment.py`.
- **Unilateral trigger:** each side's total must reach 10n (spec §10.1). `sim.py` used the weaker side per set, so the reference was adapted.
- **Engine time zero:** each exercise's first session is its calibration session. Ê starts from it, and d is not updated from it.
- **Off-prescription loads:** when the logged loads differ from the prescription, the logged loads win and any bridge is dropped (event `loadOverride`).

## Code map

```
engine/                          pure Dart, no Flutter
  lib/src/model.dart             inputs: ExerciseDef, SessionLog, WorkingSet, TimedSet, Day helpers
  lib/src/config.dart            EngineConfig (§13 params, JSON, version '1.2.1'), RepRange
  lib/src/rules.dart             pure formulas, mirror sim.py operation for operation
  lib/src/engine.dart            Engine: chronological replay, prescribe(), readiness/deload,
                                 re-decision on a mode change (_ExState.pre/_Decision)
  lib/src/prescription.dart      Prescription + Reason classes ("show the why" texts)
  lib/src/program.dart           defaultProgram: the 36 exercises, start loads from simulation_report §3
  test/                          worked_examples, crosscheck (fixtures/*.json.gz), property, rules
  tool/crosscheck/               spec_reference.py (sim.py + spec adaptations), export.py, experiment
lib/
  main.dart                      opens the Drift DB 'gym_app', auto-finishes stale sessions, inits
                                 reminders, registers the 3-hourly background sync
  app/app.dart                   MaterialApp (dark), 4-tab shell, Today stub, Settings icon
  app/providers.dart             Riverpod: databaseProvider (overridden), clockProvider, replayProvider…
  data/tables.dart               Drift tables (spec 02; v4 adds measurements, progress_photos, carry_calibrations): exercises, sessions, set_logs, substitutions,
                                 skipped_exercises, body_weights, algo_outputs, audit_log, key_values;
                                 v2: morning_checkins, caffeine_events, meal_events, evening_checkins,
                                 supplement_intakes, missed_sessions; v3: health_records, renpho_measurements
  data/database.dart             AppDatabase (schemaVersion 4, onUpgrade v1→v2→v3→v4), seed, settings load/save
  data/settings.dart             Settings (mode, trigger, gym, protein factor, phases, schedule)
  data/training_repository.dart  all writes: sessions, sets (audit after the day), skip/substitute,
                                 bodyweight, autoFinishStale
  data/engine_bridge.dart        DB → engine replay; recomputeOutputs() rewrites algo_outputs
  data/export.dart               one CSV per table + settings.json, zipped; ISO times with offset
  data/daily_repository.dart     M3 writes/reads: morning (defaults on Done, late flag), caffeine, meals,
                                 evening + supplement rows, missed sessions, lastMealBucket()
  data/open_database.dart        openAppDatabase(): drift_flutter, shareAcrossIsolates (notification isolate)
  data/weights.dart              dailyWeights(): one weight per day (first scale weigh-in, else manual)
  notifications/planner.dart     pure planReminders(): 7 days, merge rule, ≤ 3/day, ids yyyyMMdd×10+kind,
                                 weigh-in + 15 min, Fitbit gap text in the morning reminder
  notifications/reminders.dart   LocalReminders (plugin wrapper, apply(plan)), onReminderAction (background)
  notifications/plan_from_db.dart  the same plan straight from the DB (background job, no Riverpod)
  health/source.dart             HealthSource interface, HealthType names, HealthPoint, HealthAccess
  health/health_connect.dart     HealthConnectSource (`health` plugin); writeTestData() for the emulator
  health/sync.dart               HealthSync: per-type window (last sync − 48 h), upsert by record id,
                                 steps as daily totals per origin, HR only in workout windows + 30 min
  health/summary.dart            pure: sleepEndingOn, latestOn, stepsOn, dataGaps, renphoImportDue, origins
  health/health_repository.dart  queries: sources seen (origin × type), first weigh-in, last sync/import
  health/renpho_csv.dart         tolerant CSV parser (names, units, dates) + importRenpho (merge by time)
  health/background.dart         workmanager job every 3 h: sync, then replan reminders
  platform/platform.dart         channel "gym/platform" (MainActivity.kt): openApp, pickTextFile
  features/today/                today_screen (card order and visibility), morning_card (+ scale weight,
                                 Fitbit sleep), quick_log_card, evening_card (+ askNote), missed_card,
                                 data_status_card (not connected, Fitbit/Renpho gaps, CSV import due)
  features/settings/health_screen.dart  permissions with reasons (onboarding), sync, sources, CSV import
  features/settings/daily_settings.dart  reminders (switch + clock-dial times), supplement editor
  features/train/                train_screen (day picker, start sheet), session_screen (logger,
                                 rest timer, finish + summary), exercise_card, set_rows, plan
  features/body/body_screen.dart bodyweight entry (±2 kg typo guard), HealthSummary (latest HC values)
  features/settings/             mode, trigger, gym, export via share sheet
  shared/                        theme (56 dp targets, kRadius, spacing scale, screenPadding, system bars), widgets (ChoiceRow, NumberStepper, kg())
  data/dry_run.dart              countDryRun / deleteDryRunData (#29)
  widget/home_widget.dart        initHomeWidget, onWidgetAction, logFromWidget (#31)
  features/settings/plan_screen.dart  WeeklyPlanScreen: week-1 weekday per workout, then locked order + training days (#45)
  shared/nav_bar.dart            GymNavBar (square liquid highlight), TabSwitch (#32)
data/periodic.dart              pure periodic rules: experimentWeek, isAmrapWeek, PeriodicState.dueOn, snoozeDate
  data/periodic_repository.dart   measurements, photos, carry tests, snoozes (key 'periodic.snooze'), loadState;
                                 carryCalibrations() → engine inputs
  data/backup.dart               BackupRepository: chooseFolder, backUp (weekly), state in key 'backup'
  features/body/series.dart      pure chart series: rollingMean, weightByDay, composition (derived lean), e1rmSeries
  features/body/body_charts.dart RangeChips, WeightChart, CompositionCharts, RenphoExtras, StrengthChart
  features/body/measurements.dart MeasurementsScreen (typed once, then steppers), MeasurementsSection
  features/body/photos.dart      PhotosScreen, CameraPage (ghost, timer), photoDirProvider, photoCaptureProvider (faked in tests)
  features/today/periodic_card.dart PeriodicCard, CarryCalibrationScreen
  features/insights/weekly.dart  pure weekInsights() (#35)
  features/insights/insights_screen.dart weekInsightsProvider(monday), week view
  features/settings/data_section.dart  + BackupSection
  shared/trend_chart.dart        TrendChart (dots + line, fl_chart), shared/format.dart (shortDate, monthYear)
drift_schemas/                   drift_schema_v1–v4.json: schema snapshots for migration tests
test/data/, test/features/       data-layer, migration, logger flow and Today friction tests (384×832 dp)
test/notifications/              planner tests
test/health/                     sync (fake Health Connect), Renpho CSV, daily weight; fake_health.dart
test/generated_migrations/       generated by drift_dev from drift_schemas/ (don't edit)
```

## Commands

```bash
export JAVA_HOME=$HOME/development/jdk ANDROID_HOME=$HOME/Android/Sdk
export PATH=$JAVA_HOME/bin:$HOME/development/flutter/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH

(cd engine && dart analyze && dart test)            # engine, ~2 s
flutter analyze && flutter test --timeout 120s       # app
dart run build_runner build                          # after editing lib/data/tables.dart
# after a schema change: bump schemaVersion, add the onUpgrade step, then
dart run drift_dev schema dump lib/data/database.dart drift_schemas/drift_schema_vN.json
dart run drift_dev schema generate --data-classes --companions drift_schemas/ test/generated_migrations/
.venv/bin/python -I engine/tool/crosscheck/export.py reference engine/test/fixtures   # regenerate cross-check
flutter build apk --release --target-platform android-x64   # emulator OFF; then `cd android && ./gradlew --stop`
# emulator Health Connect test: profile build with the test-data writer (write permissions only in src/profile)
flutter build apk --profile --target-platform android-x64 --dart-define=HC_TEST=true
# owner's phone (arm64 release, debug-key signed so `install -r` keeps data)
flutter build apk --release --target-platform android-arm64 && cp build/app/outputs/flutter-apk/app-release.apk build/phone/<name>-arm64.apk
adb connect <ip:port>                                # the owner gives it; changes each time
adb -s <ip:port> install -r build/phone/<name>-arm64.apk
```

On the phone, before taps: `adb shell dumpsys window | grep mCurrentFocus` must show `com.atech.gym_app`. Screenshots: `adb exec-out screencap -p > <scratchpad>/x.png`. The A55 tab bar centres are at y ≈ 2059 px (x 135 / 405 / 675 / 945), the Settings gear at (1012, 167).

To check on the emulator, follow `.claude/ENVIRONMENT.md` §4: headless `vocab_api37`, `adb install -r`, screenshots with `adb exec-out screencap`, `adb emu kill` when done. Expect "System UI isn't responding": tap Wait. The emulator holds a test Pull session from 17 Nov, which can be discarded.

## Lessons learned (avoid repeating)

**Widget tests with Drift**
- Never wrap DB calls in `tester.runAsync`: it deadlocks against Drift's query lock. Call `await db…` directly in the test body.
- Close the database at the end: `pumpWidget(SizedBox())`, then pump, then `db.close()`.
- The session screen redraws every second for the rest timer, so `pumpAndSettle` never finishes. Use the `settle()` helper in `logger_flow_test.dart`.
- Run with `--timeout 120s` so a hang fails fast instead of blocking.
- Test at phone size (`phone(t)` helper). Overflows at 384 dp are real bugs; two have been fixed (chip rows, the RPE sheet).

**Flutter and Drift details**
- `ThemeData.textTheme.apply(fontSizeFactor:)` crashes on an unsized text theme; don't use it.
- `cond ? p.targets?[j] : null` doesn't parse; wrap it in parentheses.
- Drift's generated data classes are `Exercise`, `Session`, `SetLog`, `BodyWeight`, `AlgoOutput`, `AuditLogData`, `KeyValue`. Timestamps are stored as Unix time and exported as ISO with the local offset.

**Session 2 lessons (M3)**
- A `SnackBar` with an action now **persists until dismissed** (Flutter's `persist` defaults to true when there is an action). Undo bars covered the Train tab's Start button. All Undo bars use `persist: false`.
- Widget tests use a test font, so they can't catch real text wrapping. "Soreness" and "yesterday" wrapped mid-word on the emulator. Labels in tight columns use `FittedBox(scaleDown)` with `maxLines: 1`. Check new screens on the emulator.
- A lazy `ListView` drops off-screen cards and their state (chips already chosen). Today uses a `SingleChildScrollView` + `Column`.
- `flutter_local_notifications` 23 needs `compileSdk = 37`, core library desugaring, and the manifest receivers (scheduled, boot, action).
- Testing notifications on the emulator: `adb root`, `adb shell date MMDDhhmmYYYY.ss` moves the clock so an alarm comes due. Open the shade with **one** slow swipe (`input swipe 540 5 540 1200 600`); `cmd statusbar expand-notifications` didn't work headless. Find buttons with `uiautomator dump`. Check with `dumpsys alarm` and `dumpsys notification --noredact`. The emulator clock resets on the next cold boot.
- `pgrep -f qemu-system` matches its own shell; check free memory instead.

**Session 3 lessons (M4)**
- Widget layouts (RemoteViews) may only use the allowed classes: a plain `<View>` spacer makes the launcher say "Could not add widget" (`Class not allowed to be inflated android.view.View` in logcat). Use `FrameLayout` cells. The Samsung launcher sizes from `minHeight` (76 dp → 2 rows); 40 dp gives 1 row.
- The `health` plugin needs `FlutterFragmentActivity`, minSdk 26, the rationale intent filter and the `ViewPermissionUsageActivity` alias (see the manifest).
- The emulator test path: profile build with `--dart-define=HC_TEST=true` (write permissions live only in `android/app/src/profile/AndroidManifest.xml`), Settings → Health Connect → Connect (allow all, then allow background), then "Write test data", then Sync now.
- Health Connect shows two system dialogs: the type permissions, then "access data in the background".
- The plugin swallows read errors and returns an empty list (it logs `FLUTTER_HEALTH::ERROR`).
- Widget tests at 384 dp found two overflows (morning card header, Body weight row); both fixed.
- Build warning: `health` and `workmanager_android` apply the Kotlin Gradle Plugin, which a future Flutter will reject; update the plugins when they migrate.
- The emulator plus VS Code leaves ≈ 250 MB free; one session ended mid-check. Keep emulator steps short.

**Session 4 lessons (M5)**
- Riverpod 3 pauses providers nobody listens to: in a plain `ProviderContainer` test, `c.listen(p, (_, _) {})` before awaiting `c.read(p.future)`, or it hangs.
- Async file IO (`File.copy`) never completes inside `testWidgets` (fake clock); the photo copy is synchronous (a few MB, once per photo). Async work that schedules no frame (the backup at start-up) needs explicit `pump(100 ms)` loops, not `pumpAndSettle`.
- `ChoiceRow` keys enum options as `'$prefix-${enum}'`, e.g. `range-ChartRange.all`.
- fl_chart draws axis labels at min and max on top of the interval labels; they collided ("15 Nov19 Nov"). `TrendChart` hides the end labels and uses weekly / 4-weekly intervals.
- **Camera + permission dialog:** the dialog sends the app through inactive → resumed while `initialize()` is still waiting; reopening on resume bound two sessions to one camera ("No supported surface combination … too many use cases"). `CameraPage` ignores lifecycle events while opening and steps down the resolution preset if binding fails. Raw camera errors are logged, not shown.
- On the emulator the saved front-camera photo has the same orientation as the preview, so the ghost is drawn unflipped. Check on the A55.
- Body and Insights use `SingleChildScrollView` + `Column` (not lazy), so the chosen lift survives scrolling and tests can find rows off screen.
- Session list in tests: it is a lazy `ListView` with a floating Finish bar; scroll to a card's menu with `scrollUntilVisible`, then `Scrollable.ensureVisible(element, alignment: 0.5)` before tapping, or the tap lands on the Finish bar. The same centring was needed for a Settings row before its time picker opened. The test time picker shows 12-hour (5:00 PM = 17:00); its buttons are Cancel / OK.
- Time picker in tests: the test locale shows a 12-hour dial. To pick an exact time, tap `Icons.keyboard_outlined`, `enterText` into the dialog's two `TextField`s (hour, minute), then tap `OK`; keep the test clock in the same AM/PM half as the wanted time (see `quick_log_time_test.dart`). On the emulator the dial is 12-hour too; the owner's phone follows its system 24-hour setting.
- The emulator profile APK grew from 49.6 to 62 MB between two builds the same day; the arm64 release is 25.4 MB (+2.4 MB for camera and charts). Judge size on the release APK only.

**Engine invariants**
- The engine only sees **finished** sessions, so prescriptions are stable during a workout.
- The engine replays everything from raw data on each change, which is cheap. Raw data is never overwritten.
- Property tests found two spec gaps. Both were fixed by the owner's decisions (carry floor 30 s, rep target ≥ 1).

**Reading or changing the cross-check**
- The Dart engine must keep matching `spec_reference.py` to 1e-6. Any algorithm change must go into both, then the fixtures are regenerated.
- The test is shown to be sensitive: mutating the engine makes it fail.

## Known gaps (small; fix when convenient)

From M1:
- The export share sheet hasn't been tried on a device (the zip contents are tested).
- (Built in session 4: exercise reorder, substitution after sets.) A ValueNotifier ignores a second identical notification payload, so tapping the same notification twice in a row only routes once.

From M3:
- Everything in spec 04 is now built (training reminder: #40).
- Check-ins are edited from Insights → a day (#39); quick logs are edited from their chips on the Quick log card (#41, today's entries only); there is no edit for missed-session reasons yet.
- The notification action path was tested on the emulator only with the app running. With the app killed, the plugin starts its own engine; that path isn't tested yet. Try it on the phone.

From M4:
- The Renpho CSV importer was written without a real export file: check the first import's summary (dates, counts) on the phone.
- The background job runs every 3 h only when Android allows it (battery optimisation can delay it); sync on app open always runs.
- No "derived values" table yet (`hrv_dev`, `rhr_dev`, `trimp`, `sleep_prev_night` per session): they are computed from the raw rows in M5 / the phase-2 analysis.
- Health Connect deletions are not mirrored (raw data is kept); edits within the 7-day window are.
- The background job's closed-app run wasn't triggered on the emulator (WorkManager won't force a periodic job before its first period). On the phone: after ≥ 3 h, `adb logcat -d | grep 'Background sync'` (read only; never `logcat -c` on the phone).

From M5:
- No charts for the tape measurements (latest values and the change since the previous entry only).
- Photos can't be deleted or retaken in the app once kept (by design nothing is deleted; a "replace this month's photo" may be wanted).
- The weekly backup isn't run by the background job, only when the app opens or comes back (#36).
- The specs' PDFs (`0x_*.pdf`) were not regenerated after the M5 edits to 00, 02 and 04.
- A deload week is only known after the algorithm decides it, so a future AMRAP week can still move after the Sunday notification has announced it.

UI (collect here for the owner's detailed review; don't fix piecemeal unless it's a bug):
- The owner finds the UI "okay for now, needs work overall" (18 Nov); no specifics yet.
- Seen in session 4 (#42): after you change the kg in a workout, the card header still shows the prescribed load (e.g. "18 kg" over sets at 22 kg); the set rows are taller now (name on its own line), so a card with 4 sets needs more scrolling.
- Seen in session 4 (M5): Body is now a long scroll (weight entry, charts, composition, strength, measurements, photos, protein, Health Connect, recent weights) and could use sections or sub-pages; the chart y-axis shows few labels for narrow ranges; the 7-day line is invisible until 3 weigh-ins exist (by rule); the camera-switch icon looks dim; Insights day cells use icons only (check ✓, ? not logged, ○ planned); Insights labels are plain text rows, no charts (a readiness or recovery chart could come with the review).
- Seen in session 3: Settings is one long list (could be grouped into sections or sub-pages); the Today screen is mostly empty once the check-ins are done; card surfaces (#111111) are barely distinguishable from the black background; unselected tab icons are dimmed grey-white; the app icon is still Flutter's default.

## Next steps

1. ~~Install on the phone~~ done 19 Nov 18:32 (gaps3). Phone checks, with the owner:
   - Body: charts with the real Renpho weights; Settings → Weekly backup → choose a folder (Android's picker; suggest a new folder such as Documents/Gym backups) and check the zip appears.
   - Photos: open the camera once (permission dialog), take a test photo only if the owner wants (photos can't be deleted in the app); check the ghost lines up with the front camera (the emulator needed no flip).
   - Today: the periodic card (measurements and photos are due now; "Not now" hides them until Sunday).
   - Settings → Reminders → Training reminder (optional; ask the owner which days and times).
   - Insights → tap a day → the check-in editor.
2. **Phone checks still open from M3/M4** (same rules): the 07:30 reminder on the minute; the evening notification's Yes/Partly/No with the app closed; the widget buttons with the app closed; one Renpho CSV import; the closed-app background sync (`adb logcat -d | grep 'Background sync'`, read only). New: the Sunday 09:00 periodic notification.
3. When the Fitbit Air arrives: note its package name in Health Connect and check HRV, sleep stages, resting HR and steps arrive (Insights → Recovery then fills in).
4. ~~On 1 Dec the owner taps Settings → Dry run → Delete dry-run data~~ done; tap it once more after the #49 update (installed 1 Dec 23:26) (removes the measurements, photos and carry test too). Never trigger it over adb.
5. Calibration now runs to 10 Jan 2027 (#53); first AMRAP week 4–10 Jan 2027. **Before 11 Jan:** review the calibration data with the owner (main compound lifts reaching rep targets at RIR 0 instead of 2; the new exercises' start loads; whether the 15–22 Dec sessions show phase `calibration` in an export). Any algorithm change from that review goes through `01` §16 and `00` before the analysis period starts.
6. The owner's detailed UI review, when they ask for it (see Known gaps → UI).
7. M6 dry run feedback; then the phase-2 dashboard (`03` §7) after the experiment has started.

## Open items for the owner (from `00` §5)

- Buy 1.25 kg add-on plates for the cable stack.
- Supplement doses: entered by the owner on 18 Nov. Check the vitamin D weekday is set (until it is, vitamin D is never asked).
- Fitbit model: **Fitbit Air** chosen (sleep stages and HRV confirmed by reviews; Health Connect HRV writing reported by one source only).
- Confirm the starting loads in the first sessions.
- Default gym name (lost before the fix; type it again if not done) and notification times (Settings; defaults 07:30 / 21:00 / 21:30).
