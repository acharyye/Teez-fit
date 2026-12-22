import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';

import 'database.dart';
import 'settings.dart';

String _two(int v) => v.toString().padLeft(2, '0');

/// ISO 8601 with UTC offset, e.g. 2026-12-01T18:42:10+01:00 (spec 02 §1).
String isoWithOffset(DateTime t) {
  final l = t.toLocal();
  final o = l.timeZoneOffset;
  final sign = o.isNegative ? '-' : '+';
  return '${isoDate(l)}T${_two(l.hour)}:${_two(l.minute)}:${_two(l.second)}'
      '$sign${_two(o.inHours.abs())}:${_two(o.inMinutes.abs() % 60)}';
}

String _csvField(String v) =>
    v.contains(RegExp(r'[",\n\r]')) ? '"${v.replaceAll('"', '""')}"' : v;

/// One table as CSV: a header of column names, then one line per row.
/// Missing values are empty (spec 02: missing means missing).
Future<String> tableCsv(AppDatabase db, TableInfo<Table, Object?> table) async {
  final cols = table.$columns;
  final rows = await db
      .customSelect(
        'SELECT * FROM "${table.actualTableName}"',
        readsFrom: {table},
      )
      .get();
  final b = StringBuffer()..writeln(cols.map((c) => c.name).join(','));
  for (final r in rows) {
    b.writeln(
      cols
          .map((c) {
            final raw = r.data[c.name];
            if (raw == null) return '';
            switch (c.type) {
              case DriftSqlType.dateTime:
                final dt = db.typeMapping.read(DriftSqlType.dateTime, raw)!;
                return isoWithOffset(dt);
              case DriftSqlType.bool:
                return db.typeMapping.read(DriftSqlType.bool, raw)!
                    ? 'true'
                    : 'false';
              default:
                return _csvField(raw.toString());
            }
          })
          .join(','),
    );
  }
  return b.toString();
}

/// The export bundle (spec 02 §9): one CSV per table plus settings.json,
/// zipped. Returns the zip bytes.
Future<Uint8List> exportBundle(AppDatabase db) async {
  final archive = Archive();
  for (final t in db.allTables) {
    if (t.actualTableName == 'key_values') continue;
    archive.addFile(
      ArchiveFile.string('${t.actualTableName}.csv', await tableCsv(db, t)),
    );
  }
  final settings = await db.loadSettings();
  archive.addFile(
    ArchiveFile.string(
      'settings.json',
      const JsonEncoder.withIndent('  ').convert(settings.toJson()),
    ),
  );
  return ZipEncoder().encodeBytes(archive);
}

/// File name for an export made at [t], e.g. gym_export_2026-12-01_1842.zip.
String exportFileName(DateTime t) {
  final l = t.toLocal();
  return 'gym_export_${isoDate(l)}_${_two(l.hour)}${_two(l.minute)}.zip';
}
