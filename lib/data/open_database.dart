import 'package:drift_flutter/drift_flutter.dart';

import 'database.dart';

/// The app's database file. Shared across isolates so the notification
/// action handler (a background isolate) writes through the same connection
/// as the app when both run.
AppDatabase openAppDatabase() => AppDatabase(
  driftDatabase(
    name: 'gym_app',
    native: const DriftNativeOptions(shareAcrossIsolates: true),
  ),
);
