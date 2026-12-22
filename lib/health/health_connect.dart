import 'package:flutter/foundation.dart';
import 'package:health/health.dart';

import 'source.dart';

/// Health Connect through the `health` package (spec 04 §6, §7).
class HealthConnectSource implements HealthSource {
  HealthConnectSource();

  final _health = Health();
  bool _configured = false;

  Future<void> _configure() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  static HealthDataType _type(String name) =>
      HealthDataType.values.firstWhere((t) => t.name == name);

  @override
  Future<HealthAccess> access() async {
    await _configure();
    final status = await _health.getHealthConnectSdkStatus();
    final availability = switch (status) {
      HealthConnectSdkStatus.sdkAvailable => HealthAvailability.available,
      HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired =>
        HealthAvailability.needsUpdate,
      _ => HealthAvailability.unavailable,
    };
    if (availability != HealthAvailability.available) {
      return HealthAccess(availability: availability);
    }
    final granted = <String>{};
    for (final t in HealthType.permissions) {
      if (await _health.hasPermissions([_type(t)]) ?? false) granted.add(t);
    }
    var background = false;
    if (granted.isNotEmpty &&
        await _health.isHealthDataInBackgroundAvailable()) {
      background = await _health.isHealthDataInBackgroundAuthorized();
    }
    return HealthAccess(
      availability: availability,
      granted: granted,
      background: background,
    );
  }

  @override
  Future<HealthAccess> requestAccess() async {
    await _configure();
    final before = await access();
    if (before.availability != HealthAvailability.available) return before;
    final types = [for (final t in HealthType.permissions) _type(t)];
    await _health.requestAuthorization(
      types,
      permissions: [for (final _ in types) HealthDataAccess.READ],
    );
    final after = await access();
    if (after.connected &&
        !after.background &&
        await _health.isHealthDataInBackgroundAvailable()) {
      await _health.requestHealthDataInBackgroundAuthorization();
      return access();
    }
    return after;
  }

  @override
  Future<List<HealthPoint>> read(
    String type,
    DateTime from,
    DateTime to,
  ) async {
    await _configure();
    final points = await _health.getHealthDataFromTypes(
      types: [_type(type)],
      startTime: from,
      endTime: to,
    );
    return [
      for (final p in points)
        if (p.value case NumericHealthValue(:final numericValue))
          HealthPoint(
            recordId: p.uuid,
            type: p.type.name,
            start: p.dateFrom,
            end: p.dateTo,
            value: numericValue.toDouble(),
            unit: p.unit.name,
            origin: p.sourceName,
          ),
    ];
  }

  /// Writes sample records so sync can be tried on the emulator, where no
  /// Fitbit or Renpho app exists. Only in builds with `--dart-define=
  /// HC_TEST=true`, whose manifest (src/profile) declares the write
  /// permissions.
  Future<int> writeTestData(DateTime now) async {
    await _configure();
    const write = [
      HealthDataType.WEIGHT,
      HealthDataType.BODY_FAT_PERCENTAGE,
      HealthDataType.LEAN_BODY_MASS,
      HealthDataType.SLEEP_SESSION,
      HealthDataType.SLEEP_LIGHT,
      HealthDataType.SLEEP_DEEP,
      HealthDataType.SLEEP_REM,
      HealthDataType.SLEEP_AWAKE,
      HealthDataType.RESTING_HEART_RATE,
      HealthDataType.HEART_RATE_VARIABILITY_RMSSD,
      HealthDataType.HEART_RATE,
      HealthDataType.STEPS,
    ];
    await _health.requestAuthorization(
      write,
      permissions: [for (final _ in write) HealthDataAccess.READ_WRITE],
    );
    var n = 0;
    Future<void> w(
      HealthDataType type,
      double value,
      DateTime start, [
      DateTime? end,
    ]) async {
      final ok = await _health.writeHealthData(
        value: value,
        type: type,
        startTime: start,
        endTime: end,
      );
      if (ok) n++;
      debugPrint('test write $type $value $start: $ok');
    }

    final today = DateTime(now.year, now.month, now.day);
    for (var i = 2; i >= 0; i--) {
      final d = today.subtract(Duration(days: i));
      final wake = d.add(const Duration(hours: 6, minutes: 50));
      final bed = wake.subtract(const Duration(hours: 7, minutes: 30));
      // Sleep: session plus stages (light, deep, rem, a short wake).
      await w(HealthDataType.SLEEP_SESSION, 0, bed, wake);
      var t = bed;
      for (final (type, min) in [
        (HealthDataType.SLEEP_LIGHT, 120),
        (HealthDataType.SLEEP_DEEP, 90),
        (HealthDataType.SLEEP_AWAKE, 15),
        (HealthDataType.SLEEP_REM, 100),
        (HealthDataType.SLEEP_LIGHT, 125),
      ]) {
        final e = t.add(Duration(minutes: min));
        await w(type, 0, t, e);
        t = e;
      }
      await w(HealthDataType.HEART_RATE_VARIABILITY_RMSSD, 48.0 + i, wake);
      await w(HealthDataType.RESTING_HEART_RATE, 58.0 + i, wake);
      final weigh = wake.add(const Duration(minutes: 10));
      await w(HealthDataType.WEIGHT, 63.4 - 0.2 * i, weigh);
      await w(HealthDataType.BODY_FAT_PERCENTAGE, 15.1, weigh);
      await w(HealthDataType.LEAN_BODY_MASS, 53.6, weigh);
      for (var h = 9; h < 20; h += 2) {
        final s = d.add(Duration(hours: h));
        if (s.isAfter(now)) break;
        await w(
          HealthDataType.STEPS,
          800.0 + 100 * h,
          s,
          s.add(const Duration(hours: 1)),
        );
      }
    }
    // Heart rate during the last 40 minutes.
    for (var m = 40; m > 0; m -= 5) {
      final s = now.subtract(Duration(minutes: m));
      await w(HealthDataType.HEART_RATE, 95.0 + m, s);
    }
    return n;
  }
}
