/// The Health Connect boundary. [HealthSync] only talks to a [HealthSource],
/// so tests use a fake and the app uses `HealthConnectSource`.
library;

/// Health Connect types read by the app (spec 04 §6), as `health` package
/// names. BMI is not read: on Android the plugin derives it from weight and
/// height, and the Renpho CSV has it.
abstract final class HealthType {
  static const weight = 'WEIGHT';
  static const bodyFat = 'BODY_FAT_PERCENTAGE';
  static const leanMass = 'LEAN_BODY_MASS';
  static const sleepSession = 'SLEEP_SESSION';
  static const sleepAwake = 'SLEEP_AWAKE';
  static const sleepAwakeInBed = 'SLEEP_AWAKE_IN_BED';
  static const sleepOutOfBed = 'SLEEP_OUT_OF_BED';
  static const sleepLight = 'SLEEP_LIGHT';
  static const sleepDeep = 'SLEEP_DEEP';
  static const sleepRem = 'SLEEP_REM';
  static const sleepAsleep = 'SLEEP_ASLEEP';
  static const sleepUnknown = 'SLEEP_UNKNOWN';
  static const restingHr = 'RESTING_HEART_RATE';
  static const hrv = 'HEART_RATE_VARIABILITY_RMSSD';
  static const heartRate = 'HEART_RATE';
  static const steps = 'STEPS';

  static const sleepStages = [
    sleepAwake,
    sleepAwakeInBed,
    sleepOutOfBed,
    sleepLight,
    sleepDeep,
    sleepRem,
    sleepAsleep,
    sleepUnknown,
  ];

  /// Stages that count as awake when computing sleep duration.
  static const awakeStages = {sleepAwake, sleepAwakeInBed, sleepOutOfBed};

  /// Read over a sliding window on every sync.
  static const windowed = [
    weight,
    bodyFat,
    leanMass,
    sleepSession,
    ...sleepStages,
    restingHr,
    hrv,
  ];

  /// The types the permission request asks for. Sleep stages come with the
  /// sleep permission.
  static const permissions = [
    weight,
    bodyFat,
    leanMass,
    sleepSession,
    restingHr,
    hrv,
    heartRate,
    steps,
  ];
}

/// One value read from Health Connect.
class HealthPoint {
  const HealthPoint({
    required this.recordId,
    required this.type,
    required this.start,
    required this.end,
    required this.value,
    required this.unit,
    required this.origin,
  });

  /// Health Connect record id. Samples of one heart-rate record and stages of
  /// one sleep session share it.
  final String recordId;
  final String type;
  final DateTime start;
  final DateTime end;
  final double value;
  final String unit;

  /// Package name of the app that wrote the record.
  final String origin;

  /// Stable row key: the same record read again maps to the same row.
  String get key => '$recordId|$type|${start.millisecondsSinceEpoch}';

  @override
  String toString() => '$type $value $unit $start–$end ($origin)';
}

enum HealthAvailability {
  /// Not on this phone (Android < 14 without the app) or not supported.
  unavailable,

  /// The Health Connect app must be installed or updated.
  needsUpdate,

  available,
}

class HealthAccess {
  const HealthAccess({
    required this.availability,
    this.granted = const {},
    this.background = false,
  });

  final HealthAvailability availability;

  /// Types from [HealthType.permissions] the user allowed.
  final Set<String> granted;

  /// Reads allowed while the app is in the background (3-hourly sync).
  final bool background;

  bool get connected =>
      availability == HealthAvailability.available && granted.isNotEmpty;

  static const none = HealthAccess(
    availability: HealthAvailability.unavailable,
  );
}

abstract class HealthSource {
  Future<HealthAccess> access();

  /// Shows the Health Connect permission screen. Needs the app in the
  /// foreground.
  Future<HealthAccess> requestAccess();

  /// Records of [type] overlapping [from]–[to].
  Future<List<HealthPoint>> read(String type, DateTime from, DateTime to);
}

/// The default before main() overrides it, and in tests that don't care.
class NoHealthSource implements HealthSource {
  const NoHealthSource();

  @override
  Future<HealthAccess> access() async => HealthAccess.none;

  @override
  Future<HealthAccess> requestAccess() async => HealthAccess.none;

  @override
  Future<List<HealthPoint>> read(
    String type,
    DateTime from,
    DateTime to,
  ) async => const [];
}
