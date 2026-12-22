# AI tooling for the gym-app build: what is installed and why

Reviewed 17 Nov 2026. This file is a record for humans. Claude Code does not auto-load it.

## Selection rules

1. Reject any skill or technique with evidence that it lowers agent performance.
2. Reject anything whose only evidence comes from older models.
3. Reject anything that conflicts with the project specs (`00`–`04`), which always win.
4. Prefer executable feedback (tools, tests, oracles) over prose instructions.
5. Keep the active skill set small and narrowly triggered.

## Evidence the rules rest on

| Source | Models tested | Finding used here |
|---|---|---|
| SkillsBench, arXiv 2602.12670 (Mar 2026) | Opus 4.5/4.6, Sonnet 4.5, Haiku 4.5, GPT-5.2, Gemini 3 | Curated skills averaged +16 pp, but software engineering gained only +4.5 pp, the smallest of any domain. Self-written skills gave no benefit. 4+ skills per task gave only +5.9 pp versus +18 pp for 1–3. "Comprehensive" skills hurt. |
| "Agent Skills Can Be Harmful", arXiv 2608.11888 (Aug 2026) | Opus 4.6 (OpenCode) | Failures come from *relevant-looking* skills that turn defaults into hard requirements, force install or environment steps, or mandate heavy verification. "Excessive procedure" accounted for 62% of efficiency regressions. |
| Evaluating AGENTS.md, arXiv 2602.11988 (Sep 2026) | Sonnet 4.5, GPT-5.2, GPT-5.1 mini, Qwen3-30B | LLM-generated context files lowered success by 0.5–2% and raised cost by more than 20%. Codebase overviews did not help. Only specific, non-discoverable instructions helped. |
| SkillJuror, arXiv 2606.11543 (Jun 2026) | GPT-5.4 | Skill layout matters only modestly (+4%). |

None of these studies tested the Claude 5 family. They are used as cautionary evidence (what hurts), not as proof that any skill helps.

## Active

| Item | Source | Why kept |
|---|---|---|
| `.mcp.json`: Dart & Flutter MCP server (`dart mcp-server`, Dart 3.13.7) | Official, dart-lang/ai | This gives executable feedback rather than prose. Measured on 17 Nov: 14 tools by default, ≈ 98 MB idle. The main value here is the static tools (`analyze_files`, `lsp`, `pub`, `pub_dev_search`, `read_package_uris`). Tests still run with `flutter test`, because `run_tests` is off by default. The runtime tools (`hot_reload`, `widget_inspector`, `get_runtime_errors`) need `flutter run`, which this machine can't pair with the emulator (see `ENVIRONMENT.md` §3). They work only with the phone, and only with the owner's OK. Claude Code defers MCP tool schemas, so the context cost stays low, and it asks for approval the first time the server starts. |
| `skills/dart-resolve-package-conflicts` | Official, flutter/agent-plugins @ `17fe918` (BSD-3) | Narrow trigger (only when `pub get` fails). It gives a concrete procedure and guards against deleting `pubspec.lock`. Likely needed: `health`, `drift`, `workmanager` and `flutter_local_notifications` have tight Android constraints. |
| `skills/dart-collect-coverage` | Same | Narrow trigger. Spec `04` §7 requires the engine to be 100% unit-tested. The skill gives exact commands and the `coverage:ignore` directives. |

**Caveat on the two skills.** Gemini 3.1 Pro expanded both from human-written outlines grounded in official docs, and the Flutter team evaluated them manually, with no models or results published. There is no evidence of harm, but no published evidence of benefit either. They are kept because each one triggers rarely and costs only its one-line description until it is used.

## Already available, nothing to install

These are Anthropic-maintained skills that ship with Claude Code. Use them on demand:

- `/code-review` after each milestone
- `/simplify`
- `/security-review` before the Health Connect and export work
- `dataviz` for `fl_chart` charts and the phase-2 dashboard

## Rejected

| Candidate | Reason |
|---|---|
| Whole `dart-flutter` plugin (all 25 skills) | Loads 25 descriptions at once (SkillsBench: 4+ skills give much smaller gains), and most of them are off-topic (FFI, CLI, HTTP, localization). The MCP server it bundles is installed on its own above. |
| Flutter `rules/flutter-hot-reload.md` | Mandates an MCP hot-reload after every edit in `lib/`. This is the "excessive procedure" pattern. |
| `flutter-apply-architecture-best-practices` | **Conflicts with spec `04` §7**: it mandates ChangeNotifier ViewModels, `provider`/`get_it`, `freezed` and a `ui/features/` layout. The spec uses Riverpod and `lib/features/`. This matches the "defaults turned into hard requirements" harm. |
| `dart-fix-runtime-errors` | Its description (runtime errors via MCP) does not match its body (static analysis). It also recommends `late` as a fix for null-safety errors, which hides bugs. |
| `dart-add-unit-test`, `flutter-add-widget-test`, `dart-run-static-analysis`, `flutter-fix-layout-issues` | Correct but generic: they restate knowledge a current model already has. The unit-test skill also steers toward mockito, while Drift in-memory DBs and Riverpod overrides fit this app better. Redundant context adds cost without accuracy (2602.11988). |
| `flutter-add-integration-test` | Built around `flutter_driver` plus MCP driver tools. It also needs a device or emulator, and none is set up yet. Revisit at M6 if end-to-end tests are wanted. |
| `flutter-setup-localization`, `-use-http-package`, `-setup-declarative-routing`, `-build-responsive-layout`, `-implement-json-serialization`, `-add-widget-preview`; Dart FFI/ffigen/CLI/path/docs/doc-examples/pattern-matching/primary-constructors/checks/mocks | Not needed by this app: English only, no network, 4-tab navigation, phone only, or no FFI. |
| Community Riverpod and Drift skills (MADTeacher, evanca, skills.sh registries) | No official skills exist for either. The community ones are unvetted and unevaluated, and some are likely LLM-written (SkillsBench: self-written skills give ≈ 0 benefit). |
| Android official skills (`android/skills`) | Kotlin/Compose-oriented. No Health Connect skill is published there; the AndroidX one is internal to the AndroidX repo. |
| obra/superpowers | Only claims from its own maintainer and one 12-session blog test, none on Claude 5 models. Its mandatory brainstorm/plan/TDD/verify workflow is the "excessive procedure" pattern. |
| Generating a `CLAUDE.md` now, or writing custom skills for the specs | LLM-written context files and skills did not help in the studies above. The specs are already the source of truth. |

## Working practices for the build (no files needed)

- **Executable oracles over instructions.** The engine is verified by the spec `01` §12 worked examples, property tests, and differential tests against `reference/sim.py` (±0.01 kg on Ê). Build these early. They are the strongest feedback signal available.
- **CLAUDE.md later, tiny, and human-approved.** After M1 scaffolding, add only non-discoverable facts (exact test, run and codegen commands, plus "specs win over code"). Don't add an overview, and keep it under 20 lines.
- **Machine limits.** Follow [ENVIRONMENT.md](ENVIRONMENT.md). The machine has 7 GB of RAM: lower the Gradle heap right after `flutter create`, and never run a Gradle build and the emulator at the same time. Use the build → install APK → test loop on the existing `vocab_api37` AVD, which has Health Connect because it is API 37. The owner's phone is only for wireless adb, only for this app's package, and nothing on it is ever deleted.

## Re-evaluation trigger

Revisit this file if Flutter or Dart publish automated skill-eval results, or if a study tests skills on Claude 5-family models.
