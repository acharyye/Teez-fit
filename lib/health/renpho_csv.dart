import 'dart:convert';

import 'package:drift/drift.dart';

import '../data/database.dart';
import '../data/settings.dart';

/// One parsed row of a Renpho CSV export (spec 02 §4.4, CSV-R).
class RenphoRow {
  RenphoRow(this.measuredAt, this.values, this.raw);

  final DateTime measuredAt;

  /// Field name (as in [RenphoMeasurements]) → value in kg, %, kcal, years.
  final Map<String, double> values;

  /// Header → original cell.
  final Map<String, String> raw;
}

class RenphoParse {
  RenphoParse(this.rows, this.skipped, this.columns);
  final List<RenphoRow> rows;

  /// Lines with no readable time.
  final int skipped;

  /// Header → field it was read into (null: kept in raw only).
  final Map<String, String?> columns;
}

/// Header keywords → field. Checked in order, on the header lowercased with
/// everything except letters removed (so "Body Fat(%)" → "bodyfat").
const _fields = [
  ('fatfree', 'fatFreeMassKg'),
  ('leanbody', 'fatFreeMassKg'),
  ('subcutaneous', 'subcutaneousFatPct'),
  ('visceral', 'visceralFat'),
  ('skeletal', 'skeletalMusclePct'),
  ('bodyfat', 'bodyFatPct'),
  ('bodywater', 'bodyWaterPct'),
  ('water', 'bodyWaterPct'),
  ('musclemass', 'muscleMassKg'),
  ('bone', 'boneMassKg'),
  ('protein', 'proteinPct'),
  ('bmr', 'bmrKcal'),
  ('basalmetabolic', 'bmrKcal'),
  ('metabolicage', 'metabolicAge'),
  ('bodyage', 'metabolicAge'),
  ('bmi', 'bmi'),
  ('weight', 'weightKg'),
];

/// Fields that are masses, converted when the file is in pounds.
const _massFields = {'weightKg', 'fatFreeMassKg', 'muscleMassKg', 'boneMassKg'};

const _lbToKg = 0.45359237;

String _norm(String h) => h.toLowerCase().replaceAll(RegExp('[^a-z]'), '');

/// Splits CSV text into rows of cells (quotes and doubled quotes handled).
List<List<String>> _splitCsv(String text, String sep) {
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;
  for (var i = 0; i < text.length; i++) {
    final c = text[i];
    if (quoted) {
      if (c == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else {
        cell.write(c);
      }
    } else if (c == '"') {
      quoted = true;
    } else if (c == sep) {
      row.add(cell.toString().trim());
      cell.clear();
    } else if (c == '\n' || c == '\r') {
      if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      row.add(cell.toString().trim());
      cell.clear();
      if (row.any((x) => x.isNotEmpty)) rows.add(row);
      row = <String>[];
    } else {
      cell.write(c);
    }
  }
  row.add(cell.toString().trim());
  if (row.any((x) => x.isNotEmpty)) rows.add(row);
  return rows;
}

const _months = {
  'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6, //
  'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
};

/// Parses the date-time formats seen in exports: "2026-11-17 07:02:13",
/// "2026/11/17 7:02", "2026.11.17 07:02", "11/17/2026, 7:02:13 AM",
/// "17.11.2026 07:02", "Nov 17, 2026 7:02 AM". [dayFirst] decides
/// numeric dates with the year last.
DateTime? parseRenphoTime(String s, {bool dayFirst = false}) {
  final t = s.trim();
  if (t.isEmpty) return null;
  final iso = DateTime.tryParse(t.replaceFirst(' ', 'T'));
  if (iso != null && RegExp(r'^\d{4}-').hasMatch(t)) return iso;
  final pm = RegExp(r'\bpm\b', caseSensitive: false).hasMatch(t);
  final am = RegExp(r'\bam\b', caseSensitive: false).hasMatch(t);
  final words = RegExp('[a-zA-Z]{3,}').allMatches(t).map((m) => m[0]!);
  final month = words
      .map((w) => _months[w.substring(0, 3).toLowerCase()])
      .whereType<int>()
      .firstOrNull;
  final nums = RegExp(r'\d+')
      .allMatches(t)
      .map((m) => int.parse(m[0]!))
      .toList();
  int y, mo, d;
  List<int> time;
  if (month != null) {
    // "Nov 17, 2026 7:02 AM" or "17 Nov 2026 07:02"
    if (nums.length < 2) return null;
    final yi = nums.indexWhere((n) => n > 31);
    if (yi < 0) return null;
    y = nums[yi];
    d = nums[yi == 0 ? 1 : 0];
    mo = month;
    time = nums.sublist(yi == 0 ? 2 : yi + 1);
  } else {
    if (nums.length < 3) return null;
    if (nums[0] > 31) {
      (y, mo, d) = (nums[0], nums[1], nums[2]);
    } else {
      y = nums[2];
      (mo, d) = dayFirst ? (nums[1], nums[0]) : (nums[0], nums[1]);
    }
    time = nums.sublist(3);
  }
  if (y < 100) y += 2000;
  var h = time.isNotEmpty ? time[0] : 0;
  final mi = time.length > 1 ? time[1] : 0;
  final sec = time.length > 2 ? time[2] : 0;
  if (pm && h < 12) h += 12;
  if (am && h == 12) h = 0;
  if (mo < 1 || mo > 12 || d < 1 || d > 31 || h > 23 || mi > 59) return null;
  return DateTime(y, mo, d, h, mi, sec);
}

/// Numeric dates with the year last are month-first unless a value above
/// 12 shows the file is day-first.
bool _detectDayFirst(Iterable<String> cells) {
  for (final c in cells) {
    final m = RegExp(r'^(\d{1,2})[./-](\d{1,2})[./-]\d{2,4}')
        .firstMatch(c.trim());
    if (m == null) continue;
    if (int.parse(m[1]!) > 12) return true;
    if (int.parse(m[2]!) > 12) return false;
  }
  return false;
}

double? _number(String cell, String sep) {
  var c = cell.trim();
  if (c.isEmpty || c == '--' || c == '-') return null;
  if (sep != ',') c = c.replaceAll(',', '.');
  final m = RegExp(r'-?\d+(\.\d+)?').firstMatch(c);
  return m == null ? null : double.parse(m[0]!);
}

RenphoParse parseRenphoCsv(String text) {
  final body = text.startsWith('﻿') ? text.substring(1) : text;
  final firstLine = body.split(RegExp(r'\r?\n')).first;
  final sep = [
    ';',
    '\t',
    ',',
  ].firstWhere((s) => s.allMatches(firstLine).length >= 2, orElse: () => ',');
  final lines = _splitCsv(body, sep);
  if (lines.isEmpty) return RenphoParse(const [], 0, const {});
  final header = lines.first;
  final normed = header.map(_norm).toList();

  // Time: one column with date and time, or separate date and time columns.
  var timeCol = normed.indexWhere(
    (h) => h.contains('timeofmeasurement') || h.contains('measuredat'),
  );
  var dateCol = -1;
  if (timeCol < 0) {
    dateCol = normed.indexWhere((h) => h == 'date' || h.contains('date'));
    final t = normed.indexWhere((h) => h == 'time' || h.contains('time'));
    if (dateCol >= 0 && t >= 0 && t != dateCol) {
      timeCol = t;
    } else {
      timeCol = dateCol >= 0 ? dateCol : t;
      dateCol = -1;
    }
  }

  final columns = <String, String?>{};
  final fieldOf = <int, String>{};
  final pounds = <int>{};
  for (var i = 0; i < header.length; i++) {
    if (i == timeCol || i == dateCol) {
      columns[header[i]] = 'measuredAt';
      continue;
    }
    final f = _fields.where((k) => normed[i].contains(k.$1)).firstOrNull?.$2;
    // Only the first column per field counts.
    if (f != null && !fieldOf.containsValue(f)) {
      fieldOf[i] = f;
      if (RegExp(r'\blbs?\b', caseSensitive: false).hasMatch(header[i])) {
        pounds.add(i);
      }
    }
    columns[header[i]] = fieldOf[i];
  }
  if (timeCol < 0) return RenphoParse(const [], lines.length - 1, columns);

  final data = lines.skip(1).toList();
  String timeText(List<String> r) {
    String at(int i) => i >= 0 && i < r.length ? r[i] : '';
    return dateCol >= 0 ? '${at(dateCol)} ${at(timeCol)}' : at(timeCol);
  }

  final dayFirst = _detectDayFirst(data.map(timeText));
  final rows = <RenphoRow>[];
  var skipped = 0;
  for (final r in data) {
    final t = parseRenphoTime(timeText(r), dayFirst: dayFirst);
    if (t == null) {
      skipped++;
      continue;
    }
    final values = <String, double>{};
    for (final MapEntry(key: i, value: f) in fieldOf.entries) {
      if (i >= r.length) continue;
      var v = _number(r[i], sep);
      if (v == null) continue;
      final lb =
          pounds.contains(i) ||
          RegExp(r'\d\s*lbs?\b', caseSensitive: false).hasMatch(r[i]);
      if (_massFields.contains(f) && lb) v *= _lbToKg;
      values[f] = v;
    }
    rows.add(
      RenphoRow(t, values, {
        for (var i = 0; i < header.length && i < r.length; i++) header[i]: r[i],
      }),
    );
  }
  return RenphoParse(rows, skipped, columns);
}

class RenphoImportResult {
  const RenphoImportResult({
    required this.added,
    required this.merged,
    required this.skipped,
    required this.weightsAdded,
    this.earlier = 0,
    this.from,
    this.to,
  });

  /// New measurements.
  final int added;

  /// Rows from before the experiment start, left out (#49).
  final int earlier;

  /// Measurements already imported (same timestamp), updated.
  final int merged;
  final int skipped;

  /// Weights Health Connect didn't have, added to the bodyweight series.
  final int weightsAdded;
  final DateTime? from;
  final DateTime? to;

  String get summary {
    String d(DateTime t) => isoDate(t);
    final range = from == null ? '' : ' (${d(from!)} to ${d(to!)})';
    return '$added new, $merged already imported$range'
        '${weightsAdded > 0 ? ', $weightsAdded weights added' : ''}'
        '${earlier > 0 ? ', $earlier from before the experiment left out' : ''}'
        '${skipped > 0 ? ', $skipped lines skipped' : ''}.';
  }
}

const renphoLastImportKey = 'renpho.lastImport';

/// Stores a parsed export. Duplicate rows merge by timestamp (spec 02 §9).
/// A weight goes into the bodyweight series only if Health Connect had no
/// weight within 10 minutes of it.
Future<RenphoImportResult> importRenpho(
  AppDatabase db,
  RenphoParse parsed, {
  DateTime Function() clock = DateTime.now,
}) async {
  final settings = await db.loadSettings();
  final now = clock();
  var added = 0, merged = 0, weights = 0, earlier = 0;
  DateTime? from, to;
  await db.transaction(() async {
    for (final r in parsed.rows) {
      final t = r.measuredAt;
      // Before the experiment start: the dry run's data is deleted (#49).
      if (settings.phases.phaseOn(t) == 'dry_run') {
        earlier++;
        continue;
      }
      if (from == null || t.isBefore(from!)) from = t;
      if (to == null || t.isAfter(to!)) to = t;
      final exists = await (db.select(
        db.renphoMeasurements,
      )..where((m) => m.measuredAt.equals(t))).getSingleOrNull();
      Value<double?> v(String f) => Value(r.values[f]);
      final row = RenphoMeasurementsCompanion(
        measuredAt: Value(t),
        date: Value(isoDate(t)),
        weightKg: v('weightKg'),
        bmi: v('bmi'),
        bodyFatPct: v('bodyFatPct'),
        fatFreeMassKg: v('fatFreeMassKg'),
        subcutaneousFatPct: v('subcutaneousFatPct'),
        visceralFat: v('visceralFat'),
        bodyWaterPct: v('bodyWaterPct'),
        skeletalMusclePct: v('skeletalMusclePct'),
        muscleMassKg: v('muscleMassKg'),
        boneMassKg: v('boneMassKg'),
        proteinPct: v('proteinPct'),
        bmrKcal: v('bmrKcal'),
        metabolicAge: v('metabolicAge'),
        raw: Value(jsonEncode(r.raw)),
        phase: Value(settings.phases.phaseOn(t)),
        updatedAt: Value(now),
      );
      if (exists == null) {
        await db.into(db.renphoMeasurements).insert(row);
        added++;
      } else {
        await (db.update(
          db.renphoMeasurements,
        )..where((m) => m.measuredAt.equals(t))).write(row);
        merged++;
      }

      final kg = r.values['weightKg'];
      if (kg == null) continue;
      final near =
          await (db.select(db.bodyWeights)..where(
                (b) =>
                    b.source.equals('health_connect') &
                    b.measuredAt.isBiggerOrEqualValue(
                      t.subtract(const Duration(minutes: 10)),
                    ) &
                    b.measuredAt.isSmallerOrEqualValue(
                      t.add(const Duration(minutes: 10)),
                    ),
              ))
              .get();
      if (near.isNotEmpty) continue;
      final id = 'csv:${t.millisecondsSinceEpoch ~/ 1000}';
      final had = await (db.select(
        db.bodyWeights,
      )..where((b) => b.id.equals(id))).getSingleOrNull();
      await db
          .into(db.bodyWeights)
          .insertOnConflictUpdate(
            BodyWeightsCompanion.insert(
              id: id,
              date: isoDate(t),
              measuredAt: t,
              kg: kg,
              source: const Value('renpho_csv'),
              origin: const Value('renpho_csv'),
              phase: settings.phases.phaseOn(t),
              updatedAt: Value(now),
            ),
          );
      if (had == null) weights++;
    }
    await db
        .into(db.keyValues)
        .insertOnConflictUpdate(
          KeyValuesCompanion.insert(
            key: renphoLastImportKey,
            value: now.toIso8601String(),
          ),
        );
  });
  return RenphoImportResult(
    added: added,
    merged: merged,
    skipped: parsed.skipped,
    weightsAdded: weights,
    earlier: earlier,
    from: from,
    to: to,
  );
}
