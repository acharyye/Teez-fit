import 'package:gym_app/health/source.dart';

/// Health Connect stand-in: returns the stored points that overlap the
/// requested range and records each read.
class FakeHealth implements HealthSource {
  FakeHealth({
    this.points = const [],
    Set<String>? granted,
    this.background = true,
    this.available = true,
  }) : granted = granted ?? HealthType.permissions.toSet();

  List<HealthPoint> points;
  Set<String> granted;
  bool background;
  bool available;
  final reads = <(String, DateTime, DateTime)>[];
  int requests = 0;

  @override
  Future<HealthAccess> access() async => HealthAccess(
    availability: available
        ? HealthAvailability.available
        : HealthAvailability.unavailable,
    granted: available ? granted : const {},
    background: background,
  );

  @override
  Future<HealthAccess> requestAccess() async {
    requests++;
    return access();
  }

  @override
  Future<List<HealthPoint>> read(
    String type,
    DateTime from,
    DateTime to,
  ) async {
    reads.add((type, from, to));
    return [
      for (final p in points)
        if (p.type == type && p.start.isBefore(to) && !p.end.isBefore(from)) p,
    ];
  }
}

const fitbit = 'com.fitbit.FitbitMobile';
const renpho = 'com.qingniu.renpho';
const samsung = 'com.sec.android.app.shealth';

HealthPoint pt(
  String type,
  double value,
  DateTime start, {
  DateTime? end,
  String origin = fitbit,
  String? id,
  String unit = 'NO_UNIT',
}) => HealthPoint(
  recordId: id ?? '$type-${start.millisecondsSinceEpoch}',
  type: type,
  start: start,
  end: end ?? start,
  value: value,
  unit: unit,
  origin: origin,
);

DateTime t(int day, int h, [int m = 0]) => DateTime(2026, 12, day, h, m);

/// One night, one morning weigh-in, steps from two origins, and heart rate
/// around a workout on 1 Dec 18:00–19:00.
List<HealthPoint> sample() => [
  pt(HealthType.weight, 63.2, t(2, 7, 5), origin: renpho, unit: 'KILOGRAM'),
  pt(HealthType.bodyFat, 15.0, t(2, 7, 5), origin: renpho, unit: 'PERCENT'),
  pt(HealthType.sleepSession, 430, t(1, 23, 20), end: t(2, 6, 50), id: 's1'),
  pt(HealthType.sleepLight, 0, t(1, 23, 20), end: t(2, 1, 20), id: 's1'),
  pt(HealthType.sleepDeep, 0, t(2, 1, 20), end: t(2, 2, 50), id: 's1'),
  pt(HealthType.sleepAwake, 0, t(2, 2, 50), end: t(2, 3, 5), id: 's1'),
  pt(HealthType.sleepRem, 0, t(2, 3, 5), end: t(2, 4, 45), id: 's1'),
  pt(HealthType.sleepLight, 0, t(2, 4, 45), end: t(2, 6, 50), id: 's1'),
  pt(HealthType.hrv, 50, t(2, 6, 50)),
  pt(HealthType.restingHr, 57, t(2, 6, 50)),
  pt(HealthType.steps, 1000, t(1, 10), end: t(1, 11)),
  pt(HealthType.steps, 2000, t(1, 15), end: t(1, 16)),
  pt(HealthType.steps, 500, t(2, 8), end: t(2, 8, 30)),
  pt(HealthType.steps, 3200, t(1, 10), end: t(1, 11), origin: samsung),
  pt(HealthType.heartRate, 90, t(1, 17, 50), id: 'hr'),
  pt(HealthType.heartRate, 120, t(1, 18, 10), id: 'hr'),
  pt(HealthType.heartRate, 100, t(1, 19, 20), id: 'hr'),
  pt(HealthType.heartRate, 80, t(1, 19, 40), id: 'hr'),
];
