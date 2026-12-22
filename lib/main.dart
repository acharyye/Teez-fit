import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart'
    show LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'data/database.dart';
import 'data/open_database.dart';
import 'data/training_repository.dart';
import 'health/background.dart';
import 'health/health_connect.dart';
import 'notifications/reminders.dart';
import 'widget/home_widget.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _registerFontLicenses();
  // Draw behind the system bars (the theme makes them transparent).
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  final db = openAppDatabase();
  // Data-quality rule (spec 02 §8): finish forgotten sessions.
  await TrainingRepository(db).autoFinishStale();
  final reminders = LocalReminders.instance;
  try {
    await reminders.init();
  } catch (e) {
    debugPrint('Notifications unavailable: $e');
  }
  try {
    await initHomeWidget();
  } catch (e) {
    debugPrint('Home widget unavailable: $e');
  }
  try {
    await registerBackgroundSync();
  } catch (e) {
    debugPrint('Background sync unavailable: $e');
  }
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        reminderSchedulerProvider.overrideWithValue(reminders),
        healthSourceProvider.overrideWithValue(HealthConnectSource()),
      ],
      child: const GymApp(),
    ),
  );
  await _askNotificationPermissionOnce(db, reminders);
}

/// Android 13+ asks the user once; the answer can be changed later in the
/// system settings.
Future<void> _askNotificationPermissionOnce(
  AppDatabase db,
  LocalReminders reminders,
) async {
  const key = 'notificationPermissionAsked';
  final asked = await (db.select(
    db.keyValues,
  )..where((k) => k.key.equals(key))).getSingleOrNull();
  if (asked != null) return;
  await db
      .into(db.keyValues)
      .insertOnConflictUpdate(
        KeyValuesCompanion(key: const Value(key), value: const Value('true')),
      );
  try {
    await reminders.requestPermission();
  } catch (e) {
    debugPrint('Permission request failed: $e');
  }
}

/// The bundled fonts' SIL Open Font License texts, shown in the app's
/// licence page (the licence asks for it to ship with the fonts).
void _registerFontLicenses() {
  for (final (font, file) in const [
    ('Doto', 'OFL-Doto.txt'),
    ('Inter', 'OFL-Inter.txt'),
    ('Space Mono', 'OFL-SpaceMono.txt'),
  ]) {
    LicenseRegistry.addLicense(() async* {
      yield LicenseEntryWithLineBreaks([
        font,
      ], await rootBundle.loadString('assets/fonts/$file'));
    });
  }
}
