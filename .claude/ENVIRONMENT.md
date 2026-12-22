# Development environment briefing (this machine)

Provided by the owner on 17 Nov 2026 and copied verbatim from the finished `~/projects/vocab` project. Read it before building, running an emulator or touching a device. Not auto-loaded by Claude Code.

Notes added for gym-app (17 Nov 2026):
- RAM check at setup: 7.1 GiB total, 2.8 GiB available with VS Code and Claude Code open. AVD `vocab_api37` exists.
- Dart MCP server (`.mcp.json`): ≈ 98 MB idle, 14 tools by default. Its runtime tools (hot reload, widget inspector, runtime errors) need `flutter run`, which is impractical on the emulator (section 3.2). Use them only with the phone, with the owner's OK.
- Health Connect is part of Android 14+ (API 34+), so it exists on the API 37 emulator. Fitbit and Renpho apps will not be there, so test sync with records written by a debug build. On the phone, granting Health Connect permissions goes through a system dialog, so ask the owner first.
- Dependencies named in spec `04` §7 (Riverpod, Drift, `health`, `workmanager`, `flutter_local_notifications`, `fl_chart`) are approved by the spec. Ask before adding any other dependency.

---

## 1. Hardware and OS

- Ubuntu 26.04.1 LTS, kernel 7.0, x86_64.
- CPU: Intel Core i5-8265U (4 cores / 8 threads, 1.6 GHz base, a laptop chip). VT-x is on and `/dev/kvm`
  is usable by the user (the user is in the `kvm` group via ACL), so the emulator gets hardware acceleration.
- **RAM: 7.1 GB total, plus a 4 GB swap file.** This is the main constraint. With VS Code and Claude Code
  open, usually only **2–3.5 GB is free**. Check with `free -h` before anything heavy.
- Disk: 233 GB NVMe, about 127 GB free. Disk is not a problem.
- No GPU acceleration for the emulator in practice (it runs with software rendering, see section 4).

## 2. Installed toolchain (user space, no sudo)

| Tool | Version | Location |
|---|---|---|
| Flutter (stable, git checkout) | 3.47.9 | `~/development/flutter` |
| Dart | 3.13.7 (bundled) | same |
| JDK | Temurin 21.0.13 | `~/development/jdk` (symlink to `~/development/jdk-21.0.13+9`) |
| Android SDK | | `~/Android/Sdk` (≈ 9.3 GB) |
| cmdline-tools | latest | `~/Android/Sdk/cmdline-tools/latest/bin` (sdkmanager, avdmanager) |
| Platforms | android-35, android-36, android-37.0 | 35 was auto-installed by a plugin during a release build |
| Build-tools | 36.0.0, 37.0.0 | |
| NDK | 28.2.13676358 | |
| CMake | installed in the SDK | |
| Emulator + system image | `android-37.0;google_apis;x86_64` | |
| Python | 3.14.4 (system) with `python3.14-venv` | use a per-project `.venv` |
| espeak-ng | 1.52 (apt) | only needed if you generate IPA |

- SDK licenses are already accepted.
- `flutter doctor`: Flutter ✓, Android toolchain ✓ (SDK 37.0.0). "No devices" is normal until an emulator
  or phone is connected.
- Flutter config: **web, Linux, macOS and Windows desktop targets are disabled** (`flutter config`);
  analytics are off. Android (and iOS, which cannot build here) are the only targets. Re-enable a target
  with `flutter config --enable-web` only if the new app needs it, and ask the owner first.
- Caches: `~/.gradle` ≈ 3.3 GB, `~/.pub-cache` ≈ 0.6 GB. They are shared between projects, so the first
  build of a new project is faster than a cold machine.

### Environment variables

They are in `~/.bashrc`. A non-interactive shell (like Claude's Bash tool) may not load them. If `flutter`
or `adb` is "not found", run:

```bash
export JAVA_HOME=$HOME/development/jdk ANDROID_HOME=$HOME/Android/Sdk
export PATH=$JAVA_HOME/bin:$HOME/development/flutter/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH
```

### What `flutter create` generated in the last project (for reference)

- Android Gradle Plugin 9.1.0, Kotlin Android plugin 2.4.0, Gradle wrapper 9.3.1, Kotlin DSL
  (`build.gradle.kts`, `settings.gradle.kts`).
- Java/Kotlin target 17 (`JavaVersion.VERSION_17`, `JvmTarget.JVM_17`); builds fine with JDK 21.
- `compileSdk`, `minSdk`, `targetSdk`, `ndkVersion` come from the Flutter defaults. The release build
  resolved **targetSdk 36 / compileSdk 36**. Google Play requires targetSdk 36 for new apps since 2026-08-31.
- The template signs release builds with the **debug key**. A Play upload needs the owner's own keystore.
- The template adds the `INTERNET` permission only to the debug/profile manifests, not to release. If the
  app must be offline, check the merged release manifest with
  `aapt2 dump permissions build/app/outputs/flutter-apk/app-release.apk`
  (aapt2 is in `~/Android/Sdk/build-tools/37.0.0/`).

## 3. RAM problems and the rules that came out of them

1. **The first Gradle build was OOM-killed (exit code 137).** Flutter's template sets
   `org.gradle.jvmargs=-Xmx8G` in `android/gradle.properties`, which is more than the machine has, and the
   emulator was running at the same time. **Right after `flutter create`, lower the Gradle heap.** This
   setting has worked for every build since:

   ```properties
   org.gradle.jvmargs=-Xmx2G -XX:MaxMetaspaceSize=768m -XX:ReservedCodeCacheSize=256m -XX:+HeapDumpOnOutOfMemoryError
   kotlin.daemon.jvmargs=-Xmx1G
   ```

2. **Never run a Gradle build (`flutter build apk`, `flutter run`, `./gradlew …`) and the Android emulator
   at the same time.** Together they do not fit. The order that works:
   build the APK → check that no Gradle/Kotlin daemons are left (`pgrep -af -i gradle`, stop them with
   `cd android && ./gradlew --stop` if needed) and that ≈ 3 GB is free → start the emulator → `adb install`
   the built APK → test → shut the emulator down (`adb emu kill`) before the next build.
   This also means `flutter run` with hot reload on the emulator is not practical here. Build an APK and
   install it, or use a physical phone (section 5), which costs no RAM on this machine.
3. While the emulator boots or runs under load, Android often shows **"System UI isn't responding"**. That
   is memory/CPU pressure, not an app bug: tap **Wait** (or send the tap via adb) and continue.
4. Large Python data jobs are fine if they stream. In the last project a 1.9 M-sentence corpus took about
   1.3 GB RAM. Do not load multi-GB files whole; stream them, and keep a heavy Python job and the emulator
   apart as well.
5. Unit and widget tests (`flutter analyze && flutter test`) are light and can run anytime, but not while a
   Gradle build is already running.

## 4. Android emulator

- Existing AVD: **`vocab_api37`**: Pixel 6 profile (1080×2400, 420 dpi), API 37 google_apis x86_64,
  `hw.ramSize=2048`, `vm.heapSize=228M`, 10 GB data partition. You may reuse it for another app, or create
  your own with `avdmanager` using the same installed system image (no new download). Keep RAM at 2 GB or
  less.
- **Headless start that works** (no window, software GPU, small budget):

  ```bash
  emulator -avd vocab_api37 -no-window -no-audio -no-boot-anim -no-snapshot \
    -gpu swiftshader_indirect -memory 2048 -cores 2 &
  adb wait-for-device
  until [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do sleep 2; done
  ```

  Then `adb install -r build/app/outputs/flutter-apk/app-release.apk`,
  `adb shell am start -n <applicationId>/.MainActivity`, and take screenshots with
  `adb exec-out screencap -p > shot.png` (then look at the PNG). Send taps with `adb shell input tap x y`.
  (If the harness blocks `sleep` in the foreground, run the wait loop in the background or use a monitor.)
- Build an **x86_64** APK for the emulator (`flutter build apk --release --target-platform android-x64`, or
  the default fat APK) and an **arm64** APK for the phone (`--target-platform android-arm64`).
- It is slow: swiftshader software rendering plus memory pressure. App cold start on the emulator was
  6.4 s first launch and 3.4 s relaunch, while the same app on the real phone started in 0.41 s. **Do not
  judge performance on the emulator**; measure on the phone.
- Useful checks that worked on the emulator: airplane mode (`adb shell cmd connectivity airplane-mode enable`),
  dark theme (`adb shell cmd uimode night yes`), font scale (`adb shell settings put system font_scale 1.3`),
  and force-stop plus relaunch to test persistence (`adb shell am force-stop <id>`).

## 5. Physical test device: the owner's personal phone

- **Samsung Galaxy A55 (SM-A556E), Android 16 (API 36)**, 1080×2340 at 450 dpi (≈ 384 × 832 dp), arm64.
- **USB adb does not work on this machine.** The connection drops at "authorizing" within about 2 seconds,
  because Ubuntu's **ModemManager** service probes the Samsung modem port, even in "Charging only" mode.
  (Stopping it with `sudo systemctl stop ModemManager` was an option, but the owner chose wireless instead,
  and ModemManager is still active.) **Use Wi-Fi wireless debugging:**
  1. The owner turns on Developer options → Wireless debugging and opens "Pair device with pairing code".
  2. `adb pair <ip:pairing-port> <code>` (only once per computer; this computer is already paired, but the
     pairing can expire, so it may need to be redone).
  3. Find the phone with `adb mdns services` (the `_adb-tls-connect` entry), then
     `adb connect <ip:port>`. The port changes every time wireless debugging is turned on.
  4. Install with `adb install -r app.apk` (`-r` = update, keeps the app's data).
- **Safety rules for the phone (owner's explicit, standing instructions):**
  - It holds the owner's important personal data. Touch **only your own app's package**: no other apps,
    no settings, no file browsing, no `adb shell monkey`, no `logcat -c`.
  - **Never delete anything on the phone**: no `adb uninstall`, no `pm clear`, no `rm`, not even files you
    put there yourself. Ask the owner first if an uninstall seems needed.
  - If an APK file must go on the phone, put it in its own folder such as `/sdcard/<appname>/`, never in
    Downloads.
  - Before sending taps, check that your app is the focused window
    (`adb shell dumpsys window | grep -E 'mCurrentFocus|mFocusedApp'`).
  - Explain each step that touches the phone before doing it. The owner wants to understand it.
- A release APK signed with the debug key installs as an update over an earlier debug-key build. Once a
  different signing key is used, an update fails and would need an uninstall; ask the owner first.

## 6. Other things learned

- **Accessibility / TalkBack (Flutter on Android):** Flutter's Android bridge wraps every semantics label in
  a `LocaleSpan` of the node's locale. For text in another language, set the locale on that subtree
  (`Semantics`/`localeForSubtree`), or TalkBack reads it with the English voice. The phone also needs the
  TTS voice data for that language installed.
- **Reduce motion:** an `AnimationController` with the default behavior gets cut to 5 % when the system
  disables animations. Use `AnimationBehavior.preserve` if a short animation must still run.
- **Release APK size reference:** a simple offline Flutter app was ≈ 18–21 MB (libflutter ≈ 11.8 MB, libapp
  ≈ 4 MB, plus assets). An arm64-only APK still contained a few stray 32-bit/x86 plugin libraries (≈ 0.2 MB,
  harmless). Play uses an AAB with per-ABI splits.
- **Measuring cold start on the phone:** `adb shell am start -W -S -n <id>/.MainActivity`, 10 runs, take the
  median. Memory: `adb shell dumpsys meminfo <id>` (TOTAL PSS).
- **New dependencies:** the last project kept dependencies minimal (`shared_preferences`, `package_info_plus`,
  `flutter_lints`) and asked the owner before adding any. Do the same unless the owner says otherwise.
- **iOS cannot be built here** (no macOS/Xcode). Only Android.
- **sudo:** the owner has sudo, Claude does not run it. If an apt package is needed, give the owner the
  exact command to run.
- **Git:** do not commit or push unless the owner asks.

## 7. Quick start for a new Flutter Android app on this machine

```bash
flutter create --org com.<org> --platforms android <app_name>
cd <app_name>
# 1. Lower the Gradle heap in android/gradle.properties (section 3) BEFORE the first build.
flutter analyze && flutter test
flutter build apk --release --target-platform android-x64   # emulator build; emulator must be OFF
# 2. Start the emulator only after the build finishes (section 4), then adb install -r ...
```
