import 'dart:convert';

import '../platform/platform.dart';
import 'database.dart';
import 'export.dart';
import 'settings.dart';

/// Weekly auto-backup (spec 02 §9, 04 §7): the export bundle (CSVs and
/// settings.json; never the photos) written into a folder the owner picks.
/// It runs when the app opens or returns to the front and the last backup
/// is at least [backupEvery] old (decision #36). Old backups are kept.
const backupEvery = Duration(days: 7);

const _key = 'backup';

class BackupState {
  const BackupState({
    this.folderUri,
    this.folderName,
    this.lastAt,
    this.lastFile,
    this.lastError,
  });

  final String? folderUri;
  final String? folderName;
  final DateTime? lastAt;
  final String? lastFile;

  /// The last attempt's error; cleared by the next success.
  final String? lastError;

  bool dueAt(DateTime now) =>
      folderUri != null &&
      (lastAt == null || now.difference(lastAt!) >= backupEvery);

  Map<String, Object?> toJson() => {
    'folderUri': folderUri,
    'folderName': folderName,
    'lastAt': lastAt?.toUtc().toIso8601String(),
    'lastFile': lastFile,
    'lastError': lastError,
  };

  factory BackupState.fromJson(Map<String, Object?> j) => BackupState(
    folderUri: j['folderUri'] as String?,
    folderName: j['folderName'] as String?,
    lastAt: j['lastAt'] == null
        ? null
        : DateTime.parse(j['lastAt']! as String).toLocal(),
    lastFile: j['lastFile'] as String?,
    lastError: j['lastError'] as String?,
  );
}

/// e.g. gym_backup_2026-12-06_0900.zip
String backupFileName(DateTime t) =>
    exportFileName(t).replaceFirst('gym_export_', 'gym_backup_');

class BackupRepository {
  BackupRepository(this.db, this.platform, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;

  final AppDatabase db;
  final AppPlatform platform;
  final DateTime Function() _now;

  Stream<BackupState> watch() => (db.select(
    db.keyValues,
  )..where((k) => k.key.equals(_key))).watchSingleOrNull().map(_parse);

  Future<BackupState> load() async => _parse(
    await (db.select(
      db.keyValues,
    )..where((k) => k.key.equals(_key))).getSingleOrNull(),
  );

  BackupState _parse(KeyValue? row) => row == null
      ? const BackupState()
      : BackupState.fromJson(
          (jsonDecode(row.value) as Map).cast<String, Object?>(),
        );

  Future<void> _save(BackupState s) => db
      .into(db.keyValues)
      .insertOnConflictUpdate(
        KeyValuesCompanion.insert(key: _key, value: jsonEncode(s.toJson())),
      );

  /// Lets the owner pick the folder, then backs up right away. False when
  /// the picker was cancelled.
  Future<bool> chooseFolder() async {
    final f = await platform.pickFolder();
    if (f == null) return false;
    final cur = await load();
    await _save(
      BackupState(
        folderUri: f.uri,
        folderName: f.name,
        lastAt: cur.lastAt,
        lastFile: cur.lastFile,
      ),
    );
    await backUp(force: true);
    return true;
  }

  /// Writes a backup when one is due (or [force]). Returns the file name,
  /// or null when nothing was written. Errors are stored, not thrown.
  Future<String?> backUp({bool force = false}) async {
    final s = await load();
    final now = _now();
    if (s.folderUri == null || (!force && !s.dueAt(now))) return null;
    final name = backupFileName(now);
    try {
      if (!await platform.folderWritable(s.folderUri!)) {
        throw StateError('No access to the folder; choose it again.');
      }
      await platform.writeFile(s.folderUri!, name, await exportBundle(db));
    } catch (e) {
      await _save(
        BackupState(
          folderUri: s.folderUri,
          folderName: s.folderName,
          lastAt: s.lastAt,
          lastFile: s.lastFile,
          lastError: e is StateError ? e.message : '$e',
        ),
      );
      return null;
    }
    await _save(
      BackupState(
        folderUri: s.folderUri,
        folderName: s.folderName,
        lastAt: now,
        lastFile: name,
      ),
    );
    return name;
  }
}

/// "2026-12-06 09:00": the time of the last backup, as Settings shows it.
String backupWhen(DateTime t) =>
    '${isoDate(t)} ${t.hour.toString().padLeft(2, '0')}:'
    '${t.minute.toString().padLeft(2, '0')}';
