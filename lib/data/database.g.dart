// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, Exercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workingSetsMeta = const VerificationMeta(
    'workingSets',
  );
  @override
  late final GeneratedColumn<int> workingSets = GeneratedColumn<int>(
    'working_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warmupSetsMeta = const VerificationMeta(
    'warmupSets',
  );
  @override
  late final GeneratedColumn<int> warmupSets = GeneratedColumn<int>(
    'warmup_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dropSetsMeta = const VerificationMeta(
    'dropSets',
  );
  @override
  late final GeneratedColumn<int> dropSets = GeneratedColumn<int>(
    'drop_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _clsMeta = const VerificationMeta('cls');
  @override
  late final GeneratedColumn<String> cls = GeneratedColumn<String>(
    'cls',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incrementKgMeta = const VerificationMeta(
    'incrementKg',
  );
  @override
  late final GeneratedColumn<double> incrementKg = GeneratedColumn<double>(
    'increment_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _muscleGroupMeta = const VerificationMeta(
    'muscleGroup',
  );
  @override
  late final GeneratedColumn<String> muscleGroup = GeneratedColumn<String>(
    'muscle_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isoMeta = const VerificationMeta('iso');
  @override
  late final GeneratedColumn<bool> iso = GeneratedColumn<bool>(
    'iso',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("iso" IN (0, 1))',
    ),
  );
  static const VerificationMeta _startLoadMeta = const VerificationMeta(
    'startLoad',
  );
  @override
  late final GeneratedColumn<double> startLoad = GeneratedColumn<double>(
    'start_load',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startRepsMeta = const VerificationMeta(
    'startReps',
  );
  @override
  late final GeneratedColumn<String> startReps = GeneratedColumn<String>(
    'start_reps',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inProgramMeta = const VerificationMeta(
    'inProgram',
  );
  @override
  late final GeneratedColumn<bool> inProgram = GeneratedColumn<bool>(
    'in_program',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_program" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    name,
    day,
    position,
    workingSets,
    warmupSets,
    dropSets,
    cls,
    incrementKg,
    muscleGroup,
    isPrimary,
    iso,
    startLoad,
    startReps,
    inProgram,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('working_sets')) {
      context.handle(
        _workingSetsMeta,
        workingSets.isAcceptableOrUnknown(
          data['working_sets']!,
          _workingSetsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workingSetsMeta);
    }
    if (data.containsKey('warmup_sets')) {
      context.handle(
        _warmupSetsMeta,
        warmupSets.isAcceptableOrUnknown(data['warmup_sets']!, _warmupSetsMeta),
      );
    }
    if (data.containsKey('drop_sets')) {
      context.handle(
        _dropSetsMeta,
        dropSets.isAcceptableOrUnknown(data['drop_sets']!, _dropSetsMeta),
      );
    }
    if (data.containsKey('cls')) {
      context.handle(
        _clsMeta,
        cls.isAcceptableOrUnknown(data['cls']!, _clsMeta),
      );
    } else if (isInserting) {
      context.missing(_clsMeta);
    }
    if (data.containsKey('increment_kg')) {
      context.handle(
        _incrementKgMeta,
        incrementKg.isAcceptableOrUnknown(
          data['increment_kg']!,
          _incrementKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_incrementKgMeta);
    }
    if (data.containsKey('muscle_group')) {
      context.handle(
        _muscleGroupMeta,
        muscleGroup.isAcceptableOrUnknown(
          data['muscle_group']!,
          _muscleGroupMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muscleGroupMeta);
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    } else if (isInserting) {
      context.missing(_isPrimaryMeta);
    }
    if (data.containsKey('iso')) {
      context.handle(
        _isoMeta,
        iso.isAcceptableOrUnknown(data['iso']!, _isoMeta),
      );
    } else if (isInserting) {
      context.missing(_isoMeta);
    }
    if (data.containsKey('start_load')) {
      context.handle(
        _startLoadMeta,
        startLoad.isAcceptableOrUnknown(data['start_load']!, _startLoadMeta),
      );
    }
    if (data.containsKey('start_reps')) {
      context.handle(
        _startRepsMeta,
        startReps.isAcceptableOrUnknown(data['start_reps']!, _startRepsMeta),
      );
    }
    if (data.containsKey('in_program')) {
      context.handle(
        _inProgramMeta,
        inProgram.isAcceptableOrUnknown(data['in_program']!, _inProgramMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercise(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      workingSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}working_sets'],
      )!,
      warmupSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warmup_sets'],
      )!,
      dropSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}drop_sets'],
      )!,
      cls: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cls'],
      )!,
      incrementKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}increment_kg'],
      )!,
      muscleGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle_group'],
      )!,
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
      iso: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}iso'],
      )!,
      startLoad: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_load'],
      ),
      startReps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_reps'],
      ),
      inProgram: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_program'],
      )!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class Exercise extends DataClass implements Insertable<Exercise> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String name;

  /// engine TrainingDay name: push, pull, legs, armsShoulders, chestBack.
  final String day;
  final int position;
  final int workingSets;
  final int warmupSets;
  final int dropSets;

  /// engine ExerciseClass name: reps, unilateral, bodyweight, timed.
  final String cls;
  final double incrementKg;
  final String muscleGroup;
  final bool isPrimary;
  final bool iso;
  final double? startLoad;

  /// JSON list of reps (seconds for timed) from the last known session.
  final String? startReps;

  /// False for exercises only used as substitutes.
  final bool inProgram;
  const Exercise({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.name,
    required this.day,
    required this.position,
    required this.workingSets,
    required this.warmupSets,
    required this.dropSets,
    required this.cls,
    required this.incrementKg,
    required this.muscleGroup,
    required this.isPrimary,
    required this.iso,
    this.startLoad,
    this.startReps,
    required this.inProgram,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['day'] = Variable<String>(day);
    map['position'] = Variable<int>(position);
    map['working_sets'] = Variable<int>(workingSets);
    map['warmup_sets'] = Variable<int>(warmupSets);
    map['drop_sets'] = Variable<int>(dropSets);
    map['cls'] = Variable<String>(cls);
    map['increment_kg'] = Variable<double>(incrementKg);
    map['muscle_group'] = Variable<String>(muscleGroup);
    map['is_primary'] = Variable<bool>(isPrimary);
    map['iso'] = Variable<bool>(iso);
    if (!nullToAbsent || startLoad != null) {
      map['start_load'] = Variable<double>(startLoad);
    }
    if (!nullToAbsent || startReps != null) {
      map['start_reps'] = Variable<String>(startReps);
    }
    map['in_program'] = Variable<bool>(inProgram);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      name: Value(name),
      day: Value(day),
      position: Value(position),
      workingSets: Value(workingSets),
      warmupSets: Value(warmupSets),
      dropSets: Value(dropSets),
      cls: Value(cls),
      incrementKg: Value(incrementKg),
      muscleGroup: Value(muscleGroup),
      isPrimary: Value(isPrimary),
      iso: Value(iso),
      startLoad: startLoad == null && nullToAbsent
          ? const Value.absent()
          : Value(startLoad),
      startReps: startReps == null && nullToAbsent
          ? const Value.absent()
          : Value(startReps),
      inProgram: Value(inProgram),
    );
  }

  factory Exercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercise(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      day: serializer.fromJson<String>(json['day']),
      position: serializer.fromJson<int>(json['position']),
      workingSets: serializer.fromJson<int>(json['workingSets']),
      warmupSets: serializer.fromJson<int>(json['warmupSets']),
      dropSets: serializer.fromJson<int>(json['dropSets']),
      cls: serializer.fromJson<String>(json['cls']),
      incrementKg: serializer.fromJson<double>(json['incrementKg']),
      muscleGroup: serializer.fromJson<String>(json['muscleGroup']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
      iso: serializer.fromJson<bool>(json['iso']),
      startLoad: serializer.fromJson<double?>(json['startLoad']),
      startReps: serializer.fromJson<String?>(json['startReps']),
      inProgram: serializer.fromJson<bool>(json['inProgram']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'day': serializer.toJson<String>(day),
      'position': serializer.toJson<int>(position),
      'workingSets': serializer.toJson<int>(workingSets),
      'warmupSets': serializer.toJson<int>(warmupSets),
      'dropSets': serializer.toJson<int>(dropSets),
      'cls': serializer.toJson<String>(cls),
      'incrementKg': serializer.toJson<double>(incrementKg),
      'muscleGroup': serializer.toJson<String>(muscleGroup),
      'isPrimary': serializer.toJson<bool>(isPrimary),
      'iso': serializer.toJson<bool>(iso),
      'startLoad': serializer.toJson<double?>(startLoad),
      'startReps': serializer.toJson<String?>(startReps),
      'inProgram': serializer.toJson<bool>(inProgram),
    };
  }

  Exercise copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? name,
    String? day,
    int? position,
    int? workingSets,
    int? warmupSets,
    int? dropSets,
    String? cls,
    double? incrementKg,
    String? muscleGroup,
    bool? isPrimary,
    bool? iso,
    Value<double?> startLoad = const Value.absent(),
    Value<String?> startReps = const Value.absent(),
    bool? inProgram,
  }) => Exercise(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    name: name ?? this.name,
    day: day ?? this.day,
    position: position ?? this.position,
    workingSets: workingSets ?? this.workingSets,
    warmupSets: warmupSets ?? this.warmupSets,
    dropSets: dropSets ?? this.dropSets,
    cls: cls ?? this.cls,
    incrementKg: incrementKg ?? this.incrementKg,
    muscleGroup: muscleGroup ?? this.muscleGroup,
    isPrimary: isPrimary ?? this.isPrimary,
    iso: iso ?? this.iso,
    startLoad: startLoad.present ? startLoad.value : this.startLoad,
    startReps: startReps.present ? startReps.value : this.startReps,
    inProgram: inProgram ?? this.inProgram,
  );
  Exercise copyWithCompanion(ExercisesCompanion data) {
    return Exercise(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      day: data.day.present ? data.day.value : this.day,
      position: data.position.present ? data.position.value : this.position,
      workingSets: data.workingSets.present
          ? data.workingSets.value
          : this.workingSets,
      warmupSets: data.warmupSets.present
          ? data.warmupSets.value
          : this.warmupSets,
      dropSets: data.dropSets.present ? data.dropSets.value : this.dropSets,
      cls: data.cls.present ? data.cls.value : this.cls,
      incrementKg: data.incrementKg.present
          ? data.incrementKg.value
          : this.incrementKg,
      muscleGroup: data.muscleGroup.present
          ? data.muscleGroup.value
          : this.muscleGroup,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
      iso: data.iso.present ? data.iso.value : this.iso,
      startLoad: data.startLoad.present ? data.startLoad.value : this.startLoad,
      startReps: data.startReps.present ? data.startReps.value : this.startReps,
      inProgram: data.inProgram.present ? data.inProgram.value : this.inProgram,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercise(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('day: $day, ')
          ..write('position: $position, ')
          ..write('workingSets: $workingSets, ')
          ..write('warmupSets: $warmupSets, ')
          ..write('dropSets: $dropSets, ')
          ..write('cls: $cls, ')
          ..write('incrementKg: $incrementKg, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('iso: $iso, ')
          ..write('startLoad: $startLoad, ')
          ..write('startReps: $startReps, ')
          ..write('inProgram: $inProgram')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    name,
    day,
    position,
    workingSets,
    warmupSets,
    dropSets,
    cls,
    incrementKg,
    muscleGroup,
    isPrimary,
    iso,
    startLoad,
    startReps,
    inProgram,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercise &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.name == this.name &&
          other.day == this.day &&
          other.position == this.position &&
          other.workingSets == this.workingSets &&
          other.warmupSets == this.warmupSets &&
          other.dropSets == this.dropSets &&
          other.cls == this.cls &&
          other.incrementKg == this.incrementKg &&
          other.muscleGroup == this.muscleGroup &&
          other.isPrimary == this.isPrimary &&
          other.iso == this.iso &&
          other.startLoad == this.startLoad &&
          other.startReps == this.startReps &&
          other.inProgram == this.inProgram);
}

class ExercisesCompanion extends UpdateCompanion<Exercise> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> name;
  final Value<String> day;
  final Value<int> position;
  final Value<int> workingSets;
  final Value<int> warmupSets;
  final Value<int> dropSets;
  final Value<String> cls;
  final Value<double> incrementKg;
  final Value<String> muscleGroup;
  final Value<bool> isPrimary;
  final Value<bool> iso;
  final Value<double?> startLoad;
  final Value<String?> startReps;
  final Value<bool> inProgram;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.day = const Value.absent(),
    this.position = const Value.absent(),
    this.workingSets = const Value.absent(),
    this.warmupSets = const Value.absent(),
    this.dropSets = const Value.absent(),
    this.cls = const Value.absent(),
    this.incrementKg = const Value.absent(),
    this.muscleGroup = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.iso = const Value.absent(),
    this.startLoad = const Value.absent(),
    this.startReps = const Value.absent(),
    this.inProgram = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String name,
    required String day,
    required int position,
    required int workingSets,
    this.warmupSets = const Value.absent(),
    this.dropSets = const Value.absent(),
    required String cls,
    required double incrementKg,
    required String muscleGroup,
    required bool isPrimary,
    required bool iso,
    this.startLoad = const Value.absent(),
    this.startReps = const Value.absent(),
    this.inProgram = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       name = Value(name),
       day = Value(day),
       position = Value(position),
       workingSets = Value(workingSets),
       cls = Value(cls),
       incrementKg = Value(incrementKg),
       muscleGroup = Value(muscleGroup),
       isPrimary = Value(isPrimary),
       iso = Value(iso);
  static Insertable<Exercise> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? day,
    Expression<int>? position,
    Expression<int>? workingSets,
    Expression<int>? warmupSets,
    Expression<int>? dropSets,
    Expression<String>? cls,
    Expression<double>? incrementKg,
    Expression<String>? muscleGroup,
    Expression<bool>? isPrimary,
    Expression<bool>? iso,
    Expression<double>? startLoad,
    Expression<String>? startReps,
    Expression<bool>? inProgram,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (day != null) 'day': day,
      if (position != null) 'position': position,
      if (workingSets != null) 'working_sets': workingSets,
      if (warmupSets != null) 'warmup_sets': warmupSets,
      if (dropSets != null) 'drop_sets': dropSets,
      if (cls != null) 'cls': cls,
      if (incrementKg != null) 'increment_kg': incrementKg,
      if (muscleGroup != null) 'muscle_group': muscleGroup,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (iso != null) 'iso': iso,
      if (startLoad != null) 'start_load': startLoad,
      if (startReps != null) 'start_reps': startReps,
      if (inProgram != null) 'in_program': inProgram,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? name,
    Value<String>? day,
    Value<int>? position,
    Value<int>? workingSets,
    Value<int>? warmupSets,
    Value<int>? dropSets,
    Value<String>? cls,
    Value<double>? incrementKg,
    Value<String>? muscleGroup,
    Value<bool>? isPrimary,
    Value<bool>? iso,
    Value<double?>? startLoad,
    Value<String?>? startReps,
    Value<bool>? inProgram,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      name: name ?? this.name,
      day: day ?? this.day,
      position: position ?? this.position,
      workingSets: workingSets ?? this.workingSets,
      warmupSets: warmupSets ?? this.warmupSets,
      dropSets: dropSets ?? this.dropSets,
      cls: cls ?? this.cls,
      incrementKg: incrementKg ?? this.incrementKg,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      isPrimary: isPrimary ?? this.isPrimary,
      iso: iso ?? this.iso,
      startLoad: startLoad ?? this.startLoad,
      startReps: startReps ?? this.startReps,
      inProgram: inProgram ?? this.inProgram,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (workingSets.present) {
      map['working_sets'] = Variable<int>(workingSets.value);
    }
    if (warmupSets.present) {
      map['warmup_sets'] = Variable<int>(warmupSets.value);
    }
    if (dropSets.present) {
      map['drop_sets'] = Variable<int>(dropSets.value);
    }
    if (cls.present) {
      map['cls'] = Variable<String>(cls.value);
    }
    if (incrementKg.present) {
      map['increment_kg'] = Variable<double>(incrementKg.value);
    }
    if (muscleGroup.present) {
      map['muscle_group'] = Variable<String>(muscleGroup.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (iso.present) {
      map['iso'] = Variable<bool>(iso.value);
    }
    if (startLoad.present) {
      map['start_load'] = Variable<double>(startLoad.value);
    }
    if (startReps.present) {
      map['start_reps'] = Variable<String>(startReps.value);
    }
    if (inProgram.present) {
      map['in_program'] = Variable<bool>(inProgram.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('day: $day, ')
          ..write('position: $position, ')
          ..write('workingSets: $workingSets, ')
          ..write('warmupSets: $warmupSets, ')
          ..write('dropSets: $dropSets, ')
          ..write('cls: $cls, ')
          ..write('incrementKg: $incrementKg, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('iso: $iso, ')
          ..write('startLoad: $startLoad, ')
          ..write('startReps: $startReps, ')
          ..write('inProgram: $inProgram, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedDayMeta = const VerificationMeta(
    'plannedDay',
  );
  @override
  late final GeneratedColumn<String> plannedDay = GeneratedColumn<String>(
    'planned_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endedAutoMeta = const VerificationMeta(
    'endedAuto',
  );
  @override
  late final GeneratedColumn<bool> endedAuto = GeneratedColumn<bool>(
    'ended_auto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ended_auto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _gymMeta = const VerificationMeta('gym');
  @override
  late final GeneratedColumn<String> gym = GeneratedColumn<String>(
    'gym',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMealMeta = const VerificationMeta(
    'lastMeal',
  );
  @override
  late final GeneratedColumn<String> lastMeal = GeneratedColumn<String>(
    'last_meal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMealSizeMeta = const VerificationMeta(
    'lastMealSize',
  );
  @override
  late final GeneratedColumn<String> lastMealSize = GeneratedColumn<String>(
    'last_meal_size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionRpeMeta = const VerificationMeta(
    'sessionRpe',
  );
  @override
  late final GeneratedColumn<int> sessionRpe = GeneratedColumn<int>(
    'session_rpe',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeloadMeta = const VerificationMeta(
    'isDeload',
  );
  @override
  late final GeneratedColumn<bool> isDeload = GeneratedColumn<bool>(
    'is_deload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _algorithmVersionMeta = const VerificationMeta(
    'algorithmVersion',
  );
  @override
  late final GeneratedColumn<String> algorithmVersion = GeneratedColumn<String>(
    'algorithm_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _triggerMeta = const VerificationMeta(
    'trigger',
  );
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
    'trigger',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    plannedDay,
    startedAt,
    endedAt,
    endedAuto,
    gym,
    lastMeal,
    lastMealSize,
    sessionRpe,
    isDeload,
    algorithmVersion,
    mode,
    trigger,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('planned_day')) {
      context.handle(
        _plannedDayMeta,
        plannedDay.isAcceptableOrUnknown(data['planned_day']!, _plannedDayMeta),
      );
    } else if (isInserting) {
      context.missing(_plannedDayMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('ended_auto')) {
      context.handle(
        _endedAutoMeta,
        endedAuto.isAcceptableOrUnknown(data['ended_auto']!, _endedAutoMeta),
      );
    }
    if (data.containsKey('gym')) {
      context.handle(
        _gymMeta,
        gym.isAcceptableOrUnknown(data['gym']!, _gymMeta),
      );
    }
    if (data.containsKey('last_meal')) {
      context.handle(
        _lastMealMeta,
        lastMeal.isAcceptableOrUnknown(data['last_meal']!, _lastMealMeta),
      );
    }
    if (data.containsKey('last_meal_size')) {
      context.handle(
        _lastMealSizeMeta,
        lastMealSize.isAcceptableOrUnknown(
          data['last_meal_size']!,
          _lastMealSizeMeta,
        ),
      );
    }
    if (data.containsKey('session_rpe')) {
      context.handle(
        _sessionRpeMeta,
        sessionRpe.isAcceptableOrUnknown(data['session_rpe']!, _sessionRpeMeta),
      );
    }
    if (data.containsKey('is_deload')) {
      context.handle(
        _isDeloadMeta,
        isDeload.isAcceptableOrUnknown(data['is_deload']!, _isDeloadMeta),
      );
    }
    if (data.containsKey('algorithm_version')) {
      context.handle(
        _algorithmVersionMeta,
        algorithmVersion.isAcceptableOrUnknown(
          data['algorithm_version']!,
          _algorithmVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_algorithmVersionMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('trigger')) {
      context.handle(
        _triggerMeta,
        trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta),
      );
    } else if (isInserting) {
      context.missing(_triggerMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      plannedDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_day'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      endedAuto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ended_auto'],
      )!,
      gym: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gym'],
      ),
      lastMeal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_meal'],
      ),
      lastMealSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_meal_size'],
      ),
      sessionRpe: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_rpe'],
      ),
      isDeload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deload'],
      )!,
      algorithmVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}algorithm_version'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      trigger: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String plannedDay;
  final DateTime startedAt;
  final DateTime? endedAt;
  final bool endedAuto;
  final String? gym;

  /// fasted, <1h, 1-2h, 2-3h, 3h+
  final String? lastMeal;

  /// snack, meal
  final String? lastMealSize;
  final int? sessionRpe;
  final bool isDeload;
  final String algorithmVersion;
  final String mode;
  final String trigger;
  const Session({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.plannedDay,
    required this.startedAt,
    this.endedAt,
    required this.endedAuto,
    this.gym,
    this.lastMeal,
    this.lastMealSize,
    this.sessionRpe,
    required this.isDeload,
    required this.algorithmVersion,
    required this.mode,
    required this.trigger,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['planned_day'] = Variable<String>(plannedDay);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['ended_auto'] = Variable<bool>(endedAuto);
    if (!nullToAbsent || gym != null) {
      map['gym'] = Variable<String>(gym);
    }
    if (!nullToAbsent || lastMeal != null) {
      map['last_meal'] = Variable<String>(lastMeal);
    }
    if (!nullToAbsent || lastMealSize != null) {
      map['last_meal_size'] = Variable<String>(lastMealSize);
    }
    if (!nullToAbsent || sessionRpe != null) {
      map['session_rpe'] = Variable<int>(sessionRpe);
    }
    map['is_deload'] = Variable<bool>(isDeload);
    map['algorithm_version'] = Variable<String>(algorithmVersion);
    map['mode'] = Variable<String>(mode);
    map['trigger'] = Variable<String>(trigger);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      plannedDay: Value(plannedDay),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      endedAuto: Value(endedAuto),
      gym: gym == null && nullToAbsent ? const Value.absent() : Value(gym),
      lastMeal: lastMeal == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMeal),
      lastMealSize: lastMealSize == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMealSize),
      sessionRpe: sessionRpe == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionRpe),
      isDeload: Value(isDeload),
      algorithmVersion: Value(algorithmVersion),
      mode: Value(mode),
      trigger: Value(trigger),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      plannedDay: serializer.fromJson<String>(json['plannedDay']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      endedAuto: serializer.fromJson<bool>(json['endedAuto']),
      gym: serializer.fromJson<String?>(json['gym']),
      lastMeal: serializer.fromJson<String?>(json['lastMeal']),
      lastMealSize: serializer.fromJson<String?>(json['lastMealSize']),
      sessionRpe: serializer.fromJson<int?>(json['sessionRpe']),
      isDeload: serializer.fromJson<bool>(json['isDeload']),
      algorithmVersion: serializer.fromJson<String>(json['algorithmVersion']),
      mode: serializer.fromJson<String>(json['mode']),
      trigger: serializer.fromJson<String>(json['trigger']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'plannedDay': serializer.toJson<String>(plannedDay),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'endedAuto': serializer.toJson<bool>(endedAuto),
      'gym': serializer.toJson<String?>(gym),
      'lastMeal': serializer.toJson<String?>(lastMeal),
      'lastMealSize': serializer.toJson<String?>(lastMealSize),
      'sessionRpe': serializer.toJson<int?>(sessionRpe),
      'isDeload': serializer.toJson<bool>(isDeload),
      'algorithmVersion': serializer.toJson<String>(algorithmVersion),
      'mode': serializer.toJson<String>(mode),
      'trigger': serializer.toJson<String>(trigger),
    };
  }

  Session copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? plannedDay,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    bool? endedAuto,
    Value<String?> gym = const Value.absent(),
    Value<String?> lastMeal = const Value.absent(),
    Value<String?> lastMealSize = const Value.absent(),
    Value<int?> sessionRpe = const Value.absent(),
    bool? isDeload,
    String? algorithmVersion,
    String? mode,
    String? trigger,
  }) => Session(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    plannedDay: plannedDay ?? this.plannedDay,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    endedAuto: endedAuto ?? this.endedAuto,
    gym: gym.present ? gym.value : this.gym,
    lastMeal: lastMeal.present ? lastMeal.value : this.lastMeal,
    lastMealSize: lastMealSize.present ? lastMealSize.value : this.lastMealSize,
    sessionRpe: sessionRpe.present ? sessionRpe.value : this.sessionRpe,
    isDeload: isDeload ?? this.isDeload,
    algorithmVersion: algorithmVersion ?? this.algorithmVersion,
    mode: mode ?? this.mode,
    trigger: trigger ?? this.trigger,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      plannedDay: data.plannedDay.present
          ? data.plannedDay.value
          : this.plannedDay,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      endedAuto: data.endedAuto.present ? data.endedAuto.value : this.endedAuto,
      gym: data.gym.present ? data.gym.value : this.gym,
      lastMeal: data.lastMeal.present ? data.lastMeal.value : this.lastMeal,
      lastMealSize: data.lastMealSize.present
          ? data.lastMealSize.value
          : this.lastMealSize,
      sessionRpe: data.sessionRpe.present
          ? data.sessionRpe.value
          : this.sessionRpe,
      isDeload: data.isDeload.present ? data.isDeload.value : this.isDeload,
      algorithmVersion: data.algorithmVersion.present
          ? data.algorithmVersion.value
          : this.algorithmVersion,
      mode: data.mode.present ? data.mode.value : this.mode,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('plannedDay: $plannedDay, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('endedAuto: $endedAuto, ')
          ..write('gym: $gym, ')
          ..write('lastMeal: $lastMeal, ')
          ..write('lastMealSize: $lastMealSize, ')
          ..write('sessionRpe: $sessionRpe, ')
          ..write('isDeload: $isDeload, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('mode: $mode, ')
          ..write('trigger: $trigger')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    plannedDay,
    startedAt,
    endedAt,
    endedAuto,
    gym,
    lastMeal,
    lastMealSize,
    sessionRpe,
    isDeload,
    algorithmVersion,
    mode,
    trigger,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.plannedDay == this.plannedDay &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.endedAuto == this.endedAuto &&
          other.gym == this.gym &&
          other.lastMeal == this.lastMeal &&
          other.lastMealSize == this.lastMealSize &&
          other.sessionRpe == this.sessionRpe &&
          other.isDeload == this.isDeload &&
          other.algorithmVersion == this.algorithmVersion &&
          other.mode == this.mode &&
          other.trigger == this.trigger);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> plannedDay;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<bool> endedAuto;
  final Value<String?> gym;
  final Value<String?> lastMeal;
  final Value<String?> lastMealSize;
  final Value<int?> sessionRpe;
  final Value<bool> isDeload;
  final Value<String> algorithmVersion;
  final Value<String> mode;
  final Value<String> trigger;
  final Value<int> rowid;
  const SessionsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.plannedDay = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.endedAuto = const Value.absent(),
    this.gym = const Value.absent(),
    this.lastMeal = const Value.absent(),
    this.lastMealSize = const Value.absent(),
    this.sessionRpe = const Value.absent(),
    this.isDeload = const Value.absent(),
    this.algorithmVersion = const Value.absent(),
    this.mode = const Value.absent(),
    this.trigger = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String plannedDay,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.endedAuto = const Value.absent(),
    this.gym = const Value.absent(),
    this.lastMeal = const Value.absent(),
    this.lastMealSize = const Value.absent(),
    this.sessionRpe = const Value.absent(),
    this.isDeload = const Value.absent(),
    required String algorithmVersion,
    required String mode,
    required String trigger,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       plannedDay = Value(plannedDay),
       startedAt = Value(startedAt),
       algorithmVersion = Value(algorithmVersion),
       mode = Value(mode),
       trigger = Value(trigger);
  static Insertable<Session> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? plannedDay,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<bool>? endedAuto,
    Expression<String>? gym,
    Expression<String>? lastMeal,
    Expression<String>? lastMealSize,
    Expression<int>? sessionRpe,
    Expression<bool>? isDeload,
    Expression<String>? algorithmVersion,
    Expression<String>? mode,
    Expression<String>? trigger,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (plannedDay != null) 'planned_day': plannedDay,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (endedAuto != null) 'ended_auto': endedAuto,
      if (gym != null) 'gym': gym,
      if (lastMeal != null) 'last_meal': lastMeal,
      if (lastMealSize != null) 'last_meal_size': lastMealSize,
      if (sessionRpe != null) 'session_rpe': sessionRpe,
      if (isDeload != null) 'is_deload': isDeload,
      if (algorithmVersion != null) 'algorithm_version': algorithmVersion,
      if (mode != null) 'mode': mode,
      if (trigger != null) 'trigger': trigger,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? plannedDay,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<bool>? endedAuto,
    Value<String?>? gym,
    Value<String?>? lastMeal,
    Value<String?>? lastMealSize,
    Value<int?>? sessionRpe,
    Value<bool>? isDeload,
    Value<String>? algorithmVersion,
    Value<String>? mode,
    Value<String>? trigger,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      plannedDay: plannedDay ?? this.plannedDay,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      endedAuto: endedAuto ?? this.endedAuto,
      gym: gym ?? this.gym,
      lastMeal: lastMeal ?? this.lastMeal,
      lastMealSize: lastMealSize ?? this.lastMealSize,
      sessionRpe: sessionRpe ?? this.sessionRpe,
      isDeload: isDeload ?? this.isDeload,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      mode: mode ?? this.mode,
      trigger: trigger ?? this.trigger,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plannedDay.present) {
      map['planned_day'] = Variable<String>(plannedDay.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (endedAuto.present) {
      map['ended_auto'] = Variable<bool>(endedAuto.value);
    }
    if (gym.present) {
      map['gym'] = Variable<String>(gym.value);
    }
    if (lastMeal.present) {
      map['last_meal'] = Variable<String>(lastMeal.value);
    }
    if (lastMealSize.present) {
      map['last_meal_size'] = Variable<String>(lastMealSize.value);
    }
    if (sessionRpe.present) {
      map['session_rpe'] = Variable<int>(sessionRpe.value);
    }
    if (isDeload.present) {
      map['is_deload'] = Variable<bool>(isDeload.value);
    }
    if (algorithmVersion.present) {
      map['algorithm_version'] = Variable<String>(algorithmVersion.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('plannedDay: $plannedDay, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('endedAuto: $endedAuto, ')
          ..write('gym: $gym, ')
          ..write('lastMeal: $lastMeal, ')
          ..write('lastMealSize: $lastMealSize, ')
          ..write('sessionRpe: $sessionRpe, ')
          ..write('isDeload: $isDeload, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('mode: $mode, ')
          ..write('trigger: $trigger, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SetLogsTable extends SetLogs with TableInfo<$SetLogsTable, SetLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _setIndexMeta = const VerificationMeta(
    'setIndex',
  );
  @override
  late final GeneratedColumn<int> setIndex = GeneratedColumn<int>(
    'set_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setTypeMeta = const VerificationMeta(
    'setType',
  );
  @override
  late final GeneratedColumn<String> setType = GeneratedColumn<String>(
    'set_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('both'),
  );
  static const VerificationMeta _loadKgMeta = const VerificationMeta('loadKg');
  @override
  late final GeneratedColumn<double> loadKg = GeneratedColumn<double>(
    'load_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bwUsedKgMeta = const VerificationMeta(
    'bwUsedKg',
  );
  @override
  late final GeneratedColumn<double> bwUsedKg = GeneratedColumn<double>(
    'bw_used_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rirMeta = const VerificationMeta('rir');
  @override
  late final GeneratedColumn<int> rir = GeneratedColumn<int>(
    'rir',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSMeta = const VerificationMeta(
    'durationS',
  );
  @override
  late final GeneratedColumn<int> durationS = GeneratedColumn<int>(
    'duration_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLoadKgMeta = const VerificationMeta(
    'targetLoadKg',
  );
  @override
  late final GeneratedColumn<double> targetLoadKg = GeneratedColumn<double>(
    'target_load_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetRepsMeta = const VerificationMeta(
    'targetReps',
  );
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
    'target_reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetTimeSMeta = const VerificationMeta(
    'targetTimeS',
  );
  @override
  late final GeneratedColumn<int> targetTimeS = GeneratedColumn<int>(
    'target_time_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _painMeta = const VerificationMeta('pain');
  @override
  late final GeneratedColumn<int> pain = GeneratedColumn<int>(
    'pain',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _painLocationMeta = const VerificationMeta(
    'painLocation',
  );
  @override
  late final GeneratedColumn<String> painLocation = GeneratedColumn<String>(
    'pain_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    exerciseId,
    setIndex,
    setType,
    side,
    loadKg,
    bwUsedKg,
    reps,
    rir,
    durationS,
    completedAt,
    targetLoadKg,
    targetReps,
    targetTimeS,
    pain,
    painLocation,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'set_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('set_index')) {
      context.handle(
        _setIndexMeta,
        setIndex.isAcceptableOrUnknown(data['set_index']!, _setIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_setIndexMeta);
    }
    if (data.containsKey('set_type')) {
      context.handle(
        _setTypeMeta,
        setType.isAcceptableOrUnknown(data['set_type']!, _setTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_setTypeMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    }
    if (data.containsKey('load_kg')) {
      context.handle(
        _loadKgMeta,
        loadKg.isAcceptableOrUnknown(data['load_kg']!, _loadKgMeta),
      );
    } else if (isInserting) {
      context.missing(_loadKgMeta);
    }
    if (data.containsKey('bw_used_kg')) {
      context.handle(
        _bwUsedKgMeta,
        bwUsedKg.isAcceptableOrUnknown(data['bw_used_kg']!, _bwUsedKgMeta),
      );
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('rir')) {
      context.handle(
        _rirMeta,
        rir.isAcceptableOrUnknown(data['rir']!, _rirMeta),
      );
    }
    if (data.containsKey('duration_s')) {
      context.handle(
        _durationSMeta,
        durationS.isAcceptableOrUnknown(data['duration_s']!, _durationSMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    if (data.containsKey('target_load_kg')) {
      context.handle(
        _targetLoadKgMeta,
        targetLoadKg.isAcceptableOrUnknown(
          data['target_load_kg']!,
          _targetLoadKgMeta,
        ),
      );
    }
    if (data.containsKey('target_reps')) {
      context.handle(
        _targetRepsMeta,
        targetReps.isAcceptableOrUnknown(data['target_reps']!, _targetRepsMeta),
      );
    }
    if (data.containsKey('target_time_s')) {
      context.handle(
        _targetTimeSMeta,
        targetTimeS.isAcceptableOrUnknown(
          data['target_time_s']!,
          _targetTimeSMeta,
        ),
      );
    }
    if (data.containsKey('pain')) {
      context.handle(
        _painMeta,
        pain.isAcceptableOrUnknown(data['pain']!, _painMeta),
      );
    }
    if (data.containsKey('pain_location')) {
      context.handle(
        _painLocationMeta,
        painLocation.isAcceptableOrUnknown(
          data['pain_location']!,
          _painLocationMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetLog(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      setIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_index'],
      )!,
      setType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_type'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      )!,
      loadKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}load_kg'],
      )!,
      bwUsedKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bw_used_kg'],
      ),
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      ),
      rir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rir'],
      ),
      durationS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_s'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      targetLoadKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_load_kg'],
      ),
      targetReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_reps'],
      ),
      targetTimeS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_time_s'],
      ),
      pain: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pain'],
      ),
      painLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pain_location'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $SetLogsTable createAlias(String alias) {
    return $SetLogsTable(attachedDatabase, alias);
  }
}

class SetLog extends DataClass implements Insertable<SetLog> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String sessionId;
  final String exerciseId;
  final int setIndex;

  /// warmup, working, drop, amrap
  final String setType;

  /// both, left, right
  final String side;

  /// Per dumbbell / per hand / added load (class B, may be negative).
  final double loadKg;
  final double? bwUsedKg;
  final int? reps;
  final int? rir;
  final int? durationS;
  final DateTime completedAt;
  final double? targetLoadKg;
  final int? targetReps;
  final int? targetTimeS;
  final int? pain;

  /// shoulder, elbow, wrist, lower_back, knee, hip, other
  final String? painLocation;
  final String? note;
  const SetLog({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.setIndex,
    required this.setType,
    required this.side,
    required this.loadKg,
    this.bwUsedKg,
    this.reps,
    this.rir,
    this.durationS,
    required this.completedAt,
    this.targetLoadKg,
    this.targetReps,
    this.targetTimeS,
    this.pain,
    this.painLocation,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['set_index'] = Variable<int>(setIndex);
    map['set_type'] = Variable<String>(setType);
    map['side'] = Variable<String>(side);
    map['load_kg'] = Variable<double>(loadKg);
    if (!nullToAbsent || bwUsedKg != null) {
      map['bw_used_kg'] = Variable<double>(bwUsedKg);
    }
    if (!nullToAbsent || reps != null) {
      map['reps'] = Variable<int>(reps);
    }
    if (!nullToAbsent || rir != null) {
      map['rir'] = Variable<int>(rir);
    }
    if (!nullToAbsent || durationS != null) {
      map['duration_s'] = Variable<int>(durationS);
    }
    map['completed_at'] = Variable<DateTime>(completedAt);
    if (!nullToAbsent || targetLoadKg != null) {
      map['target_load_kg'] = Variable<double>(targetLoadKg);
    }
    if (!nullToAbsent || targetReps != null) {
      map['target_reps'] = Variable<int>(targetReps);
    }
    if (!nullToAbsent || targetTimeS != null) {
      map['target_time_s'] = Variable<int>(targetTimeS);
    }
    if (!nullToAbsent || pain != null) {
      map['pain'] = Variable<int>(pain);
    }
    if (!nullToAbsent || painLocation != null) {
      map['pain_location'] = Variable<String>(painLocation);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  SetLogsCompanion toCompanion(bool nullToAbsent) {
    return SetLogsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      setIndex: Value(setIndex),
      setType: Value(setType),
      side: Value(side),
      loadKg: Value(loadKg),
      bwUsedKg: bwUsedKg == null && nullToAbsent
          ? const Value.absent()
          : Value(bwUsedKg),
      reps: reps == null && nullToAbsent ? const Value.absent() : Value(reps),
      rir: rir == null && nullToAbsent ? const Value.absent() : Value(rir),
      durationS: durationS == null && nullToAbsent
          ? const Value.absent()
          : Value(durationS),
      completedAt: Value(completedAt),
      targetLoadKg: targetLoadKg == null && nullToAbsent
          ? const Value.absent()
          : Value(targetLoadKg),
      targetReps: targetReps == null && nullToAbsent
          ? const Value.absent()
          : Value(targetReps),
      targetTimeS: targetTimeS == null && nullToAbsent
          ? const Value.absent()
          : Value(targetTimeS),
      pain: pain == null && nullToAbsent ? const Value.absent() : Value(pain),
      painLocation: painLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(painLocation),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory SetLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetLog(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      setIndex: serializer.fromJson<int>(json['setIndex']),
      setType: serializer.fromJson<String>(json['setType']),
      side: serializer.fromJson<String>(json['side']),
      loadKg: serializer.fromJson<double>(json['loadKg']),
      bwUsedKg: serializer.fromJson<double?>(json['bwUsedKg']),
      reps: serializer.fromJson<int?>(json['reps']),
      rir: serializer.fromJson<int?>(json['rir']),
      durationS: serializer.fromJson<int?>(json['durationS']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      targetLoadKg: serializer.fromJson<double?>(json['targetLoadKg']),
      targetReps: serializer.fromJson<int?>(json['targetReps']),
      targetTimeS: serializer.fromJson<int?>(json['targetTimeS']),
      pain: serializer.fromJson<int?>(json['pain']),
      painLocation: serializer.fromJson<String?>(json['painLocation']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'setIndex': serializer.toJson<int>(setIndex),
      'setType': serializer.toJson<String>(setType),
      'side': serializer.toJson<String>(side),
      'loadKg': serializer.toJson<double>(loadKg),
      'bwUsedKg': serializer.toJson<double?>(bwUsedKg),
      'reps': serializer.toJson<int?>(reps),
      'rir': serializer.toJson<int?>(rir),
      'durationS': serializer.toJson<int?>(durationS),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'targetLoadKg': serializer.toJson<double?>(targetLoadKg),
      'targetReps': serializer.toJson<int?>(targetReps),
      'targetTimeS': serializer.toJson<int?>(targetTimeS),
      'pain': serializer.toJson<int?>(pain),
      'painLocation': serializer.toJson<String?>(painLocation),
      'note': serializer.toJson<String?>(note),
    };
  }

  SetLog copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? sessionId,
    String? exerciseId,
    int? setIndex,
    String? setType,
    String? side,
    double? loadKg,
    Value<double?> bwUsedKg = const Value.absent(),
    Value<int?> reps = const Value.absent(),
    Value<int?> rir = const Value.absent(),
    Value<int?> durationS = const Value.absent(),
    DateTime? completedAt,
    Value<double?> targetLoadKg = const Value.absent(),
    Value<int?> targetReps = const Value.absent(),
    Value<int?> targetTimeS = const Value.absent(),
    Value<int?> pain = const Value.absent(),
    Value<String?> painLocation = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => SetLog(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    setIndex: setIndex ?? this.setIndex,
    setType: setType ?? this.setType,
    side: side ?? this.side,
    loadKg: loadKg ?? this.loadKg,
    bwUsedKg: bwUsedKg.present ? bwUsedKg.value : this.bwUsedKg,
    reps: reps.present ? reps.value : this.reps,
    rir: rir.present ? rir.value : this.rir,
    durationS: durationS.present ? durationS.value : this.durationS,
    completedAt: completedAt ?? this.completedAt,
    targetLoadKg: targetLoadKg.present ? targetLoadKg.value : this.targetLoadKg,
    targetReps: targetReps.present ? targetReps.value : this.targetReps,
    targetTimeS: targetTimeS.present ? targetTimeS.value : this.targetTimeS,
    pain: pain.present ? pain.value : this.pain,
    painLocation: painLocation.present ? painLocation.value : this.painLocation,
    note: note.present ? note.value : this.note,
  );
  SetLog copyWithCompanion(SetLogsCompanion data) {
    return SetLog(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      setIndex: data.setIndex.present ? data.setIndex.value : this.setIndex,
      setType: data.setType.present ? data.setType.value : this.setType,
      side: data.side.present ? data.side.value : this.side,
      loadKg: data.loadKg.present ? data.loadKg.value : this.loadKg,
      bwUsedKg: data.bwUsedKg.present ? data.bwUsedKg.value : this.bwUsedKg,
      reps: data.reps.present ? data.reps.value : this.reps,
      rir: data.rir.present ? data.rir.value : this.rir,
      durationS: data.durationS.present ? data.durationS.value : this.durationS,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      targetLoadKg: data.targetLoadKg.present
          ? data.targetLoadKg.value
          : this.targetLoadKg,
      targetReps: data.targetReps.present
          ? data.targetReps.value
          : this.targetReps,
      targetTimeS: data.targetTimeS.present
          ? data.targetTimeS.value
          : this.targetTimeS,
      pain: data.pain.present ? data.pain.value : this.pain,
      painLocation: data.painLocation.present
          ? data.painLocation.value
          : this.painLocation,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetLog(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('setType: $setType, ')
          ..write('side: $side, ')
          ..write('loadKg: $loadKg, ')
          ..write('bwUsedKg: $bwUsedKg, ')
          ..write('reps: $reps, ')
          ..write('rir: $rir, ')
          ..write('durationS: $durationS, ')
          ..write('completedAt: $completedAt, ')
          ..write('targetLoadKg: $targetLoadKg, ')
          ..write('targetReps: $targetReps, ')
          ..write('targetTimeS: $targetTimeS, ')
          ..write('pain: $pain, ')
          ..write('painLocation: $painLocation, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    exerciseId,
    setIndex,
    setType,
    side,
    loadKg,
    bwUsedKg,
    reps,
    rir,
    durationS,
    completedAt,
    targetLoadKg,
    targetReps,
    targetTimeS,
    pain,
    painLocation,
    note,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetLog &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.setIndex == this.setIndex &&
          other.setType == this.setType &&
          other.side == this.side &&
          other.loadKg == this.loadKg &&
          other.bwUsedKg == this.bwUsedKg &&
          other.reps == this.reps &&
          other.rir == this.rir &&
          other.durationS == this.durationS &&
          other.completedAt == this.completedAt &&
          other.targetLoadKg == this.targetLoadKg &&
          other.targetReps == this.targetReps &&
          other.targetTimeS == this.targetTimeS &&
          other.pain == this.pain &&
          other.painLocation == this.painLocation &&
          other.note == this.note);
}

class SetLogsCompanion extends UpdateCompanion<SetLog> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<int> setIndex;
  final Value<String> setType;
  final Value<String> side;
  final Value<double> loadKg;
  final Value<double?> bwUsedKg;
  final Value<int?> reps;
  final Value<int?> rir;
  final Value<int?> durationS;
  final Value<DateTime> completedAt;
  final Value<double?> targetLoadKg;
  final Value<int?> targetReps;
  final Value<int?> targetTimeS;
  final Value<int?> pain;
  final Value<String?> painLocation;
  final Value<String?> note;
  final Value<int> rowid;
  const SetLogsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.setIndex = const Value.absent(),
    this.setType = const Value.absent(),
    this.side = const Value.absent(),
    this.loadKg = const Value.absent(),
    this.bwUsedKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.rir = const Value.absent(),
    this.durationS = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.targetLoadKg = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.targetTimeS = const Value.absent(),
    this.pain = const Value.absent(),
    this.painLocation = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetLogsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String sessionId,
    required String exerciseId,
    required int setIndex,
    required String setType,
    this.side = const Value.absent(),
    required double loadKg,
    this.bwUsedKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.rir = const Value.absent(),
    this.durationS = const Value.absent(),
    required DateTime completedAt,
    this.targetLoadKg = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.targetTimeS = const Value.absent(),
    this.pain = const Value.absent(),
    this.painLocation = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       setIndex = Value(setIndex),
       setType = Value(setType),
       loadKg = Value(loadKg),
       completedAt = Value(completedAt);
  static Insertable<SetLog> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<int>? setIndex,
    Expression<String>? setType,
    Expression<String>? side,
    Expression<double>? loadKg,
    Expression<double>? bwUsedKg,
    Expression<int>? reps,
    Expression<int>? rir,
    Expression<int>? durationS,
    Expression<DateTime>? completedAt,
    Expression<double>? targetLoadKg,
    Expression<int>? targetReps,
    Expression<int>? targetTimeS,
    Expression<int>? pain,
    Expression<String>? painLocation,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (setIndex != null) 'set_index': setIndex,
      if (setType != null) 'set_type': setType,
      if (side != null) 'side': side,
      if (loadKg != null) 'load_kg': loadKg,
      if (bwUsedKg != null) 'bw_used_kg': bwUsedKg,
      if (reps != null) 'reps': reps,
      if (rir != null) 'rir': rir,
      if (durationS != null) 'duration_s': durationS,
      if (completedAt != null) 'completed_at': completedAt,
      if (targetLoadKg != null) 'target_load_kg': targetLoadKg,
      if (targetReps != null) 'target_reps': targetReps,
      if (targetTimeS != null) 'target_time_s': targetTimeS,
      if (pain != null) 'pain': pain,
      if (painLocation != null) 'pain_location': painLocation,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetLogsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<int>? setIndex,
    Value<String>? setType,
    Value<String>? side,
    Value<double>? loadKg,
    Value<double?>? bwUsedKg,
    Value<int?>? reps,
    Value<int?>? rir,
    Value<int?>? durationS,
    Value<DateTime>? completedAt,
    Value<double?>? targetLoadKg,
    Value<int?>? targetReps,
    Value<int?>? targetTimeS,
    Value<int?>? pain,
    Value<String?>? painLocation,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return SetLogsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      setIndex: setIndex ?? this.setIndex,
      setType: setType ?? this.setType,
      side: side ?? this.side,
      loadKg: loadKg ?? this.loadKg,
      bwUsedKg: bwUsedKg ?? this.bwUsedKg,
      reps: reps ?? this.reps,
      rir: rir ?? this.rir,
      durationS: durationS ?? this.durationS,
      completedAt: completedAt ?? this.completedAt,
      targetLoadKg: targetLoadKg ?? this.targetLoadKg,
      targetReps: targetReps ?? this.targetReps,
      targetTimeS: targetTimeS ?? this.targetTimeS,
      pain: pain ?? this.pain,
      painLocation: painLocation ?? this.painLocation,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (setIndex.present) {
      map['set_index'] = Variable<int>(setIndex.value);
    }
    if (setType.present) {
      map['set_type'] = Variable<String>(setType.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (loadKg.present) {
      map['load_kg'] = Variable<double>(loadKg.value);
    }
    if (bwUsedKg.present) {
      map['bw_used_kg'] = Variable<double>(bwUsedKg.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (rir.present) {
      map['rir'] = Variable<int>(rir.value);
    }
    if (durationS.present) {
      map['duration_s'] = Variable<int>(durationS.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (targetLoadKg.present) {
      map['target_load_kg'] = Variable<double>(targetLoadKg.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (targetTimeS.present) {
      map['target_time_s'] = Variable<int>(targetTimeS.value);
    }
    if (pain.present) {
      map['pain'] = Variable<int>(pain.value);
    }
    if (painLocation.present) {
      map['pain_location'] = Variable<String>(painLocation.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetLogsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('setType: $setType, ')
          ..write('side: $side, ')
          ..write('loadKg: $loadKg, ')
          ..write('bwUsedKg: $bwUsedKg, ')
          ..write('reps: $reps, ')
          ..write('rir: $rir, ')
          ..write('durationS: $durationS, ')
          ..write('completedAt: $completedAt, ')
          ..write('targetLoadKg: $targetLoadKg, ')
          ..write('targetReps: $targetReps, ')
          ..write('targetTimeS: $targetTimeS, ')
          ..write('pain: $pain, ')
          ..write('painLocation: $painLocation, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubstitutionsTable extends Substitutions
    with TableInfo<$SubstitutionsTable, Substitution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubstitutionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _plannedExerciseIdMeta = const VerificationMeta(
    'plannedExerciseId',
  );
  @override
  late final GeneratedColumn<String> plannedExerciseId =
      GeneratedColumn<String>(
        'planned_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES exercises (id)',
        ),
      );
  static const VerificationMeta _usedExerciseIdMeta = const VerificationMeta(
    'usedExerciseId',
  );
  @override
  late final GeneratedColumn<String> usedExerciseId = GeneratedColumn<String>(
    'used_exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    plannedExerciseId,
    usedExerciseId,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'substitutions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Substitution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('planned_exercise_id')) {
      context.handle(
        _plannedExerciseIdMeta,
        plannedExerciseId.isAcceptableOrUnknown(
          data['planned_exercise_id']!,
          _plannedExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedExerciseIdMeta);
    }
    if (data.containsKey('used_exercise_id')) {
      context.handle(
        _usedExerciseIdMeta,
        usedExerciseId.isAcceptableOrUnknown(
          data['used_exercise_id']!,
          _usedExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_usedExerciseIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Substitution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Substitution(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      plannedExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_exercise_id'],
      )!,
      usedExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}used_exercise_id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
    );
  }

  @override
  $SubstitutionsTable createAlias(String alias) {
    return $SubstitutionsTable(attachedDatabase, alias);
  }
}

class Substitution extends DataClass implements Insertable<Substitution> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String sessionId;
  final String plannedExerciseId;
  final String usedExerciseId;

  /// equipment_busy, pain, time, other
  final String? reason;
  const Substitution({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.sessionId,
    required this.plannedExerciseId,
    required this.usedExerciseId,
    this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['planned_exercise_id'] = Variable<String>(plannedExerciseId);
    map['used_exercise_id'] = Variable<String>(usedExerciseId);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  SubstitutionsCompanion toCompanion(bool nullToAbsent) {
    return SubstitutionsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      sessionId: Value(sessionId),
      plannedExerciseId: Value(plannedExerciseId),
      usedExerciseId: Value(usedExerciseId),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
    );
  }

  factory Substitution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Substitution(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      plannedExerciseId: serializer.fromJson<String>(json['plannedExerciseId']),
      usedExerciseId: serializer.fromJson<String>(json['usedExerciseId']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'plannedExerciseId': serializer.toJson<String>(plannedExerciseId),
      'usedExerciseId': serializer.toJson<String>(usedExerciseId),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  Substitution copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? sessionId,
    String? plannedExerciseId,
    String? usedExerciseId,
    Value<String?> reason = const Value.absent(),
  }) => Substitution(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    plannedExerciseId: plannedExerciseId ?? this.plannedExerciseId,
    usedExerciseId: usedExerciseId ?? this.usedExerciseId,
    reason: reason.present ? reason.value : this.reason,
  );
  Substitution copyWithCompanion(SubstitutionsCompanion data) {
    return Substitution(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      plannedExerciseId: data.plannedExerciseId.present
          ? data.plannedExerciseId.value
          : this.plannedExerciseId,
      usedExerciseId: data.usedExerciseId.present
          ? data.usedExerciseId.value
          : this.usedExerciseId,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Substitution(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('plannedExerciseId: $plannedExerciseId, ')
          ..write('usedExerciseId: $usedExerciseId, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    plannedExerciseId,
    usedExerciseId,
    reason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Substitution &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.plannedExerciseId == this.plannedExerciseId &&
          other.usedExerciseId == this.usedExerciseId &&
          other.reason == this.reason);
}

class SubstitutionsCompanion extends UpdateCompanion<Substitution> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> plannedExerciseId;
  final Value<String> usedExerciseId;
  final Value<String?> reason;
  final Value<int> rowid;
  const SubstitutionsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.plannedExerciseId = const Value.absent(),
    this.usedExerciseId = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubstitutionsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String sessionId,
    required String plannedExerciseId,
    required String usedExerciseId,
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       sessionId = Value(sessionId),
       plannedExerciseId = Value(plannedExerciseId),
       usedExerciseId = Value(usedExerciseId);
  static Insertable<Substitution> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? plannedExerciseId,
    Expression<String>? usedExerciseId,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (plannedExerciseId != null) 'planned_exercise_id': plannedExerciseId,
      if (usedExerciseId != null) 'used_exercise_id': usedExerciseId,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubstitutionsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? plannedExerciseId,
    Value<String>? usedExerciseId,
    Value<String?>? reason,
    Value<int>? rowid,
  }) {
    return SubstitutionsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      plannedExerciseId: plannedExerciseId ?? this.plannedExerciseId,
      usedExerciseId: usedExerciseId ?? this.usedExerciseId,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (plannedExerciseId.present) {
      map['planned_exercise_id'] = Variable<String>(plannedExerciseId.value);
    }
    if (usedExerciseId.present) {
      map['used_exercise_id'] = Variable<String>(usedExerciseId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubstitutionsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('plannedExerciseId: $plannedExerciseId, ')
          ..write('usedExerciseId: $usedExerciseId, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SkippedExercisesTable extends SkippedExercises
    with TableInfo<$SkippedExercisesTable, SkippedExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkippedExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    exerciseId,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skipped_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkippedExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SkippedExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkippedExercise(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
    );
  }

  @override
  $SkippedExercisesTable createAlias(String alias) {
    return $SkippedExercisesTable(attachedDatabase, alias);
  }
}

class SkippedExercise extends DataClass implements Insertable<SkippedExercise> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String sessionId;
  final String exerciseId;
  final String? reason;
  const SkippedExercise({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  SkippedExercisesCompanion toCompanion(bool nullToAbsent) {
    return SkippedExercisesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
    );
  }

  factory SkippedExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkippedExercise(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  SkippedExercise copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? sessionId,
    String? exerciseId,
    Value<String?> reason = const Value.absent(),
  }) => SkippedExercise(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    reason: reason.present ? reason.value : this.reason,
  );
  SkippedExercise copyWithCompanion(SkippedExercisesCompanion data) {
    return SkippedExercise(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkippedExercise(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    sessionId,
    exerciseId,
    reason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkippedExercise &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.reason == this.reason);
}

class SkippedExercisesCompanion extends UpdateCompanion<SkippedExercise> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<String?> reason;
  final Value<int> rowid;
  const SkippedExercisesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkippedExercisesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String sessionId,
    required String exerciseId,
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId);
  static Insertable<SkippedExercise> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkippedExercisesCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<String?>? reason,
    Value<int>? rowid,
  }) {
    return SkippedExercisesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkippedExercisesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BodyWeightsTable extends BodyWeights
    with TableInfo<$BodyWeightsTable, BodyWeight> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyWeightsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    measuredAt,
    kg,
    source,
    origin,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_weights';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyWeight> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    } else if (isInserting) {
      context.missing(_kgMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyWeight map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyWeight(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      ),
    );
  }

  @override
  $BodyWeightsTable createAlias(String alias) {
    return $BodyWeightsTable(attachedDatabase, alias);
  }
}

class BodyWeight extends DataClass implements Insertable<BodyWeight> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// Local date, yyyy-MM-dd.
  final String date;
  final DateTime measuredAt;
  final double kg;

  /// manual, health_connect, renpho_csv
  final String source;

  /// Health Connect data origin (package name), when synced.
  final String? origin;
  const BodyWeight({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    required this.measuredAt,
    required this.kg,
    required this.source,
    this.origin,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['measured_at'] = Variable<DateTime>(measuredAt);
    map['kg'] = Variable<double>(kg);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || origin != null) {
      map['origin'] = Variable<String>(origin);
    }
    return map;
  }

  BodyWeightsCompanion toCompanion(bool nullToAbsent) {
    return BodyWeightsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      measuredAt: Value(measuredAt),
      kg: Value(kg),
      source: Value(source),
      origin: origin == null && nullToAbsent
          ? const Value.absent()
          : Value(origin),
    );
  }

  factory BodyWeight.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyWeight(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
      kg: serializer.fromJson<double>(json['kg']),
      source: serializer.fromJson<String>(json['source']),
      origin: serializer.fromJson<String?>(json['origin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
      'kg': serializer.toJson<double>(kg),
      'source': serializer.toJson<String>(source),
      'origin': serializer.toJson<String?>(origin),
    };
  }

  BodyWeight copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    DateTime? measuredAt,
    double? kg,
    String? source,
    Value<String?> origin = const Value.absent(),
  }) => BodyWeight(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    measuredAt: measuredAt ?? this.measuredAt,
    kg: kg ?? this.kg,
    source: source ?? this.source,
    origin: origin.present ? origin.value : this.origin,
  );
  BodyWeight copyWithCompanion(BodyWeightsCompanion data) {
    return BodyWeight(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      kg: data.kg.present ? data.kg.value : this.kg,
      source: data.source.present ? data.source.value : this.source,
      origin: data.origin.present ? data.origin.value : this.origin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyWeight(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('kg: $kg, ')
          ..write('source: $source, ')
          ..write('origin: $origin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    measuredAt,
    kg,
    source,
    origin,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyWeight &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.measuredAt == this.measuredAt &&
          other.kg == this.kg &&
          other.source == this.source &&
          other.origin == this.origin);
}

class BodyWeightsCompanion extends UpdateCompanion<BodyWeight> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<DateTime> measuredAt;
  final Value<double> kg;
  final Value<String> source;
  final Value<String?> origin;
  final Value<int> rowid;
  const BodyWeightsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.kg = const Value.absent(),
    this.source = const Value.absent(),
    this.origin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BodyWeightsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    required DateTime measuredAt,
    required double kg,
    this.source = const Value.absent(),
    this.origin = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       measuredAt = Value(measuredAt),
       kg = Value(kg);
  static Insertable<BodyWeight> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<DateTime>? measuredAt,
    Expression<double>? kg,
    Expression<String>? source,
    Expression<String>? origin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (kg != null) 'kg': kg,
      if (source != null) 'source': source,
      if (origin != null) 'origin': origin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BodyWeightsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<DateTime>? measuredAt,
    Value<double>? kg,
    Value<String>? source,
    Value<String?>? origin,
    Value<int>? rowid,
  }) {
    return BodyWeightsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      measuredAt: measuredAt ?? this.measuredAt,
      kg: kg ?? this.kg,
      source: source ?? this.source,
      origin: origin ?? this.origin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyWeightsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('kg: $kg, ')
          ..write('source: $source, ')
          ..write('origin: $origin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlgoOutputsTable extends AlgoOutputs
    with TableInfo<$AlgoOutputsTable, AlgoOutput> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlgoOutputsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _eMeta = const VerificationMeta('e');
  @override
  late final GeneratedColumn<double> e = GeneratedColumn<double>(
    'e',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eHatMeta = const VerificationMeta('eHat');
  @override
  late final GeneratedColumn<double> eHat = GeneratedColumn<double>(
    'e_hat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slopeMeta = const VerificationMeta('slope');
  @override
  late final GeneratedColumn<double> slope = GeneratedColumn<double>(
    'slope',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
    'rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionRateMeta = const VerificationMeta(
    'sessionRate',
  );
  @override
  late final GeneratedColumn<double> sessionRate = GeneratedColumn<double>(
    'session_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repLossMeta = const VerificationMeta(
    'repLoss',
  );
  @override
  late final GeneratedColumn<double> repLoss = GeneratedColumn<double>(
    'rep_loss',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rhoMeta = const VerificationMeta('rho');
  @override
  late final GeneratedColumn<double> rho = GeneratedColumn<double>(
    'rho',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carryExponentMeta = const VerificationMeta(
    'carryExponent',
  );
  @override
  late final GeneratedColumn<double> carryExponent = GeneratedColumn<double>(
    'carry_exponent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eventsMeta = const VerificationMeta('events');
  @override
  late final GeneratedColumn<String> events = GeneratedColumn<String>(
    'events',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextLoadsMeta = const VerificationMeta(
    'nextLoads',
  );
  @override
  late final GeneratedColumn<String> nextLoads = GeneratedColumn<String>(
    'next_loads',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextTargetsMeta = const VerificationMeta(
    'nextTargets',
  );
  @override
  late final GeneratedColumn<String> nextTargets = GeneratedColumn<String>(
    'next_targets',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inBridgeMeta = const VerificationMeta(
    'inBridge',
  );
  @override
  late final GeneratedColumn<bool> inBridge = GeneratedColumn<bool>(
    'in_bridge',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_bridge" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sessionRhoMeta = const VerificationMeta(
    'sessionRho',
  );
  @override
  late final GeneratedColumn<double> sessionRho = GeneratedColumn<double>(
    'session_rho',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deloadWeekDecidedMeta = const VerificationMeta(
    'deloadWeekDecided',
  );
  @override
  late final GeneratedColumn<String> deloadWeekDecided =
      GeneratedColumn<String>(
        'deload_week_decided',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    sessionId,
    exerciseId,
    e,
    eHat,
    slope,
    rate,
    sessionRate,
    repLoss,
    rho,
    carryExponent,
    events,
    nextLoads,
    nextTargets,
    inBridge,
    sessionRho,
    deloadWeekDecided,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'algo_outputs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlgoOutput> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('e')) {
      context.handle(_eMeta, e.isAcceptableOrUnknown(data['e']!, _eMeta));
    } else if (isInserting) {
      context.missing(_eMeta);
    }
    if (data.containsKey('e_hat')) {
      context.handle(
        _eHatMeta,
        eHat.isAcceptableOrUnknown(data['e_hat']!, _eHatMeta),
      );
    } else if (isInserting) {
      context.missing(_eHatMeta);
    }
    if (data.containsKey('slope')) {
      context.handle(
        _slopeMeta,
        slope.isAcceptableOrUnknown(data['slope']!, _slopeMeta),
      );
    }
    if (data.containsKey('rate')) {
      context.handle(
        _rateMeta,
        rate.isAcceptableOrUnknown(data['rate']!, _rateMeta),
      );
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    if (data.containsKey('session_rate')) {
      context.handle(
        _sessionRateMeta,
        sessionRate.isAcceptableOrUnknown(
          data['session_rate']!,
          _sessionRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionRateMeta);
    }
    if (data.containsKey('rep_loss')) {
      context.handle(
        _repLossMeta,
        repLoss.isAcceptableOrUnknown(data['rep_loss']!, _repLossMeta),
      );
    } else if (isInserting) {
      context.missing(_repLossMeta);
    }
    if (data.containsKey('rho')) {
      context.handle(
        _rhoMeta,
        rho.isAcceptableOrUnknown(data['rho']!, _rhoMeta),
      );
    }
    if (data.containsKey('carry_exponent')) {
      context.handle(
        _carryExponentMeta,
        carryExponent.isAcceptableOrUnknown(
          data['carry_exponent']!,
          _carryExponentMeta,
        ),
      );
    }
    if (data.containsKey('events')) {
      context.handle(
        _eventsMeta,
        events.isAcceptableOrUnknown(data['events']!, _eventsMeta),
      );
    } else if (isInserting) {
      context.missing(_eventsMeta);
    }
    if (data.containsKey('next_loads')) {
      context.handle(
        _nextLoadsMeta,
        nextLoads.isAcceptableOrUnknown(data['next_loads']!, _nextLoadsMeta),
      );
    } else if (isInserting) {
      context.missing(_nextLoadsMeta);
    }
    if (data.containsKey('next_targets')) {
      context.handle(
        _nextTargetsMeta,
        nextTargets.isAcceptableOrUnknown(
          data['next_targets']!,
          _nextTargetsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextTargetsMeta);
    }
    if (data.containsKey('in_bridge')) {
      context.handle(
        _inBridgeMeta,
        inBridge.isAcceptableOrUnknown(data['in_bridge']!, _inBridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_inBridgeMeta);
    }
    if (data.containsKey('session_rho')) {
      context.handle(
        _sessionRhoMeta,
        sessionRho.isAcceptableOrUnknown(data['session_rho']!, _sessionRhoMeta),
      );
    }
    if (data.containsKey('deload_week_decided')) {
      context.handle(
        _deloadWeekDecidedMeta,
        deloadWeekDecided.isAcceptableOrUnknown(
          data['deload_week_decided']!,
          _deloadWeekDecidedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId, exerciseId};
  @override
  AlgoOutput map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlgoOutput(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      e: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}e'],
      )!,
      eHat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}e_hat'],
      )!,
      slope: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}slope'],
      ),
      rate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate'],
      )!,
      sessionRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}session_rate'],
      )!,
      repLoss: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rep_loss'],
      )!,
      rho: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rho'],
      ),
      carryExponent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carry_exponent'],
      ),
      events: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}events'],
      )!,
      nextLoads: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_loads'],
      )!,
      nextTargets: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_targets'],
      )!,
      inBridge: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_bridge'],
      )!,
      sessionRho: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}session_rho'],
      ),
      deloadWeekDecided: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deload_week_decided'],
      ),
    );
  }

  @override
  $AlgoOutputsTable createAlias(String alias) {
    return $AlgoOutputsTable(attachedDatabase, alias);
  }
}

class AlgoOutput extends DataClass implements Insertable<AlgoOutput> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String sessionId;
  final String exerciseId;
  final double e;
  final double eHat;
  final double? slope;
  final double rate;
  final double sessionRate;
  final double repLoss;
  final double? rho;
  final double? carryExponent;

  /// JSON list of event names, e.g. ["increase(2)", "bridgeStart"].
  final String events;
  final String nextLoads;
  final String nextTargets;
  final bool inBridge;
  final double? sessionRho;

  /// Monday (yyyy-MM-dd) of a deload week this session triggered.
  final String? deloadWeekDecided;
  const AlgoOutput({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.sessionId,
    required this.exerciseId,
    required this.e,
    required this.eHat,
    this.slope,
    required this.rate,
    required this.sessionRate,
    required this.repLoss,
    this.rho,
    this.carryExponent,
    required this.events,
    required this.nextLoads,
    required this.nextTargets,
    required this.inBridge,
    this.sessionRho,
    this.deloadWeekDecided,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['e'] = Variable<double>(e);
    map['e_hat'] = Variable<double>(eHat);
    if (!nullToAbsent || slope != null) {
      map['slope'] = Variable<double>(slope);
    }
    map['rate'] = Variable<double>(rate);
    map['session_rate'] = Variable<double>(sessionRate);
    map['rep_loss'] = Variable<double>(repLoss);
    if (!nullToAbsent || rho != null) {
      map['rho'] = Variable<double>(rho);
    }
    if (!nullToAbsent || carryExponent != null) {
      map['carry_exponent'] = Variable<double>(carryExponent);
    }
    map['events'] = Variable<String>(events);
    map['next_loads'] = Variable<String>(nextLoads);
    map['next_targets'] = Variable<String>(nextTargets);
    map['in_bridge'] = Variable<bool>(inBridge);
    if (!nullToAbsent || sessionRho != null) {
      map['session_rho'] = Variable<double>(sessionRho);
    }
    if (!nullToAbsent || deloadWeekDecided != null) {
      map['deload_week_decided'] = Variable<String>(deloadWeekDecided);
    }
    return map;
  }

  AlgoOutputsCompanion toCompanion(bool nullToAbsent) {
    return AlgoOutputsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      e: Value(e),
      eHat: Value(eHat),
      slope: slope == null && nullToAbsent
          ? const Value.absent()
          : Value(slope),
      rate: Value(rate),
      sessionRate: Value(sessionRate),
      repLoss: Value(repLoss),
      rho: rho == null && nullToAbsent ? const Value.absent() : Value(rho),
      carryExponent: carryExponent == null && nullToAbsent
          ? const Value.absent()
          : Value(carryExponent),
      events: Value(events),
      nextLoads: Value(nextLoads),
      nextTargets: Value(nextTargets),
      inBridge: Value(inBridge),
      sessionRho: sessionRho == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionRho),
      deloadWeekDecided: deloadWeekDecided == null && nullToAbsent
          ? const Value.absent()
          : Value(deloadWeekDecided),
    );
  }

  factory AlgoOutput.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlgoOutput(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      e: serializer.fromJson<double>(json['e']),
      eHat: serializer.fromJson<double>(json['eHat']),
      slope: serializer.fromJson<double?>(json['slope']),
      rate: serializer.fromJson<double>(json['rate']),
      sessionRate: serializer.fromJson<double>(json['sessionRate']),
      repLoss: serializer.fromJson<double>(json['repLoss']),
      rho: serializer.fromJson<double?>(json['rho']),
      carryExponent: serializer.fromJson<double?>(json['carryExponent']),
      events: serializer.fromJson<String>(json['events']),
      nextLoads: serializer.fromJson<String>(json['nextLoads']),
      nextTargets: serializer.fromJson<String>(json['nextTargets']),
      inBridge: serializer.fromJson<bool>(json['inBridge']),
      sessionRho: serializer.fromJson<double?>(json['sessionRho']),
      deloadWeekDecided: serializer.fromJson<String?>(
        json['deloadWeekDecided'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'e': serializer.toJson<double>(e),
      'eHat': serializer.toJson<double>(eHat),
      'slope': serializer.toJson<double?>(slope),
      'rate': serializer.toJson<double>(rate),
      'sessionRate': serializer.toJson<double>(sessionRate),
      'repLoss': serializer.toJson<double>(repLoss),
      'rho': serializer.toJson<double?>(rho),
      'carryExponent': serializer.toJson<double?>(carryExponent),
      'events': serializer.toJson<String>(events),
      'nextLoads': serializer.toJson<String>(nextLoads),
      'nextTargets': serializer.toJson<String>(nextTargets),
      'inBridge': serializer.toJson<bool>(inBridge),
      'sessionRho': serializer.toJson<double?>(sessionRho),
      'deloadWeekDecided': serializer.toJson<String?>(deloadWeekDecided),
    };
  }

  AlgoOutput copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? sessionId,
    String? exerciseId,
    double? e,
    double? eHat,
    Value<double?> slope = const Value.absent(),
    double? rate,
    double? sessionRate,
    double? repLoss,
    Value<double?> rho = const Value.absent(),
    Value<double?> carryExponent = const Value.absent(),
    String? events,
    String? nextLoads,
    String? nextTargets,
    bool? inBridge,
    Value<double?> sessionRho = const Value.absent(),
    Value<String?> deloadWeekDecided = const Value.absent(),
  }) => AlgoOutput(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    e: e ?? this.e,
    eHat: eHat ?? this.eHat,
    slope: slope.present ? slope.value : this.slope,
    rate: rate ?? this.rate,
    sessionRate: sessionRate ?? this.sessionRate,
    repLoss: repLoss ?? this.repLoss,
    rho: rho.present ? rho.value : this.rho,
    carryExponent: carryExponent.present
        ? carryExponent.value
        : this.carryExponent,
    events: events ?? this.events,
    nextLoads: nextLoads ?? this.nextLoads,
    nextTargets: nextTargets ?? this.nextTargets,
    inBridge: inBridge ?? this.inBridge,
    sessionRho: sessionRho.present ? sessionRho.value : this.sessionRho,
    deloadWeekDecided: deloadWeekDecided.present
        ? deloadWeekDecided.value
        : this.deloadWeekDecided,
  );
  AlgoOutput copyWithCompanion(AlgoOutputsCompanion data) {
    return AlgoOutput(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      e: data.e.present ? data.e.value : this.e,
      eHat: data.eHat.present ? data.eHat.value : this.eHat,
      slope: data.slope.present ? data.slope.value : this.slope,
      rate: data.rate.present ? data.rate.value : this.rate,
      sessionRate: data.sessionRate.present
          ? data.sessionRate.value
          : this.sessionRate,
      repLoss: data.repLoss.present ? data.repLoss.value : this.repLoss,
      rho: data.rho.present ? data.rho.value : this.rho,
      carryExponent: data.carryExponent.present
          ? data.carryExponent.value
          : this.carryExponent,
      events: data.events.present ? data.events.value : this.events,
      nextLoads: data.nextLoads.present ? data.nextLoads.value : this.nextLoads,
      nextTargets: data.nextTargets.present
          ? data.nextTargets.value
          : this.nextTargets,
      inBridge: data.inBridge.present ? data.inBridge.value : this.inBridge,
      sessionRho: data.sessionRho.present
          ? data.sessionRho.value
          : this.sessionRho,
      deloadWeekDecided: data.deloadWeekDecided.present
          ? data.deloadWeekDecided.value
          : this.deloadWeekDecided,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlgoOutput(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('e: $e, ')
          ..write('eHat: $eHat, ')
          ..write('slope: $slope, ')
          ..write('rate: $rate, ')
          ..write('sessionRate: $sessionRate, ')
          ..write('repLoss: $repLoss, ')
          ..write('rho: $rho, ')
          ..write('carryExponent: $carryExponent, ')
          ..write('events: $events, ')
          ..write('nextLoads: $nextLoads, ')
          ..write('nextTargets: $nextTargets, ')
          ..write('inBridge: $inBridge, ')
          ..write('sessionRho: $sessionRho, ')
          ..write('deloadWeekDecided: $deloadWeekDecided')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    sessionId,
    exerciseId,
    e,
    eHat,
    slope,
    rate,
    sessionRate,
    repLoss,
    rho,
    carryExponent,
    events,
    nextLoads,
    nextTargets,
    inBridge,
    sessionRho,
    deloadWeekDecided,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlgoOutput &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.e == this.e &&
          other.eHat == this.eHat &&
          other.slope == this.slope &&
          other.rate == this.rate &&
          other.sessionRate == this.sessionRate &&
          other.repLoss == this.repLoss &&
          other.rho == this.rho &&
          other.carryExponent == this.carryExponent &&
          other.events == this.events &&
          other.nextLoads == this.nextLoads &&
          other.nextTargets == this.nextTargets &&
          other.inBridge == this.inBridge &&
          other.sessionRho == this.sessionRho &&
          other.deloadWeekDecided == this.deloadWeekDecided);
}

class AlgoOutputsCompanion extends UpdateCompanion<AlgoOutput> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<double> e;
  final Value<double> eHat;
  final Value<double?> slope;
  final Value<double> rate;
  final Value<double> sessionRate;
  final Value<double> repLoss;
  final Value<double?> rho;
  final Value<double?> carryExponent;
  final Value<String> events;
  final Value<String> nextLoads;
  final Value<String> nextTargets;
  final Value<bool> inBridge;
  final Value<double?> sessionRho;
  final Value<String?> deloadWeekDecided;
  final Value<int> rowid;
  const AlgoOutputsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.e = const Value.absent(),
    this.eHat = const Value.absent(),
    this.slope = const Value.absent(),
    this.rate = const Value.absent(),
    this.sessionRate = const Value.absent(),
    this.repLoss = const Value.absent(),
    this.rho = const Value.absent(),
    this.carryExponent = const Value.absent(),
    this.events = const Value.absent(),
    this.nextLoads = const Value.absent(),
    this.nextTargets = const Value.absent(),
    this.inBridge = const Value.absent(),
    this.sessionRho = const Value.absent(),
    this.deloadWeekDecided = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlgoOutputsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String sessionId,
    required String exerciseId,
    required double e,
    required double eHat,
    this.slope = const Value.absent(),
    required double rate,
    required double sessionRate,
    required double repLoss,
    this.rho = const Value.absent(),
    this.carryExponent = const Value.absent(),
    required String events,
    required String nextLoads,
    required String nextTargets,
    required bool inBridge,
    this.sessionRho = const Value.absent(),
    this.deloadWeekDecided = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       e = Value(e),
       eHat = Value(eHat),
       rate = Value(rate),
       sessionRate = Value(sessionRate),
       repLoss = Value(repLoss),
       events = Value(events),
       nextLoads = Value(nextLoads),
       nextTargets = Value(nextTargets),
       inBridge = Value(inBridge);
  static Insertable<AlgoOutput> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<double>? e,
    Expression<double>? eHat,
    Expression<double>? slope,
    Expression<double>? rate,
    Expression<double>? sessionRate,
    Expression<double>? repLoss,
    Expression<double>? rho,
    Expression<double>? carryExponent,
    Expression<String>? events,
    Expression<String>? nextLoads,
    Expression<String>? nextTargets,
    Expression<bool>? inBridge,
    Expression<double>? sessionRho,
    Expression<String>? deloadWeekDecided,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (e != null) 'e': e,
      if (eHat != null) 'e_hat': eHat,
      if (slope != null) 'slope': slope,
      if (rate != null) 'rate': rate,
      if (sessionRate != null) 'session_rate': sessionRate,
      if (repLoss != null) 'rep_loss': repLoss,
      if (rho != null) 'rho': rho,
      if (carryExponent != null) 'carry_exponent': carryExponent,
      if (events != null) 'events': events,
      if (nextLoads != null) 'next_loads': nextLoads,
      if (nextTargets != null) 'next_targets': nextTargets,
      if (inBridge != null) 'in_bridge': inBridge,
      if (sessionRho != null) 'session_rho': sessionRho,
      if (deloadWeekDecided != null) 'deload_week_decided': deloadWeekDecided,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlgoOutputsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<double>? e,
    Value<double>? eHat,
    Value<double?>? slope,
    Value<double>? rate,
    Value<double>? sessionRate,
    Value<double>? repLoss,
    Value<double?>? rho,
    Value<double?>? carryExponent,
    Value<String>? events,
    Value<String>? nextLoads,
    Value<String>? nextTargets,
    Value<bool>? inBridge,
    Value<double?>? sessionRho,
    Value<String?>? deloadWeekDecided,
    Value<int>? rowid,
  }) {
    return AlgoOutputsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      e: e ?? this.e,
      eHat: eHat ?? this.eHat,
      slope: slope ?? this.slope,
      rate: rate ?? this.rate,
      sessionRate: sessionRate ?? this.sessionRate,
      repLoss: repLoss ?? this.repLoss,
      rho: rho ?? this.rho,
      carryExponent: carryExponent ?? this.carryExponent,
      events: events ?? this.events,
      nextLoads: nextLoads ?? this.nextLoads,
      nextTargets: nextTargets ?? this.nextTargets,
      inBridge: inBridge ?? this.inBridge,
      sessionRho: sessionRho ?? this.sessionRho,
      deloadWeekDecided: deloadWeekDecided ?? this.deloadWeekDecided,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (e.present) {
      map['e'] = Variable<double>(e.value);
    }
    if (eHat.present) {
      map['e_hat'] = Variable<double>(eHat.value);
    }
    if (slope.present) {
      map['slope'] = Variable<double>(slope.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (sessionRate.present) {
      map['session_rate'] = Variable<double>(sessionRate.value);
    }
    if (repLoss.present) {
      map['rep_loss'] = Variable<double>(repLoss.value);
    }
    if (rho.present) {
      map['rho'] = Variable<double>(rho.value);
    }
    if (carryExponent.present) {
      map['carry_exponent'] = Variable<double>(carryExponent.value);
    }
    if (events.present) {
      map['events'] = Variable<String>(events.value);
    }
    if (nextLoads.present) {
      map['next_loads'] = Variable<String>(nextLoads.value);
    }
    if (nextTargets.present) {
      map['next_targets'] = Variable<String>(nextTargets.value);
    }
    if (inBridge.present) {
      map['in_bridge'] = Variable<bool>(inBridge.value);
    }
    if (sessionRho.present) {
      map['session_rho'] = Variable<double>(sessionRho.value);
    }
    if (deloadWeekDecided.present) {
      map['deload_week_decided'] = Variable<String>(deloadWeekDecided.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlgoOutputsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('e: $e, ')
          ..write('eHat: $eHat, ')
          ..write('slope: $slope, ')
          ..write('rate: $rate, ')
          ..write('sessionRate: $sessionRate, ')
          ..write('repLoss: $repLoss, ')
          ..write('rho: $rho, ')
          ..write('carryExponent: $carryExponent, ')
          ..write('events: $events, ')
          ..write('nextLoads: $nextLoads, ')
          ..write('nextTargets: $nextTargets, ')
          ..write('inBridge: $inBridge, ')
          ..write('sessionRho: $sessionRho, ')
          ..write('deloadWeekDecided: $deloadWeekDecided, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogTable extends AuditLog
    with TableInfo<$AuditLogTable, AuditLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tableName_Meta = const VerificationMeta(
    'tableName_',
  );
  @override
  late final GeneratedColumn<String> tableName_ = GeneratedColumn<String>(
    'table_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
    'row_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldMeta = const VerificationMeta('field');
  @override
  late final GeneratedColumn<String> field = GeneratedColumn<String>(
    'field',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldValueMeta = const VerificationMeta(
    'oldValue',
  );
  @override
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
    'old_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueMeta = const VerificationMeta(
    'newValue',
  );
  @override
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
    'new_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _editedAtMeta = const VerificationMeta(
    'editedAt',
  );
  @override
  late final GeneratedColumn<DateTime> editedAt = GeneratedColumn<DateTime>(
    'edited_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tableName_,
    rowId,
    field,
    oldValue,
    newValue,
    editedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('table_name')) {
      context.handle(
        _tableName_Meta,
        tableName_.isAcceptableOrUnknown(data['table_name']!, _tableName_Meta),
      );
    } else if (isInserting) {
      context.missing(_tableName_Meta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('field')) {
      context.handle(
        _fieldMeta,
        field.isAcceptableOrUnknown(data['field']!, _fieldMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldMeta);
    }
    if (data.containsKey('old_value')) {
      context.handle(
        _oldValueMeta,
        oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta),
      );
    }
    if (data.containsKey('new_value')) {
      context.handle(
        _newValueMeta,
        newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta),
      );
    }
    if (data.containsKey('edited_at')) {
      context.handle(
        _editedAtMeta,
        editedAt.isAcceptableOrUnknown(data['edited_at']!, _editedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_editedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tableName_: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}table_name'],
      )!,
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_id'],
      )!,
      field: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field'],
      )!,
      oldValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value'],
      ),
      newValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value'],
      ),
      editedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}edited_at'],
      )!,
    );
  }

  @override
  $AuditLogTable createAlias(String alias) {
    return $AuditLogTable(attachedDatabase, alias);
  }
}

class AuditLogData extends DataClass implements Insertable<AuditLogData> {
  final int id;
  final String tableName_;
  final String rowId;
  final String field;
  final String? oldValue;
  final String? newValue;
  final DateTime editedAt;
  const AuditLogData({
    required this.id,
    required this.tableName_,
    required this.rowId,
    required this.field,
    this.oldValue,
    this.newValue,
    required this.editedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['table_name'] = Variable<String>(tableName_);
    map['row_id'] = Variable<String>(rowId);
    map['field'] = Variable<String>(field);
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    map['edited_at'] = Variable<DateTime>(editedAt);
    return map;
  }

  AuditLogCompanion toCompanion(bool nullToAbsent) {
    return AuditLogCompanion(
      id: Value(id),
      tableName_: Value(tableName_),
      rowId: Value(rowId),
      field: Value(field),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
      editedAt: Value(editedAt),
    );
  }

  factory AuditLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogData(
      id: serializer.fromJson<int>(json['id']),
      tableName_: serializer.fromJson<String>(json['tableName_']),
      rowId: serializer.fromJson<String>(json['rowId']),
      field: serializer.fromJson<String>(json['field']),
      oldValue: serializer.fromJson<String?>(json['oldValue']),
      newValue: serializer.fromJson<String?>(json['newValue']),
      editedAt: serializer.fromJson<DateTime>(json['editedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tableName_': serializer.toJson<String>(tableName_),
      'rowId': serializer.toJson<String>(rowId),
      'field': serializer.toJson<String>(field),
      'oldValue': serializer.toJson<String?>(oldValue),
      'newValue': serializer.toJson<String?>(newValue),
      'editedAt': serializer.toJson<DateTime>(editedAt),
    };
  }

  AuditLogData copyWith({
    int? id,
    String? tableName_,
    String? rowId,
    String? field,
    Value<String?> oldValue = const Value.absent(),
    Value<String?> newValue = const Value.absent(),
    DateTime? editedAt,
  }) => AuditLogData(
    id: id ?? this.id,
    tableName_: tableName_ ?? this.tableName_,
    rowId: rowId ?? this.rowId,
    field: field ?? this.field,
    oldValue: oldValue.present ? oldValue.value : this.oldValue,
    newValue: newValue.present ? newValue.value : this.newValue,
    editedAt: editedAt ?? this.editedAt,
  );
  AuditLogData copyWithCompanion(AuditLogCompanion data) {
    return AuditLogData(
      id: data.id.present ? data.id.value : this.id,
      tableName_: data.tableName_.present
          ? data.tableName_.value
          : this.tableName_,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      field: data.field.present ? data.field.value : this.field,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
      editedAt: data.editedAt.present ? data.editedAt.value : this.editedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogData(')
          ..write('id: $id, ')
          ..write('tableName_: $tableName_, ')
          ..write('rowId: $rowId, ')
          ..write('field: $field, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('editedAt: $editedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tableName_, rowId, field, oldValue, newValue, editedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogData &&
          other.id == this.id &&
          other.tableName_ == this.tableName_ &&
          other.rowId == this.rowId &&
          other.field == this.field &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue &&
          other.editedAt == this.editedAt);
}

class AuditLogCompanion extends UpdateCompanion<AuditLogData> {
  final Value<int> id;
  final Value<String> tableName_;
  final Value<String> rowId;
  final Value<String> field;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  final Value<DateTime> editedAt;
  const AuditLogCompanion({
    this.id = const Value.absent(),
    this.tableName_ = const Value.absent(),
    this.rowId = const Value.absent(),
    this.field = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.editedAt = const Value.absent(),
  });
  AuditLogCompanion.insert({
    this.id = const Value.absent(),
    required String tableName_,
    required String rowId,
    required String field,
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    required DateTime editedAt,
  }) : tableName_ = Value(tableName_),
       rowId = Value(rowId),
       field = Value(field),
       editedAt = Value(editedAt);
  static Insertable<AuditLogData> custom({
    Expression<int>? id,
    Expression<String>? tableName_,
    Expression<String>? rowId,
    Expression<String>? field,
    Expression<String>? oldValue,
    Expression<String>? newValue,
    Expression<DateTime>? editedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tableName_ != null) 'table_name': tableName_,
      if (rowId != null) 'row_id': rowId,
      if (field != null) 'field': field,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
      if (editedAt != null) 'edited_at': editedAt,
    });
  }

  AuditLogCompanion copyWith({
    Value<int>? id,
    Value<String>? tableName_,
    Value<String>? rowId,
    Value<String>? field,
    Value<String?>? oldValue,
    Value<String?>? newValue,
    Value<DateTime>? editedAt,
  }) {
    return AuditLogCompanion(
      id: id ?? this.id,
      tableName_: tableName_ ?? this.tableName_,
      rowId: rowId ?? this.rowId,
      field: field ?? this.field,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
      editedAt: editedAt ?? this.editedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tableName_.present) {
      map['table_name'] = Variable<String>(tableName_.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (field.present) {
      map['field'] = Variable<String>(field.value);
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    if (editedAt.present) {
      map['edited_at'] = Variable<DateTime>(editedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogCompanion(')
          ..write('id: $id, ')
          ..write('tableName_: $tableName_, ')
          ..write('rowId: $rowId, ')
          ..write('field: $field, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('editedAt: $editedAt')
          ..write(')'))
        .toString();
  }
}

class $KeyValuesTable extends KeyValues
    with TableInfo<$KeyValuesTable, KeyValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KeyValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'key_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeyValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KeyValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeyValue(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KeyValuesTable createAlias(String alias) {
    return $KeyValuesTable(attachedDatabase, alias);
  }
}

class KeyValue extends DataClass implements Insertable<KeyValue> {
  final String key;
  final String value;
  const KeyValue({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KeyValuesCompanion toCompanion(bool nullToAbsent) {
    return KeyValuesCompanion(key: Value(key), value: Value(value));
  }

  factory KeyValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeyValue(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KeyValue copyWith({String? key, String? value}) =>
      KeyValue(key: key ?? this.key, value: value ?? this.value);
  KeyValue copyWithCompanion(KeyValuesCompanion data) {
    return KeyValue(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeyValue(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyValue && other.key == this.key && other.value == this.value);
}

class KeyValuesCompanion extends UpdateCompanion<KeyValue> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KeyValuesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KeyValuesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KeyValue> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KeyValuesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KeyValuesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeyValuesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MorningCheckinsTable extends MorningCheckins
    with TableInfo<$MorningCheckinsTable, MorningCheckin> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MorningCheckinsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<int> energy = GeneratedColumn<int>(
    'energy',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
    'mood',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressMeta = const VerificationMeta('stress');
  @override
  late final GeneratedColumn<int> stress = GeneratedColumn<int>(
    'stress',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sorenessMeta = const VerificationMeta(
    'soreness',
  );
  @override
  late final GeneratedColumn<int> soreness = GeneratedColumn<int>(
    'soreness',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _illnessMeta = const VerificationMeta(
    'illness',
  );
  @override
  late final GeneratedColumn<String> illness = GeneratedColumn<String>(
    'illness',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alcoholPrevDayUnitsMeta =
      const VerificationMeta('alcoholPrevDayUnits');
  @override
  late final GeneratedColumn<int> alcoholPrevDayUnits = GeneratedColumn<int>(
    'alcohol_prev_day_units',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkinTimeMeta = const VerificationMeta(
    'checkinTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkinTime = GeneratedColumn<DateTime>(
    'checkin_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkinLateMeta = const VerificationMeta(
    'checkinLate',
  );
  @override
  late final GeneratedColumn<bool> checkinLate = GeneratedColumn<bool>(
    'checkin_late',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("checkin_late" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    energy,
    mood,
    stress,
    sleepQuality,
    soreness,
    illness,
    alcoholPrevDayUnits,
    checkinTime,
    checkinLate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'morning_checkins';
  @override
  VerificationContext validateIntegrity(
    Insertable<MorningCheckin> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('energy')) {
      context.handle(
        _energyMeta,
        energy.isAcceptableOrUnknown(data['energy']!, _energyMeta),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('stress')) {
      context.handle(
        _stressMeta,
        stress.isAcceptableOrUnknown(data['stress']!, _stressMeta),
      );
    }
    if (data.containsKey('sleep_quality')) {
      context.handle(
        _sleepQualityMeta,
        sleepQuality.isAcceptableOrUnknown(
          data['sleep_quality']!,
          _sleepQualityMeta,
        ),
      );
    }
    if (data.containsKey('soreness')) {
      context.handle(
        _sorenessMeta,
        soreness.isAcceptableOrUnknown(data['soreness']!, _sorenessMeta),
      );
    }
    if (data.containsKey('illness')) {
      context.handle(
        _illnessMeta,
        illness.isAcceptableOrUnknown(data['illness']!, _illnessMeta),
      );
    }
    if (data.containsKey('alcohol_prev_day_units')) {
      context.handle(
        _alcoholPrevDayUnitsMeta,
        alcoholPrevDayUnits.isAcceptableOrUnknown(
          data['alcohol_prev_day_units']!,
          _alcoholPrevDayUnitsMeta,
        ),
      );
    }
    if (data.containsKey('checkin_time')) {
      context.handle(
        _checkinTimeMeta,
        checkinTime.isAcceptableOrUnknown(
          data['checkin_time']!,
          _checkinTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checkinTimeMeta);
    }
    if (data.containsKey('checkin_late')) {
      context.handle(
        _checkinLateMeta,
        checkinLate.isAcceptableOrUnknown(
          data['checkin_late']!,
          _checkinLateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MorningCheckin map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MorningCheckin(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      energy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy'],
      ),
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood'],
      ),
      stress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress'],
      ),
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      ),
      soreness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}soreness'],
      ),
      illness: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}illness'],
      ),
      alcoholPrevDayUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alcohol_prev_day_units'],
      ),
      checkinTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}checkin_time'],
      )!,
      checkinLate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}checkin_late'],
      )!,
    );
  }

  @override
  $MorningCheckinsTable createAlias(String alias) {
    return $MorningCheckinsTable(attachedDatabase, alias);
  }
}

class MorningCheckin extends DataClass implements Insertable<MorningCheckin> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// Local date, yyyy-MM-dd.
  final String date;

  /// low=1, good=2, high=3
  final int? energy;

  /// low=1, good=2, high=3
  final int? mood;

  /// low=1, medium=2, high=3
  final int? stress;

  /// 1 (very poor) – 5 (excellent)
  final int? sleepQuality;

  /// 0 none, 1 mild, 2 moderate, 3 severe
  final int? soreness;

  /// none, mild, sick
  final String? illness;

  /// 0, 1, 2, 3, 4 (= 4+); 1 unit ≈ 10 g alcohol
  final int? alcoholPrevDayUnits;
  final DateTime checkinTime;

  /// Done after 12:00 (spec 02 §8).
  final bool checkinLate;
  const MorningCheckin({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    this.energy,
    this.mood,
    this.stress,
    this.sleepQuality,
    this.soreness,
    this.illness,
    this.alcoholPrevDayUnits,
    required this.checkinTime,
    required this.checkinLate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || energy != null) {
      map['energy'] = Variable<int>(energy);
    }
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<int>(mood);
    }
    if (!nullToAbsent || stress != null) {
      map['stress'] = Variable<int>(stress);
    }
    if (!nullToAbsent || sleepQuality != null) {
      map['sleep_quality'] = Variable<int>(sleepQuality);
    }
    if (!nullToAbsent || soreness != null) {
      map['soreness'] = Variable<int>(soreness);
    }
    if (!nullToAbsent || illness != null) {
      map['illness'] = Variable<String>(illness);
    }
    if (!nullToAbsent || alcoholPrevDayUnits != null) {
      map['alcohol_prev_day_units'] = Variable<int>(alcoholPrevDayUnits);
    }
    map['checkin_time'] = Variable<DateTime>(checkinTime);
    map['checkin_late'] = Variable<bool>(checkinLate);
    return map;
  }

  MorningCheckinsCompanion toCompanion(bool nullToAbsent) {
    return MorningCheckinsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      energy: energy == null && nullToAbsent
          ? const Value.absent()
          : Value(energy),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
      stress: stress == null && nullToAbsent
          ? const Value.absent()
          : Value(stress),
      sleepQuality: sleepQuality == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepQuality),
      soreness: soreness == null && nullToAbsent
          ? const Value.absent()
          : Value(soreness),
      illness: illness == null && nullToAbsent
          ? const Value.absent()
          : Value(illness),
      alcoholPrevDayUnits: alcoholPrevDayUnits == null && nullToAbsent
          ? const Value.absent()
          : Value(alcoholPrevDayUnits),
      checkinTime: Value(checkinTime),
      checkinLate: Value(checkinLate),
    );
  }

  factory MorningCheckin.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MorningCheckin(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      energy: serializer.fromJson<int?>(json['energy']),
      mood: serializer.fromJson<int?>(json['mood']),
      stress: serializer.fromJson<int?>(json['stress']),
      sleepQuality: serializer.fromJson<int?>(json['sleepQuality']),
      soreness: serializer.fromJson<int?>(json['soreness']),
      illness: serializer.fromJson<String?>(json['illness']),
      alcoholPrevDayUnits: serializer.fromJson<int?>(
        json['alcoholPrevDayUnits'],
      ),
      checkinTime: serializer.fromJson<DateTime>(json['checkinTime']),
      checkinLate: serializer.fromJson<bool>(json['checkinLate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'energy': serializer.toJson<int?>(energy),
      'mood': serializer.toJson<int?>(mood),
      'stress': serializer.toJson<int?>(stress),
      'sleepQuality': serializer.toJson<int?>(sleepQuality),
      'soreness': serializer.toJson<int?>(soreness),
      'illness': serializer.toJson<String?>(illness),
      'alcoholPrevDayUnits': serializer.toJson<int?>(alcoholPrevDayUnits),
      'checkinTime': serializer.toJson<DateTime>(checkinTime),
      'checkinLate': serializer.toJson<bool>(checkinLate),
    };
  }

  MorningCheckin copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    Value<int?> energy = const Value.absent(),
    Value<int?> mood = const Value.absent(),
    Value<int?> stress = const Value.absent(),
    Value<int?> sleepQuality = const Value.absent(),
    Value<int?> soreness = const Value.absent(),
    Value<String?> illness = const Value.absent(),
    Value<int?> alcoholPrevDayUnits = const Value.absent(),
    DateTime? checkinTime,
    bool? checkinLate,
  }) => MorningCheckin(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    energy: energy.present ? energy.value : this.energy,
    mood: mood.present ? mood.value : this.mood,
    stress: stress.present ? stress.value : this.stress,
    sleepQuality: sleepQuality.present ? sleepQuality.value : this.sleepQuality,
    soreness: soreness.present ? soreness.value : this.soreness,
    illness: illness.present ? illness.value : this.illness,
    alcoholPrevDayUnits: alcoholPrevDayUnits.present
        ? alcoholPrevDayUnits.value
        : this.alcoholPrevDayUnits,
    checkinTime: checkinTime ?? this.checkinTime,
    checkinLate: checkinLate ?? this.checkinLate,
  );
  MorningCheckin copyWithCompanion(MorningCheckinsCompanion data) {
    return MorningCheckin(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      energy: data.energy.present ? data.energy.value : this.energy,
      mood: data.mood.present ? data.mood.value : this.mood,
      stress: data.stress.present ? data.stress.value : this.stress,
      sleepQuality: data.sleepQuality.present
          ? data.sleepQuality.value
          : this.sleepQuality,
      soreness: data.soreness.present ? data.soreness.value : this.soreness,
      illness: data.illness.present ? data.illness.value : this.illness,
      alcoholPrevDayUnits: data.alcoholPrevDayUnits.present
          ? data.alcoholPrevDayUnits.value
          : this.alcoholPrevDayUnits,
      checkinTime: data.checkinTime.present
          ? data.checkinTime.value
          : this.checkinTime,
      checkinLate: data.checkinLate.present
          ? data.checkinLate.value
          : this.checkinLate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MorningCheckin(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('energy: $energy, ')
          ..write('mood: $mood, ')
          ..write('stress: $stress, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('soreness: $soreness, ')
          ..write('illness: $illness, ')
          ..write('alcoholPrevDayUnits: $alcoholPrevDayUnits, ')
          ..write('checkinTime: $checkinTime, ')
          ..write('checkinLate: $checkinLate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    energy,
    mood,
    stress,
    sleepQuality,
    soreness,
    illness,
    alcoholPrevDayUnits,
    checkinTime,
    checkinLate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MorningCheckin &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.energy == this.energy &&
          other.mood == this.mood &&
          other.stress == this.stress &&
          other.sleepQuality == this.sleepQuality &&
          other.soreness == this.soreness &&
          other.illness == this.illness &&
          other.alcoholPrevDayUnits == this.alcoholPrevDayUnits &&
          other.checkinTime == this.checkinTime &&
          other.checkinLate == this.checkinLate);
}

class MorningCheckinsCompanion extends UpdateCompanion<MorningCheckin> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<int?> energy;
  final Value<int?> mood;
  final Value<int?> stress;
  final Value<int?> sleepQuality;
  final Value<int?> soreness;
  final Value<String?> illness;
  final Value<int?> alcoholPrevDayUnits;
  final Value<DateTime> checkinTime;
  final Value<bool> checkinLate;
  final Value<int> rowid;
  const MorningCheckinsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.energy = const Value.absent(),
    this.mood = const Value.absent(),
    this.stress = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.soreness = const Value.absent(),
    this.illness = const Value.absent(),
    this.alcoholPrevDayUnits = const Value.absent(),
    this.checkinTime = const Value.absent(),
    this.checkinLate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MorningCheckinsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    this.energy = const Value.absent(),
    this.mood = const Value.absent(),
    this.stress = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.soreness = const Value.absent(),
    this.illness = const Value.absent(),
    this.alcoholPrevDayUnits = const Value.absent(),
    required DateTime checkinTime,
    this.checkinLate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       checkinTime = Value(checkinTime);
  static Insertable<MorningCheckin> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<int>? energy,
    Expression<int>? mood,
    Expression<int>? stress,
    Expression<int>? sleepQuality,
    Expression<int>? soreness,
    Expression<String>? illness,
    Expression<int>? alcoholPrevDayUnits,
    Expression<DateTime>? checkinTime,
    Expression<bool>? checkinLate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (energy != null) 'energy': energy,
      if (mood != null) 'mood': mood,
      if (stress != null) 'stress': stress,
      if (sleepQuality != null) 'sleep_quality': sleepQuality,
      if (soreness != null) 'soreness': soreness,
      if (illness != null) 'illness': illness,
      if (alcoholPrevDayUnits != null)
        'alcohol_prev_day_units': alcoholPrevDayUnits,
      if (checkinTime != null) 'checkin_time': checkinTime,
      if (checkinLate != null) 'checkin_late': checkinLate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MorningCheckinsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<int?>? energy,
    Value<int?>? mood,
    Value<int?>? stress,
    Value<int?>? sleepQuality,
    Value<int?>? soreness,
    Value<String?>? illness,
    Value<int?>? alcoholPrevDayUnits,
    Value<DateTime>? checkinTime,
    Value<bool>? checkinLate,
    Value<int>? rowid,
  }) {
    return MorningCheckinsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      energy: energy ?? this.energy,
      mood: mood ?? this.mood,
      stress: stress ?? this.stress,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      soreness: soreness ?? this.soreness,
      illness: illness ?? this.illness,
      alcoholPrevDayUnits: alcoholPrevDayUnits ?? this.alcoholPrevDayUnits,
      checkinTime: checkinTime ?? this.checkinTime,
      checkinLate: checkinLate ?? this.checkinLate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (energy.present) {
      map['energy'] = Variable<int>(energy.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (stress.present) {
      map['stress'] = Variable<int>(stress.value);
    }
    if (sleepQuality.present) {
      map['sleep_quality'] = Variable<int>(sleepQuality.value);
    }
    if (soreness.present) {
      map['soreness'] = Variable<int>(soreness.value);
    }
    if (illness.present) {
      map['illness'] = Variable<String>(illness.value);
    }
    if (alcoholPrevDayUnits.present) {
      map['alcohol_prev_day_units'] = Variable<int>(alcoholPrevDayUnits.value);
    }
    if (checkinTime.present) {
      map['checkin_time'] = Variable<DateTime>(checkinTime.value);
    }
    if (checkinLate.present) {
      map['checkin_late'] = Variable<bool>(checkinLate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MorningCheckinsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('energy: $energy, ')
          ..write('mood: $mood, ')
          ..write('stress: $stress, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('soreness: $soreness, ')
          ..write('illness: $illness, ')
          ..write('alcoholPrevDayUnits: $alcoholPrevDayUnits, ')
          ..write('checkinTime: $checkinTime, ')
          ..write('checkinLate: $checkinLate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CaffeineEventsTable extends CaffeineEvents
    with TableInfo<$CaffeineEventsTable, CaffeineEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CaffeineEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('coffee'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    at,
    date,
    amount,
    type,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'caffeine_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<CaffeineEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CaffeineEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CaffeineEvent(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $CaffeineEventsTable createAlias(String alias) {
    return $CaffeineEventsTable(attachedDatabase, alias);
  }
}

class CaffeineEvent extends DataClass implements Insertable<CaffeineEvent> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final DateTime at;

  /// Local date of [at], yyyy-MM-dd.
  final String date;

  /// Cups (default 1).
  final int amount;

  /// coffee, espresso, energy_drink, pre_workout, other
  final String type;
  const CaffeineEvent({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.at,
    required this.date,
    required this.amount,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['date'] = Variable<String>(date);
    map['amount'] = Variable<int>(amount);
    map['type'] = Variable<String>(type);
    return map;
  }

  CaffeineEventsCompanion toCompanion(bool nullToAbsent) {
    return CaffeineEventsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      at: Value(at),
      date: Value(date),
      amount: Value(amount),
      type: Value(type),
    );
  }

  factory CaffeineEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CaffeineEvent(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      date: serializer.fromJson<String>(json['date']),
      amount: serializer.fromJson<int>(json['amount']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'date': serializer.toJson<String>(date),
      'amount': serializer.toJson<int>(amount),
      'type': serializer.toJson<String>(type),
    };
  }

  CaffeineEvent copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    DateTime? at,
    String? date,
    int? amount,
    String? type,
  }) => CaffeineEvent(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    at: at ?? this.at,
    date: date ?? this.date,
    amount: amount ?? this.amount,
    type: type ?? this.type,
  );
  CaffeineEvent copyWithCompanion(CaffeineEventsCompanion data) {
    return CaffeineEvent(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CaffeineEvent(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, phase, id, at, date, amount, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CaffeineEvent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.at == this.at &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.type == this.type);
}

class CaffeineEventsCompanion extends UpdateCompanion<CaffeineEvent> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> date;
  final Value<int> amount;
  final Value<String> type;
  final Value<int> rowid;
  const CaffeineEventsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CaffeineEventsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required DateTime at,
    required String date,
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       at = Value(at),
       date = Value(date);
  static Insertable<CaffeineEvent> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? date,
    Expression<int>? amount,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CaffeineEventsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? date,
    Value<int>? amount,
    Value<String>? type,
    Value<int>? rowid,
  }) {
    return CaffeineEventsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      at: at ?? this.at,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CaffeineEventsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealEventsTable extends MealEvents
    with TableInfo<$MealEventsTable, MealEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<String> size = GeneratedColumn<String>(
    'size',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    at,
    date,
    size,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealEvent(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}size'],
      )!,
    );
  }

  @override
  $MealEventsTable createAlias(String alias) {
    return $MealEventsTable(attachedDatabase, alias);
  }
}

class MealEvent extends DataClass implements Insertable<MealEvent> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final DateTime at;

  /// Local date of [at], yyyy-MM-dd.
  final String date;

  /// snack, meal
  final String size;
  const MealEvent({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.at,
    required this.date,
    required this.size,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['date'] = Variable<String>(date);
    map['size'] = Variable<String>(size);
    return map;
  }

  MealEventsCompanion toCompanion(bool nullToAbsent) {
    return MealEventsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      at: Value(at),
      date: Value(date),
      size: Value(size),
    );
  }

  factory MealEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealEvent(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      date: serializer.fromJson<String>(json['date']),
      size: serializer.fromJson<String>(json['size']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'date': serializer.toJson<String>(date),
      'size': serializer.toJson<String>(size),
    };
  }

  MealEvent copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    DateTime? at,
    String? date,
    String? size,
  }) => MealEvent(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    at: at ?? this.at,
    date: date ?? this.date,
    size: size ?? this.size,
  );
  MealEvent copyWithCompanion(MealEventsCompanion data) {
    return MealEvent(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      date: data.date.present ? data.date.value : this.date,
      size: data.size.present ? data.size.value : this.size,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealEvent(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('date: $date, ')
          ..write('size: $size')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, phase, id, at, date, size);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealEvent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.at == this.at &&
          other.date == this.date &&
          other.size == this.size);
}

class MealEventsCompanion extends UpdateCompanion<MealEvent> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> date;
  final Value<String> size;
  final Value<int> rowid;
  const MealEventsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.date = const Value.absent(),
    this.size = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealEventsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required DateTime at,
    required String date,
    required String size,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       at = Value(at),
       date = Value(date),
       size = Value(size);
  static Insertable<MealEvent> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? date,
    Expression<String>? size,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (date != null) 'date': date,
      if (size != null) 'size': size,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealEventsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? date,
    Value<String>? size,
    Value<int>? rowid,
  }) {
    return MealEventsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      at: at ?? this.at,
      date: date ?? this.date,
      size: size ?? this.size,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (size.present) {
      map['size'] = Variable<String>(size.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealEventsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('date: $date, ')
          ..write('size: $size, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EveningCheckinsTable extends EveningCheckins
    with TableInfo<$EveningCheckinsTable, EveningCheckin> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EveningCheckinsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _proteinTargetHitMeta = const VerificationMeta(
    'proteinTargetHit',
  );
  @override
  late final GeneratedColumn<String> proteinTargetHit = GeneratedColumn<String>(
    'protein_target_hit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinTargetGMeta = const VerificationMeta(
    'proteinTargetG',
  );
  @override
  late final GeneratedColumn<int> proteinTargetG = GeneratedColumn<int>(
    'protein_target_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkinTimeMeta = const VerificationMeta(
    'checkinTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkinTime = GeneratedColumn<DateTime>(
    'checkin_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('app'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    proteinTargetHit,
    proteinTargetG,
    notes,
    checkinTime,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evening_checkins';
  @override
  VerificationContext validateIntegrity(
    Insertable<EveningCheckin> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('protein_target_hit')) {
      context.handle(
        _proteinTargetHitMeta,
        proteinTargetHit.isAcceptableOrUnknown(
          data['protein_target_hit']!,
          _proteinTargetHitMeta,
        ),
      );
    }
    if (data.containsKey('protein_target_g')) {
      context.handle(
        _proteinTargetGMeta,
        proteinTargetG.isAcceptableOrUnknown(
          data['protein_target_g']!,
          _proteinTargetGMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('checkin_time')) {
      context.handle(
        _checkinTimeMeta,
        checkinTime.isAcceptableOrUnknown(
          data['checkin_time']!,
          _checkinTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checkinTimeMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EveningCheckin map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EveningCheckin(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      proteinTargetHit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protein_target_hit'],
      ),
      proteinTargetG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_target_g'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      checkinTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}checkin_time'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $EveningCheckinsTable createAlias(String alias) {
    return $EveningCheckinsTable(attachedDatabase, alias);
  }
}

class EveningCheckin extends DataClass implements Insertable<EveningCheckin> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// The day the answers are about, yyyy-MM-dd.
  final String date;

  /// yes, partly, no
  final String? proteinTargetHit;

  /// The target shown when answering (factor × 7-day bodyweight, rounded to
  /// 5 g); null when there was no 7-day average.
  final int? proteinTargetG;
  final String? notes;
  final DateTime checkinTime;

  /// app, notification
  final String source;
  const EveningCheckin({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    this.proteinTargetHit,
    this.proteinTargetG,
    this.notes,
    required this.checkinTime,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || proteinTargetHit != null) {
      map['protein_target_hit'] = Variable<String>(proteinTargetHit);
    }
    if (!nullToAbsent || proteinTargetG != null) {
      map['protein_target_g'] = Variable<int>(proteinTargetG);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['checkin_time'] = Variable<DateTime>(checkinTime);
    map['source'] = Variable<String>(source);
    return map;
  }

  EveningCheckinsCompanion toCompanion(bool nullToAbsent) {
    return EveningCheckinsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      proteinTargetHit: proteinTargetHit == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinTargetHit),
      proteinTargetG: proteinTargetG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinTargetG),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      checkinTime: Value(checkinTime),
      source: Value(source),
    );
  }

  factory EveningCheckin.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EveningCheckin(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      proteinTargetHit: serializer.fromJson<String?>(json['proteinTargetHit']),
      proteinTargetG: serializer.fromJson<int?>(json['proteinTargetG']),
      notes: serializer.fromJson<String?>(json['notes']),
      checkinTime: serializer.fromJson<DateTime>(json['checkinTime']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'proteinTargetHit': serializer.toJson<String?>(proteinTargetHit),
      'proteinTargetG': serializer.toJson<int?>(proteinTargetG),
      'notes': serializer.toJson<String?>(notes),
      'checkinTime': serializer.toJson<DateTime>(checkinTime),
      'source': serializer.toJson<String>(source),
    };
  }

  EveningCheckin copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    Value<String?> proteinTargetHit = const Value.absent(),
    Value<int?> proteinTargetG = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? checkinTime,
    String? source,
  }) => EveningCheckin(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    proteinTargetHit: proteinTargetHit.present
        ? proteinTargetHit.value
        : this.proteinTargetHit,
    proteinTargetG: proteinTargetG.present
        ? proteinTargetG.value
        : this.proteinTargetG,
    notes: notes.present ? notes.value : this.notes,
    checkinTime: checkinTime ?? this.checkinTime,
    source: source ?? this.source,
  );
  EveningCheckin copyWithCompanion(EveningCheckinsCompanion data) {
    return EveningCheckin(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      proteinTargetHit: data.proteinTargetHit.present
          ? data.proteinTargetHit.value
          : this.proteinTargetHit,
      proteinTargetG: data.proteinTargetG.present
          ? data.proteinTargetG.value
          : this.proteinTargetG,
      notes: data.notes.present ? data.notes.value : this.notes,
      checkinTime: data.checkinTime.present
          ? data.checkinTime.value
          : this.checkinTime,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EveningCheckin(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('proteinTargetHit: $proteinTargetHit, ')
          ..write('proteinTargetG: $proteinTargetG, ')
          ..write('notes: $notes, ')
          ..write('checkinTime: $checkinTime, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    proteinTargetHit,
    proteinTargetG,
    notes,
    checkinTime,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EveningCheckin &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.proteinTargetHit == this.proteinTargetHit &&
          other.proteinTargetG == this.proteinTargetG &&
          other.notes == this.notes &&
          other.checkinTime == this.checkinTime &&
          other.source == this.source);
}

class EveningCheckinsCompanion extends UpdateCompanion<EveningCheckin> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<String?> proteinTargetHit;
  final Value<int?> proteinTargetG;
  final Value<String?> notes;
  final Value<DateTime> checkinTime;
  final Value<String> source;
  final Value<int> rowid;
  const EveningCheckinsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.proteinTargetHit = const Value.absent(),
    this.proteinTargetG = const Value.absent(),
    this.notes = const Value.absent(),
    this.checkinTime = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EveningCheckinsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    this.proteinTargetHit = const Value.absent(),
    this.proteinTargetG = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime checkinTime,
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       checkinTime = Value(checkinTime);
  static Insertable<EveningCheckin> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<String>? proteinTargetHit,
    Expression<int>? proteinTargetG,
    Expression<String>? notes,
    Expression<DateTime>? checkinTime,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (proteinTargetHit != null) 'protein_target_hit': proteinTargetHit,
      if (proteinTargetG != null) 'protein_target_g': proteinTargetG,
      if (notes != null) 'notes': notes,
      if (checkinTime != null) 'checkin_time': checkinTime,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EveningCheckinsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<String?>? proteinTargetHit,
    Value<int?>? proteinTargetG,
    Value<String?>? notes,
    Value<DateTime>? checkinTime,
    Value<String>? source,
    Value<int>? rowid,
  }) {
    return EveningCheckinsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      proteinTargetHit: proteinTargetHit ?? this.proteinTargetHit,
      proteinTargetG: proteinTargetG ?? this.proteinTargetG,
      notes: notes ?? this.notes,
      checkinTime: checkinTime ?? this.checkinTime,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (proteinTargetHit.present) {
      map['protein_target_hit'] = Variable<String>(proteinTargetHit.value);
    }
    if (proteinTargetG.present) {
      map['protein_target_g'] = Variable<int>(proteinTargetG.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (checkinTime.present) {
      map['checkin_time'] = Variable<DateTime>(checkinTime.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EveningCheckinsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('proteinTargetHit: $proteinTargetHit, ')
          ..write('proteinTargetG: $proteinTargetG, ')
          ..write('notes: $notes, ')
          ..write('checkinTime: $checkinTime, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SupplementIntakesTable extends SupplementIntakes
    with TableInfo<$SupplementIntakesTable, SupplementIntake> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplementIntakesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eveningCheckinIdMeta = const VerificationMeta(
    'eveningCheckinId',
  );
  @override
  late final GeneratedColumn<String> eveningCheckinId = GeneratedColumn<String>(
    'evening_checkin_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES evening_checkins (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplementIdMeta = const VerificationMeta(
    'supplementId',
  );
  @override
  late final GeneratedColumn<String> supplementId = GeneratedColumn<String>(
    'supplement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<double> dose = GeneratedColumn<double>(
    'dose',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenMeta = const VerificationMeta('taken');
  @override
  late final GeneratedColumn<bool> taken = GeneratedColumn<bool>(
    'taken',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("taken" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    eveningCheckinId,
    date,
    supplementId,
    name,
    dose,
    unit,
    taken,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplement_intakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplementIntake> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('evening_checkin_id')) {
      context.handle(
        _eveningCheckinIdMeta,
        eveningCheckinId.isAcceptableOrUnknown(
          data['evening_checkin_id']!,
          _eveningCheckinIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eveningCheckinIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('supplement_id')) {
      context.handle(
        _supplementIdMeta,
        supplementId.isAcceptableOrUnknown(
          data['supplement_id']!,
          _supplementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_supplementIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('taken')) {
      context.handle(
        _takenMeta,
        taken.isAcceptableOrUnknown(data['taken']!, _takenMeta),
      );
    } else if (isInserting) {
      context.missing(_takenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplementIntake map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplementIntake(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      eveningCheckinId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evening_checkin_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      supplementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplement_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      taken: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}taken'],
      )!,
    );
  }

  @override
  $SupplementIntakesTable createAlias(String alias) {
    return $SupplementIntakesTable(attachedDatabase, alias);
  }
}

class SupplementIntake extends DataClass
    implements Insertable<SupplementIntake> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;
  final String eveningCheckinId;
  final String date;
  final String supplementId;
  final String name;
  final double? dose;
  final String? unit;
  final bool taken;
  const SupplementIntake({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.eveningCheckinId,
    required this.date,
    required this.supplementId,
    required this.name,
    this.dose,
    this.unit,
    required this.taken,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['evening_checkin_id'] = Variable<String>(eveningCheckinId);
    map['date'] = Variable<String>(date);
    map['supplement_id'] = Variable<String>(supplementId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || dose != null) {
      map['dose'] = Variable<double>(dose);
    }
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    map['taken'] = Variable<bool>(taken);
    return map;
  }

  SupplementIntakesCompanion toCompanion(bool nullToAbsent) {
    return SupplementIntakesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      eveningCheckinId: Value(eveningCheckinId),
      date: Value(date),
      supplementId: Value(supplementId),
      name: Value(name),
      dose: dose == null && nullToAbsent ? const Value.absent() : Value(dose),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      taken: Value(taken),
    );
  }

  factory SupplementIntake.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplementIntake(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      eveningCheckinId: serializer.fromJson<String>(json['eveningCheckinId']),
      date: serializer.fromJson<String>(json['date']),
      supplementId: serializer.fromJson<String>(json['supplementId']),
      name: serializer.fromJson<String>(json['name']),
      dose: serializer.fromJson<double?>(json['dose']),
      unit: serializer.fromJson<String?>(json['unit']),
      taken: serializer.fromJson<bool>(json['taken']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'eveningCheckinId': serializer.toJson<String>(eveningCheckinId),
      'date': serializer.toJson<String>(date),
      'supplementId': serializer.toJson<String>(supplementId),
      'name': serializer.toJson<String>(name),
      'dose': serializer.toJson<double?>(dose),
      'unit': serializer.toJson<String?>(unit),
      'taken': serializer.toJson<bool>(taken),
    };
  }

  SupplementIntake copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? eveningCheckinId,
    String? date,
    String? supplementId,
    String? name,
    Value<double?> dose = const Value.absent(),
    Value<String?> unit = const Value.absent(),
    bool? taken,
  }) => SupplementIntake(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    eveningCheckinId: eveningCheckinId ?? this.eveningCheckinId,
    date: date ?? this.date,
    supplementId: supplementId ?? this.supplementId,
    name: name ?? this.name,
    dose: dose.present ? dose.value : this.dose,
    unit: unit.present ? unit.value : this.unit,
    taken: taken ?? this.taken,
  );
  SupplementIntake copyWithCompanion(SupplementIntakesCompanion data) {
    return SupplementIntake(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      eveningCheckinId: data.eveningCheckinId.present
          ? data.eveningCheckinId.value
          : this.eveningCheckinId,
      date: data.date.present ? data.date.value : this.date,
      supplementId: data.supplementId.present
          ? data.supplementId.value
          : this.supplementId,
      name: data.name.present ? data.name.value : this.name,
      dose: data.dose.present ? data.dose.value : this.dose,
      unit: data.unit.present ? data.unit.value : this.unit,
      taken: data.taken.present ? data.taken.value : this.taken,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplementIntake(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('eveningCheckinId: $eveningCheckinId, ')
          ..write('date: $date, ')
          ..write('supplementId: $supplementId, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('taken: $taken')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    eveningCheckinId,
    date,
    supplementId,
    name,
    dose,
    unit,
    taken,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplementIntake &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.eveningCheckinId == this.eveningCheckinId &&
          other.date == this.date &&
          other.supplementId == this.supplementId &&
          other.name == this.name &&
          other.dose == this.dose &&
          other.unit == this.unit &&
          other.taken == this.taken);
}

class SupplementIntakesCompanion extends UpdateCompanion<SupplementIntake> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> eveningCheckinId;
  final Value<String> date;
  final Value<String> supplementId;
  final Value<String> name;
  final Value<double?> dose;
  final Value<String?> unit;
  final Value<bool> taken;
  final Value<int> rowid;
  const SupplementIntakesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.eveningCheckinId = const Value.absent(),
    this.date = const Value.absent(),
    this.supplementId = const Value.absent(),
    this.name = const Value.absent(),
    this.dose = const Value.absent(),
    this.unit = const Value.absent(),
    this.taken = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SupplementIntakesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String eveningCheckinId,
    required String date,
    required String supplementId,
    required String name,
    this.dose = const Value.absent(),
    this.unit = const Value.absent(),
    required bool taken,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       eveningCheckinId = Value(eveningCheckinId),
       date = Value(date),
       supplementId = Value(supplementId),
       name = Value(name),
       taken = Value(taken);
  static Insertable<SupplementIntake> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? eveningCheckinId,
    Expression<String>? date,
    Expression<String>? supplementId,
    Expression<String>? name,
    Expression<double>? dose,
    Expression<String>? unit,
    Expression<bool>? taken,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (eveningCheckinId != null) 'evening_checkin_id': eveningCheckinId,
      if (date != null) 'date': date,
      if (supplementId != null) 'supplement_id': supplementId,
      if (name != null) 'name': name,
      if (dose != null) 'dose': dose,
      if (unit != null) 'unit': unit,
      if (taken != null) 'taken': taken,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SupplementIntakesCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? eveningCheckinId,
    Value<String>? date,
    Value<String>? supplementId,
    Value<String>? name,
    Value<double?>? dose,
    Value<String?>? unit,
    Value<bool>? taken,
    Value<int>? rowid,
  }) {
    return SupplementIntakesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      eveningCheckinId: eveningCheckinId ?? this.eveningCheckinId,
      date: date ?? this.date,
      supplementId: supplementId ?? this.supplementId,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      unit: unit ?? this.unit,
      taken: taken ?? this.taken,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eveningCheckinId.present) {
      map['evening_checkin_id'] = Variable<String>(eveningCheckinId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (supplementId.present) {
      map['supplement_id'] = Variable<String>(supplementId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dose.present) {
      map['dose'] = Variable<double>(dose.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (taken.present) {
      map['taken'] = Variable<bool>(taken.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupplementIntakesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('eveningCheckinId: $eveningCheckinId, ')
          ..write('date: $date, ')
          ..write('supplementId: $supplementId, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('taken: $taken, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MissedSessionsTable extends MissedSessions
    with TableInfo<$MissedSessionsTable, MissedSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MissedSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _plannedDayMeta = const VerificationMeta(
    'plannedDay',
  );
  @override
  late final GeneratedColumn<String> plannedDay = GeneratedColumn<String>(
    'planned_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    plannedDay,
    reason,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'missed_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<MissedSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('planned_day')) {
      context.handle(
        _plannedDayMeta,
        plannedDay.isAcceptableOrUnknown(data['planned_day']!, _plannedDayMeta),
      );
    } else if (isInserting) {
      context.missing(_plannedDayMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MissedSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MissedSession(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      plannedDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_day'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $MissedSessionsTable createAlias(String alias) {
    return $MissedSessionsTable(attachedDatabase, alias);
  }
}

class MissedSession extends DataClass implements Insertable<MissedSession> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// The training day that was missed, yyyy-MM-dd.
  final String date;

  /// engine TrainingDay name
  final String plannedDay;

  /// tired, no_time_work, travel, injury_pain, illness, social_event,
  /// low_motivation, gym_closed_crowded, planned_rest, other
  final String? reason;
  final String? note;
  const MissedSession({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    required this.plannedDay,
    this.reason,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['planned_day'] = Variable<String>(plannedDay);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  MissedSessionsCompanion toCompanion(bool nullToAbsent) {
    return MissedSessionsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      plannedDay: Value(plannedDay),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory MissedSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MissedSession(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      plannedDay: serializer.fromJson<String>(json['plannedDay']),
      reason: serializer.fromJson<String?>(json['reason']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'plannedDay': serializer.toJson<String>(plannedDay),
      'reason': serializer.toJson<String?>(reason),
      'note': serializer.toJson<String?>(note),
    };
  }

  MissedSession copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    String? plannedDay,
    Value<String?> reason = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => MissedSession(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    plannedDay: plannedDay ?? this.plannedDay,
    reason: reason.present ? reason.value : this.reason,
    note: note.present ? note.value : this.note,
  );
  MissedSession copyWithCompanion(MissedSessionsCompanion data) {
    return MissedSession(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      plannedDay: data.plannedDay.present
          ? data.plannedDay.value
          : this.plannedDay,
      reason: data.reason.present ? data.reason.value : this.reason,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MissedSession(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('plannedDay: $plannedDay, ')
          ..write('reason: $reason, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    plannedDay,
    reason,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MissedSession &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.plannedDay == this.plannedDay &&
          other.reason == this.reason &&
          other.note == this.note);
}

class MissedSessionsCompanion extends UpdateCompanion<MissedSession> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<String> plannedDay;
  final Value<String?> reason;
  final Value<String?> note;
  final Value<int> rowid;
  const MissedSessionsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.plannedDay = const Value.absent(),
    this.reason = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MissedSessionsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    required String plannedDay,
    this.reason = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       plannedDay = Value(plannedDay);
  static Insertable<MissedSession> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<String>? plannedDay,
    Expression<String>? reason,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (plannedDay != null) 'planned_day': plannedDay,
      if (reason != null) 'reason': reason,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MissedSessionsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<String>? plannedDay,
    Value<String?>? reason,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return MissedSessionsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      plannedDay: plannedDay ?? this.plannedDay,
      reason: reason ?? this.reason,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (plannedDay.present) {
      map['planned_day'] = Variable<String>(plannedDay.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MissedSessionsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('plannedDay: $plannedDay, ')
          ..write('reason: $reason, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthRecordsTable extends HealthRecords
    with TableInfo<$HealthRecordsTable, HealthRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    type,
    startAt,
    endAt,
    value,
    unit,
    origin,
    date,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endAtMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthRecord(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $HealthRecordsTable createAlias(String alias) {
    return $HealthRecordsTable(attachedDatabase, alias);
  }
}

class HealthRecord extends DataClass implements Insertable<HealthRecord> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;

  /// `<record id>|<type>|<start in ms>`; for steps `steps|<origin>|<date>`.
  final String id;

  /// `health` package type name: WEIGHT, BODY_FAT_PERCENTAGE, LEAN_BODY_MASS,
  /// SLEEP_SESSION, SLEEP_AWAKE/LIGHT/DEEP/REM/…, RESTING_HEART_RATE,
  /// HEART_RATE_VARIABILITY_RMSSD, HEART_RATE, STEPS.
  final String type;
  final DateTime startAt;
  final DateTime endAt;
  final double value;

  /// KILOGRAM, PERCENT, MINUTE, BEATS_PER_MINUTE, MILLISECOND, COUNT
  final String unit;

  /// Data origin: the package name of the app that wrote the record, so
  /// Renpho and Fitbit values are never mixed (spec 04 §6).
  final String origin;

  /// Local date of [startAt], yyyy-MM-dd.
  final String date;
  const HealthRecord({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.type,
    required this.startAt,
    required this.endAt,
    required this.value,
    required this.unit,
    required this.origin,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['start_at'] = Variable<DateTime>(startAt);
    map['end_at'] = Variable<DateTime>(endAt);
    map['value'] = Variable<double>(value);
    map['unit'] = Variable<String>(unit);
    map['origin'] = Variable<String>(origin);
    map['date'] = Variable<String>(date);
    return map;
  }

  HealthRecordsCompanion toCompanion(bool nullToAbsent) {
    return HealthRecordsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      type: Value(type),
      startAt: Value(startAt),
      endAt: Value(endAt),
      value: Value(value),
      unit: Value(unit),
      origin: Value(origin),
      date: Value(date),
    );
  }

  factory HealthRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthRecord(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      value: serializer.fromJson<double>(json['value']),
      unit: serializer.fromJson<String>(json['unit']),
      origin: serializer.fromJson<String>(json['origin']),
      date: serializer.fromJson<String>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime>(endAt),
      'value': serializer.toJson<double>(value),
      'unit': serializer.toJson<String>(unit),
      'origin': serializer.toJson<String>(origin),
      'date': serializer.toJson<String>(date),
    };
  }

  HealthRecord copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? type,
    DateTime? startAt,
    DateTime? endAt,
    double? value,
    String? unit,
    String? origin,
    String? date,
  }) => HealthRecord(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    type: type ?? this.type,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    value: value ?? this.value,
    unit: unit ?? this.unit,
    origin: origin ?? this.origin,
    date: date ?? this.date,
  );
  HealthRecord copyWithCompanion(HealthRecordsCompanion data) {
    return HealthRecord(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      value: data.value.present ? data.value.value : this.value,
      unit: data.unit.present ? data.unit.value : this.unit,
      origin: data.origin.present ? data.origin.value : this.origin,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecord(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('origin: $origin, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    type,
    startAt,
    endAt,
    value,
    unit,
    origin,
    date,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthRecord &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.type == this.type &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.value == this.value &&
          other.unit == this.unit &&
          other.origin == this.origin &&
          other.date == this.date);
}

class HealthRecordsCompanion extends UpdateCompanion<HealthRecord> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> type;
  final Value<DateTime> startAt;
  final Value<DateTime> endAt;
  final Value<double> value;
  final Value<String> unit;
  final Value<String> origin;
  final Value<String> date;
  final Value<int> rowid;
  const HealthRecordsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.value = const Value.absent(),
    this.unit = const Value.absent(),
    this.origin = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthRecordsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String type,
    required DateTime startAt,
    required DateTime endAt,
    required double value,
    required String unit,
    required String origin,
    required String date,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       type = Value(type),
       startAt = Value(startAt),
       endAt = Value(endAt),
       value = Value(value),
       unit = Value(unit),
       origin = Value(origin),
       date = Value(date);
  static Insertable<HealthRecord> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? type,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<double>? value,
    Expression<String>? unit,
    Expression<String>? origin,
    Expression<String>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (value != null) 'value': value,
      if (unit != null) 'unit': unit,
      if (origin != null) 'origin': origin,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthRecordsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? type,
    Value<DateTime>? startAt,
    Value<DateTime>? endAt,
    Value<double>? value,
    Value<String>? unit,
    Value<String>? origin,
    Value<String>? date,
    Value<int>? rowid,
  }) {
    return HealthRecordsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      type: type ?? this.type,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      origin: origin ?? this.origin,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecordsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('origin: $origin, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RenphoMeasurementsTable extends RenphoMeasurements
    with TableInfo<$RenphoMeasurementsTable, RenphoMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RenphoMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bmiMeta = const VerificationMeta('bmi');
  @override
  late final GeneratedColumn<double> bmi = GeneratedColumn<double>(
    'bmi',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyFatPctMeta = const VerificationMeta(
    'bodyFatPct',
  );
  @override
  late final GeneratedColumn<double> bodyFatPct = GeneratedColumn<double>(
    'body_fat_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatFreeMassKgMeta = const VerificationMeta(
    'fatFreeMassKg',
  );
  @override
  late final GeneratedColumn<double> fatFreeMassKg = GeneratedColumn<double>(
    'fat_free_mass_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subcutaneousFatPctMeta =
      const VerificationMeta('subcutaneousFatPct');
  @override
  late final GeneratedColumn<double> subcutaneousFatPct =
      GeneratedColumn<double>(
        'subcutaneous_fat_pct',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _visceralFatMeta = const VerificationMeta(
    'visceralFat',
  );
  @override
  late final GeneratedColumn<double> visceralFat = GeneratedColumn<double>(
    'visceral_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyWaterPctMeta = const VerificationMeta(
    'bodyWaterPct',
  );
  @override
  late final GeneratedColumn<double> bodyWaterPct = GeneratedColumn<double>(
    'body_water_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skeletalMusclePctMeta = const VerificationMeta(
    'skeletalMusclePct',
  );
  @override
  late final GeneratedColumn<double> skeletalMusclePct =
      GeneratedColumn<double>(
        'skeletal_muscle_pct',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _muscleMassKgMeta = const VerificationMeta(
    'muscleMassKg',
  );
  @override
  late final GeneratedColumn<double> muscleMassKg = GeneratedColumn<double>(
    'muscle_mass_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boneMassKgMeta = const VerificationMeta(
    'boneMassKg',
  );
  @override
  late final GeneratedColumn<double> boneMassKg = GeneratedColumn<double>(
    'bone_mass_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinPctMeta = const VerificationMeta(
    'proteinPct',
  );
  @override
  late final GeneratedColumn<double> proteinPct = GeneratedColumn<double>(
    'protein_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bmrKcalMeta = const VerificationMeta(
    'bmrKcal',
  );
  @override
  late final GeneratedColumn<double> bmrKcal = GeneratedColumn<double>(
    'bmr_kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metabolicAgeMeta = const VerificationMeta(
    'metabolicAge',
  );
  @override
  late final GeneratedColumn<double> metabolicAge = GeneratedColumn<double>(
    'metabolic_age',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawMeta = const VerificationMeta('raw');
  @override
  late final GeneratedColumn<String> raw = GeneratedColumn<String>(
    'raw',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    measuredAt,
    date,
    weightKg,
    bmi,
    bodyFatPct,
    fatFreeMassKg,
    subcutaneousFatPct,
    visceralFat,
    bodyWaterPct,
    skeletalMusclePct,
    muscleMassKg,
    boneMassKg,
    proteinPct,
    bmrKcal,
    metabolicAge,
    raw,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'renpho_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<RenphoMeasurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('bmi')) {
      context.handle(
        _bmiMeta,
        bmi.isAcceptableOrUnknown(data['bmi']!, _bmiMeta),
      );
    }
    if (data.containsKey('body_fat_pct')) {
      context.handle(
        _bodyFatPctMeta,
        bodyFatPct.isAcceptableOrUnknown(
          data['body_fat_pct']!,
          _bodyFatPctMeta,
        ),
      );
    }
    if (data.containsKey('fat_free_mass_kg')) {
      context.handle(
        _fatFreeMassKgMeta,
        fatFreeMassKg.isAcceptableOrUnknown(
          data['fat_free_mass_kg']!,
          _fatFreeMassKgMeta,
        ),
      );
    }
    if (data.containsKey('subcutaneous_fat_pct')) {
      context.handle(
        _subcutaneousFatPctMeta,
        subcutaneousFatPct.isAcceptableOrUnknown(
          data['subcutaneous_fat_pct']!,
          _subcutaneousFatPctMeta,
        ),
      );
    }
    if (data.containsKey('visceral_fat')) {
      context.handle(
        _visceralFatMeta,
        visceralFat.isAcceptableOrUnknown(
          data['visceral_fat']!,
          _visceralFatMeta,
        ),
      );
    }
    if (data.containsKey('body_water_pct')) {
      context.handle(
        _bodyWaterPctMeta,
        bodyWaterPct.isAcceptableOrUnknown(
          data['body_water_pct']!,
          _bodyWaterPctMeta,
        ),
      );
    }
    if (data.containsKey('skeletal_muscle_pct')) {
      context.handle(
        _skeletalMusclePctMeta,
        skeletalMusclePct.isAcceptableOrUnknown(
          data['skeletal_muscle_pct']!,
          _skeletalMusclePctMeta,
        ),
      );
    }
    if (data.containsKey('muscle_mass_kg')) {
      context.handle(
        _muscleMassKgMeta,
        muscleMassKg.isAcceptableOrUnknown(
          data['muscle_mass_kg']!,
          _muscleMassKgMeta,
        ),
      );
    }
    if (data.containsKey('bone_mass_kg')) {
      context.handle(
        _boneMassKgMeta,
        boneMassKg.isAcceptableOrUnknown(
          data['bone_mass_kg']!,
          _boneMassKgMeta,
        ),
      );
    }
    if (data.containsKey('protein_pct')) {
      context.handle(
        _proteinPctMeta,
        proteinPct.isAcceptableOrUnknown(data['protein_pct']!, _proteinPctMeta),
      );
    }
    if (data.containsKey('bmr_kcal')) {
      context.handle(
        _bmrKcalMeta,
        bmrKcal.isAcceptableOrUnknown(data['bmr_kcal']!, _bmrKcalMeta),
      );
    }
    if (data.containsKey('metabolic_age')) {
      context.handle(
        _metabolicAgeMeta,
        metabolicAge.isAcceptableOrUnknown(
          data['metabolic_age']!,
          _metabolicAgeMeta,
        ),
      );
    }
    if (data.containsKey('raw')) {
      context.handle(
        _rawMeta,
        raw.isAcceptableOrUnknown(data['raw']!, _rawMeta),
      );
    } else if (isInserting) {
      context.missing(_rawMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {measuredAt};
  @override
  RenphoMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RenphoMeasurement(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      bmi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bmi'],
      ),
      bodyFatPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_fat_pct'],
      ),
      fatFreeMassKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_free_mass_kg'],
      ),
      subcutaneousFatPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subcutaneous_fat_pct'],
      ),
      visceralFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}visceral_fat'],
      ),
      bodyWaterPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_water_pct'],
      ),
      skeletalMusclePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}skeletal_muscle_pct'],
      ),
      muscleMassKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}muscle_mass_kg'],
      ),
      boneMassKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bone_mass_kg'],
      ),
      proteinPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_pct'],
      ),
      bmrKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bmr_kcal'],
      ),
      metabolicAge: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}metabolic_age'],
      ),
      raw: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw'],
      )!,
    );
  }

  @override
  $RenphoMeasurementsTable createAlias(String alias) {
    return $RenphoMeasurementsTable(attachedDatabase, alias);
  }
}

class RenphoMeasurement extends DataClass
    implements Insertable<RenphoMeasurement> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final DateTime measuredAt;

  /// Local date of [measuredAt], yyyy-MM-dd.
  final String date;
  final double? weightKg;
  final double? bmi;
  final double? bodyFatPct;
  final double? fatFreeMassKg;
  final double? subcutaneousFatPct;
  final double? visceralFat;
  final double? bodyWaterPct;
  final double? skeletalMusclePct;
  final double? muscleMassKg;
  final double? boneMassKg;
  final double? proteinPct;
  final double? bmrKcal;
  final double? metabolicAge;

  /// The original row as JSON (header → cell), so columns the importer
  /// doesn't know are kept too.
  final String raw;
  const RenphoMeasurement({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.measuredAt,
    required this.date,
    this.weightKg,
    this.bmi,
    this.bodyFatPct,
    this.fatFreeMassKg,
    this.subcutaneousFatPct,
    this.visceralFat,
    this.bodyWaterPct,
    this.skeletalMusclePct,
    this.muscleMassKg,
    this.boneMassKg,
    this.proteinPct,
    this.bmrKcal,
    this.metabolicAge,
    required this.raw,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['measured_at'] = Variable<DateTime>(measuredAt);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || bmi != null) {
      map['bmi'] = Variable<double>(bmi);
    }
    if (!nullToAbsent || bodyFatPct != null) {
      map['body_fat_pct'] = Variable<double>(bodyFatPct);
    }
    if (!nullToAbsent || fatFreeMassKg != null) {
      map['fat_free_mass_kg'] = Variable<double>(fatFreeMassKg);
    }
    if (!nullToAbsent || subcutaneousFatPct != null) {
      map['subcutaneous_fat_pct'] = Variable<double>(subcutaneousFatPct);
    }
    if (!nullToAbsent || visceralFat != null) {
      map['visceral_fat'] = Variable<double>(visceralFat);
    }
    if (!nullToAbsent || bodyWaterPct != null) {
      map['body_water_pct'] = Variable<double>(bodyWaterPct);
    }
    if (!nullToAbsent || skeletalMusclePct != null) {
      map['skeletal_muscle_pct'] = Variable<double>(skeletalMusclePct);
    }
    if (!nullToAbsent || muscleMassKg != null) {
      map['muscle_mass_kg'] = Variable<double>(muscleMassKg);
    }
    if (!nullToAbsent || boneMassKg != null) {
      map['bone_mass_kg'] = Variable<double>(boneMassKg);
    }
    if (!nullToAbsent || proteinPct != null) {
      map['protein_pct'] = Variable<double>(proteinPct);
    }
    if (!nullToAbsent || bmrKcal != null) {
      map['bmr_kcal'] = Variable<double>(bmrKcal);
    }
    if (!nullToAbsent || metabolicAge != null) {
      map['metabolic_age'] = Variable<double>(metabolicAge);
    }
    map['raw'] = Variable<String>(raw);
    return map;
  }

  RenphoMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return RenphoMeasurementsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      measuredAt: Value(measuredAt),
      date: Value(date),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      bmi: bmi == null && nullToAbsent ? const Value.absent() : Value(bmi),
      bodyFatPct: bodyFatPct == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyFatPct),
      fatFreeMassKg: fatFreeMassKg == null && nullToAbsent
          ? const Value.absent()
          : Value(fatFreeMassKg),
      subcutaneousFatPct: subcutaneousFatPct == null && nullToAbsent
          ? const Value.absent()
          : Value(subcutaneousFatPct),
      visceralFat: visceralFat == null && nullToAbsent
          ? const Value.absent()
          : Value(visceralFat),
      bodyWaterPct: bodyWaterPct == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyWaterPct),
      skeletalMusclePct: skeletalMusclePct == null && nullToAbsent
          ? const Value.absent()
          : Value(skeletalMusclePct),
      muscleMassKg: muscleMassKg == null && nullToAbsent
          ? const Value.absent()
          : Value(muscleMassKg),
      boneMassKg: boneMassKg == null && nullToAbsent
          ? const Value.absent()
          : Value(boneMassKg),
      proteinPct: proteinPct == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinPct),
      bmrKcal: bmrKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(bmrKcal),
      metabolicAge: metabolicAge == null && nullToAbsent
          ? const Value.absent()
          : Value(metabolicAge),
      raw: Value(raw),
    );
  }

  factory RenphoMeasurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RenphoMeasurement(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
      date: serializer.fromJson<String>(json['date']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      bmi: serializer.fromJson<double?>(json['bmi']),
      bodyFatPct: serializer.fromJson<double?>(json['bodyFatPct']),
      fatFreeMassKg: serializer.fromJson<double?>(json['fatFreeMassKg']),
      subcutaneousFatPct: serializer.fromJson<double?>(
        json['subcutaneousFatPct'],
      ),
      visceralFat: serializer.fromJson<double?>(json['visceralFat']),
      bodyWaterPct: serializer.fromJson<double?>(json['bodyWaterPct']),
      skeletalMusclePct: serializer.fromJson<double?>(
        json['skeletalMusclePct'],
      ),
      muscleMassKg: serializer.fromJson<double?>(json['muscleMassKg']),
      boneMassKg: serializer.fromJson<double?>(json['boneMassKg']),
      proteinPct: serializer.fromJson<double?>(json['proteinPct']),
      bmrKcal: serializer.fromJson<double?>(json['bmrKcal']),
      metabolicAge: serializer.fromJson<double?>(json['metabolicAge']),
      raw: serializer.fromJson<String>(json['raw']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
      'date': serializer.toJson<String>(date),
      'weightKg': serializer.toJson<double?>(weightKg),
      'bmi': serializer.toJson<double?>(bmi),
      'bodyFatPct': serializer.toJson<double?>(bodyFatPct),
      'fatFreeMassKg': serializer.toJson<double?>(fatFreeMassKg),
      'subcutaneousFatPct': serializer.toJson<double?>(subcutaneousFatPct),
      'visceralFat': serializer.toJson<double?>(visceralFat),
      'bodyWaterPct': serializer.toJson<double?>(bodyWaterPct),
      'skeletalMusclePct': serializer.toJson<double?>(skeletalMusclePct),
      'muscleMassKg': serializer.toJson<double?>(muscleMassKg),
      'boneMassKg': serializer.toJson<double?>(boneMassKg),
      'proteinPct': serializer.toJson<double?>(proteinPct),
      'bmrKcal': serializer.toJson<double?>(bmrKcal),
      'metabolicAge': serializer.toJson<double?>(metabolicAge),
      'raw': serializer.toJson<String>(raw),
    };
  }

  RenphoMeasurement copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    DateTime? measuredAt,
    String? date,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> bmi = const Value.absent(),
    Value<double?> bodyFatPct = const Value.absent(),
    Value<double?> fatFreeMassKg = const Value.absent(),
    Value<double?> subcutaneousFatPct = const Value.absent(),
    Value<double?> visceralFat = const Value.absent(),
    Value<double?> bodyWaterPct = const Value.absent(),
    Value<double?> skeletalMusclePct = const Value.absent(),
    Value<double?> muscleMassKg = const Value.absent(),
    Value<double?> boneMassKg = const Value.absent(),
    Value<double?> proteinPct = const Value.absent(),
    Value<double?> bmrKcal = const Value.absent(),
    Value<double?> metabolicAge = const Value.absent(),
    String? raw,
  }) => RenphoMeasurement(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    measuredAt: measuredAt ?? this.measuredAt,
    date: date ?? this.date,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    bmi: bmi.present ? bmi.value : this.bmi,
    bodyFatPct: bodyFatPct.present ? bodyFatPct.value : this.bodyFatPct,
    fatFreeMassKg: fatFreeMassKg.present
        ? fatFreeMassKg.value
        : this.fatFreeMassKg,
    subcutaneousFatPct: subcutaneousFatPct.present
        ? subcutaneousFatPct.value
        : this.subcutaneousFatPct,
    visceralFat: visceralFat.present ? visceralFat.value : this.visceralFat,
    bodyWaterPct: bodyWaterPct.present ? bodyWaterPct.value : this.bodyWaterPct,
    skeletalMusclePct: skeletalMusclePct.present
        ? skeletalMusclePct.value
        : this.skeletalMusclePct,
    muscleMassKg: muscleMassKg.present ? muscleMassKg.value : this.muscleMassKg,
    boneMassKg: boneMassKg.present ? boneMassKg.value : this.boneMassKg,
    proteinPct: proteinPct.present ? proteinPct.value : this.proteinPct,
    bmrKcal: bmrKcal.present ? bmrKcal.value : this.bmrKcal,
    metabolicAge: metabolicAge.present ? metabolicAge.value : this.metabolicAge,
    raw: raw ?? this.raw,
  );
  RenphoMeasurement copyWithCompanion(RenphoMeasurementsCompanion data) {
    return RenphoMeasurement(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      date: data.date.present ? data.date.value : this.date,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      bmi: data.bmi.present ? data.bmi.value : this.bmi,
      bodyFatPct: data.bodyFatPct.present
          ? data.bodyFatPct.value
          : this.bodyFatPct,
      fatFreeMassKg: data.fatFreeMassKg.present
          ? data.fatFreeMassKg.value
          : this.fatFreeMassKg,
      subcutaneousFatPct: data.subcutaneousFatPct.present
          ? data.subcutaneousFatPct.value
          : this.subcutaneousFatPct,
      visceralFat: data.visceralFat.present
          ? data.visceralFat.value
          : this.visceralFat,
      bodyWaterPct: data.bodyWaterPct.present
          ? data.bodyWaterPct.value
          : this.bodyWaterPct,
      skeletalMusclePct: data.skeletalMusclePct.present
          ? data.skeletalMusclePct.value
          : this.skeletalMusclePct,
      muscleMassKg: data.muscleMassKg.present
          ? data.muscleMassKg.value
          : this.muscleMassKg,
      boneMassKg: data.boneMassKg.present
          ? data.boneMassKg.value
          : this.boneMassKg,
      proteinPct: data.proteinPct.present
          ? data.proteinPct.value
          : this.proteinPct,
      bmrKcal: data.bmrKcal.present ? data.bmrKcal.value : this.bmrKcal,
      metabolicAge: data.metabolicAge.present
          ? data.metabolicAge.value
          : this.metabolicAge,
      raw: data.raw.present ? data.raw.value : this.raw,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RenphoMeasurement(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('date: $date, ')
          ..write('weightKg: $weightKg, ')
          ..write('bmi: $bmi, ')
          ..write('bodyFatPct: $bodyFatPct, ')
          ..write('fatFreeMassKg: $fatFreeMassKg, ')
          ..write('subcutaneousFatPct: $subcutaneousFatPct, ')
          ..write('visceralFat: $visceralFat, ')
          ..write('bodyWaterPct: $bodyWaterPct, ')
          ..write('skeletalMusclePct: $skeletalMusclePct, ')
          ..write('muscleMassKg: $muscleMassKg, ')
          ..write('boneMassKg: $boneMassKg, ')
          ..write('proteinPct: $proteinPct, ')
          ..write('bmrKcal: $bmrKcal, ')
          ..write('metabolicAge: $metabolicAge, ')
          ..write('raw: $raw')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    measuredAt,
    date,
    weightKg,
    bmi,
    bodyFatPct,
    fatFreeMassKg,
    subcutaneousFatPct,
    visceralFat,
    bodyWaterPct,
    skeletalMusclePct,
    muscleMassKg,
    boneMassKg,
    proteinPct,
    bmrKcal,
    metabolicAge,
    raw,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RenphoMeasurement &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.measuredAt == this.measuredAt &&
          other.date == this.date &&
          other.weightKg == this.weightKg &&
          other.bmi == this.bmi &&
          other.bodyFatPct == this.bodyFatPct &&
          other.fatFreeMassKg == this.fatFreeMassKg &&
          other.subcutaneousFatPct == this.subcutaneousFatPct &&
          other.visceralFat == this.visceralFat &&
          other.bodyWaterPct == this.bodyWaterPct &&
          other.skeletalMusclePct == this.skeletalMusclePct &&
          other.muscleMassKg == this.muscleMassKg &&
          other.boneMassKg == this.boneMassKg &&
          other.proteinPct == this.proteinPct &&
          other.bmrKcal == this.bmrKcal &&
          other.metabolicAge == this.metabolicAge &&
          other.raw == this.raw);
}

class RenphoMeasurementsCompanion extends UpdateCompanion<RenphoMeasurement> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<DateTime> measuredAt;
  final Value<String> date;
  final Value<double?> weightKg;
  final Value<double?> bmi;
  final Value<double?> bodyFatPct;
  final Value<double?> fatFreeMassKg;
  final Value<double?> subcutaneousFatPct;
  final Value<double?> visceralFat;
  final Value<double?> bodyWaterPct;
  final Value<double?> skeletalMusclePct;
  final Value<double?> muscleMassKg;
  final Value<double?> boneMassKg;
  final Value<double?> proteinPct;
  final Value<double?> bmrKcal;
  final Value<double?> metabolicAge;
  final Value<String> raw;
  final Value<int> rowid;
  const RenphoMeasurementsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.date = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.bmi = const Value.absent(),
    this.bodyFatPct = const Value.absent(),
    this.fatFreeMassKg = const Value.absent(),
    this.subcutaneousFatPct = const Value.absent(),
    this.visceralFat = const Value.absent(),
    this.bodyWaterPct = const Value.absent(),
    this.skeletalMusclePct = const Value.absent(),
    this.muscleMassKg = const Value.absent(),
    this.boneMassKg = const Value.absent(),
    this.proteinPct = const Value.absent(),
    this.bmrKcal = const Value.absent(),
    this.metabolicAge = const Value.absent(),
    this.raw = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RenphoMeasurementsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required DateTime measuredAt,
    required String date,
    this.weightKg = const Value.absent(),
    this.bmi = const Value.absent(),
    this.bodyFatPct = const Value.absent(),
    this.fatFreeMassKg = const Value.absent(),
    this.subcutaneousFatPct = const Value.absent(),
    this.visceralFat = const Value.absent(),
    this.bodyWaterPct = const Value.absent(),
    this.skeletalMusclePct = const Value.absent(),
    this.muscleMassKg = const Value.absent(),
    this.boneMassKg = const Value.absent(),
    this.proteinPct = const Value.absent(),
    this.bmrKcal = const Value.absent(),
    this.metabolicAge = const Value.absent(),
    required String raw,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       measuredAt = Value(measuredAt),
       date = Value(date),
       raw = Value(raw);
  static Insertable<RenphoMeasurement> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<DateTime>? measuredAt,
    Expression<String>? date,
    Expression<double>? weightKg,
    Expression<double>? bmi,
    Expression<double>? bodyFatPct,
    Expression<double>? fatFreeMassKg,
    Expression<double>? subcutaneousFatPct,
    Expression<double>? visceralFat,
    Expression<double>? bodyWaterPct,
    Expression<double>? skeletalMusclePct,
    Expression<double>? muscleMassKg,
    Expression<double>? boneMassKg,
    Expression<double>? proteinPct,
    Expression<double>? bmrKcal,
    Expression<double>? metabolicAge,
    Expression<String>? raw,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (date != null) 'date': date,
      if (weightKg != null) 'weight_kg': weightKg,
      if (bmi != null) 'bmi': bmi,
      if (bodyFatPct != null) 'body_fat_pct': bodyFatPct,
      if (fatFreeMassKg != null) 'fat_free_mass_kg': fatFreeMassKg,
      if (subcutaneousFatPct != null)
        'subcutaneous_fat_pct': subcutaneousFatPct,
      if (visceralFat != null) 'visceral_fat': visceralFat,
      if (bodyWaterPct != null) 'body_water_pct': bodyWaterPct,
      if (skeletalMusclePct != null) 'skeletal_muscle_pct': skeletalMusclePct,
      if (muscleMassKg != null) 'muscle_mass_kg': muscleMassKg,
      if (boneMassKg != null) 'bone_mass_kg': boneMassKg,
      if (proteinPct != null) 'protein_pct': proteinPct,
      if (bmrKcal != null) 'bmr_kcal': bmrKcal,
      if (metabolicAge != null) 'metabolic_age': metabolicAge,
      if (raw != null) 'raw': raw,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RenphoMeasurementsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<DateTime>? measuredAt,
    Value<String>? date,
    Value<double?>? weightKg,
    Value<double?>? bmi,
    Value<double?>? bodyFatPct,
    Value<double?>? fatFreeMassKg,
    Value<double?>? subcutaneousFatPct,
    Value<double?>? visceralFat,
    Value<double?>? bodyWaterPct,
    Value<double?>? skeletalMusclePct,
    Value<double?>? muscleMassKg,
    Value<double?>? boneMassKg,
    Value<double?>? proteinPct,
    Value<double?>? bmrKcal,
    Value<double?>? metabolicAge,
    Value<String>? raw,
    Value<int>? rowid,
  }) {
    return RenphoMeasurementsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      measuredAt: measuredAt ?? this.measuredAt,
      date: date ?? this.date,
      weightKg: weightKg ?? this.weightKg,
      bmi: bmi ?? this.bmi,
      bodyFatPct: bodyFatPct ?? this.bodyFatPct,
      fatFreeMassKg: fatFreeMassKg ?? this.fatFreeMassKg,
      subcutaneousFatPct: subcutaneousFatPct ?? this.subcutaneousFatPct,
      visceralFat: visceralFat ?? this.visceralFat,
      bodyWaterPct: bodyWaterPct ?? this.bodyWaterPct,
      skeletalMusclePct: skeletalMusclePct ?? this.skeletalMusclePct,
      muscleMassKg: muscleMassKg ?? this.muscleMassKg,
      boneMassKg: boneMassKg ?? this.boneMassKg,
      proteinPct: proteinPct ?? this.proteinPct,
      bmrKcal: bmrKcal ?? this.bmrKcal,
      metabolicAge: metabolicAge ?? this.metabolicAge,
      raw: raw ?? this.raw,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (bmi.present) {
      map['bmi'] = Variable<double>(bmi.value);
    }
    if (bodyFatPct.present) {
      map['body_fat_pct'] = Variable<double>(bodyFatPct.value);
    }
    if (fatFreeMassKg.present) {
      map['fat_free_mass_kg'] = Variable<double>(fatFreeMassKg.value);
    }
    if (subcutaneousFatPct.present) {
      map['subcutaneous_fat_pct'] = Variable<double>(subcutaneousFatPct.value);
    }
    if (visceralFat.present) {
      map['visceral_fat'] = Variable<double>(visceralFat.value);
    }
    if (bodyWaterPct.present) {
      map['body_water_pct'] = Variable<double>(bodyWaterPct.value);
    }
    if (skeletalMusclePct.present) {
      map['skeletal_muscle_pct'] = Variable<double>(skeletalMusclePct.value);
    }
    if (muscleMassKg.present) {
      map['muscle_mass_kg'] = Variable<double>(muscleMassKg.value);
    }
    if (boneMassKg.present) {
      map['bone_mass_kg'] = Variable<double>(boneMassKg.value);
    }
    if (proteinPct.present) {
      map['protein_pct'] = Variable<double>(proteinPct.value);
    }
    if (bmrKcal.present) {
      map['bmr_kcal'] = Variable<double>(bmrKcal.value);
    }
    if (metabolicAge.present) {
      map['metabolic_age'] = Variable<double>(metabolicAge.value);
    }
    if (raw.present) {
      map['raw'] = Variable<String>(raw.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RenphoMeasurementsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('date: $date, ')
          ..write('weightKg: $weightKg, ')
          ..write('bmi: $bmi, ')
          ..write('bodyFatPct: $bodyFatPct, ')
          ..write('fatFreeMassKg: $fatFreeMassKg, ')
          ..write('subcutaneousFatPct: $subcutaneousFatPct, ')
          ..write('visceralFat: $visceralFat, ')
          ..write('bodyWaterPct: $bodyWaterPct, ')
          ..write('skeletalMusclePct: $skeletalMusclePct, ')
          ..write('muscleMassKg: $muscleMassKg, ')
          ..write('boneMassKg: $boneMassKg, ')
          ..write('proteinPct: $proteinPct, ')
          ..write('bmrKcal: $bmrKcal, ')
          ..write('metabolicAge: $metabolicAge, ')
          ..write('raw: $raw, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementsTable extends Measurements
    with TableInfo<$MeasurementsTable, Measurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waistCmMeta = const VerificationMeta(
    'waistCm',
  );
  @override
  late final GeneratedColumn<double> waistCm = GeneratedColumn<double>(
    'waist_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chestCmMeta = const VerificationMeta(
    'chestCm',
  );
  @override
  late final GeneratedColumn<double> chestCm = GeneratedColumn<double>(
    'chest_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _armCmMeta = const VerificationMeta('armCm');
  @override
  late final GeneratedColumn<double> armCm = GeneratedColumn<double>(
    'arm_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thighCmMeta = const VerificationMeta(
    'thighCm',
  );
  @override
  late final GeneratedColumn<double> thighCm = GeneratedColumn<double>(
    'thigh_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    measuredAt,
    waistCm,
    chestCm,
    armCm,
    thighCm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Measurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    if (data.containsKey('waist_cm')) {
      context.handle(
        _waistCmMeta,
        waistCm.isAcceptableOrUnknown(data['waist_cm']!, _waistCmMeta),
      );
    }
    if (data.containsKey('chest_cm')) {
      context.handle(
        _chestCmMeta,
        chestCm.isAcceptableOrUnknown(data['chest_cm']!, _chestCmMeta),
      );
    }
    if (data.containsKey('arm_cm')) {
      context.handle(
        _armCmMeta,
        armCm.isAcceptableOrUnknown(data['arm_cm']!, _armCmMeta),
      );
    }
    if (data.containsKey('thigh_cm')) {
      context.handle(
        _thighCmMeta,
        thighCm.isAcceptableOrUnknown(data['thigh_cm']!, _thighCmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Measurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Measurement(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
      waistCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_cm'],
      ),
      chestCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chest_cm'],
      ),
      armCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}arm_cm'],
      ),
      thighCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}thigh_cm'],
      ),
    );
  }

  @override
  $MeasurementsTable createAlias(String alias) {
    return $MeasurementsTable(attachedDatabase, alias);
  }
}

class Measurement extends DataClass implements Insertable<Measurement> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// Local date, yyyy-MM-dd.
  final String date;
  final DateTime measuredAt;

  /// Waist at the navel.
  final double? waistCm;
  final double? chestCm;

  /// Right upper arm, flexed.
  final double? armCm;

  /// Right mid-thigh.
  final double? thighCm;
  const Measurement({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    required this.measuredAt,
    this.waistCm,
    this.chestCm,
    this.armCm,
    this.thighCm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['measured_at'] = Variable<DateTime>(measuredAt);
    if (!nullToAbsent || waistCm != null) {
      map['waist_cm'] = Variable<double>(waistCm);
    }
    if (!nullToAbsent || chestCm != null) {
      map['chest_cm'] = Variable<double>(chestCm);
    }
    if (!nullToAbsent || armCm != null) {
      map['arm_cm'] = Variable<double>(armCm);
    }
    if (!nullToAbsent || thighCm != null) {
      map['thigh_cm'] = Variable<double>(thighCm);
    }
    return map;
  }

  MeasurementsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      measuredAt: Value(measuredAt),
      waistCm: waistCm == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCm),
      chestCm: chestCm == null && nullToAbsent
          ? const Value.absent()
          : Value(chestCm),
      armCm: armCm == null && nullToAbsent
          ? const Value.absent()
          : Value(armCm),
      thighCm: thighCm == null && nullToAbsent
          ? const Value.absent()
          : Value(thighCm),
    );
  }

  factory Measurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Measurement(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
      waistCm: serializer.fromJson<double?>(json['waistCm']),
      chestCm: serializer.fromJson<double?>(json['chestCm']),
      armCm: serializer.fromJson<double?>(json['armCm']),
      thighCm: serializer.fromJson<double?>(json['thighCm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
      'waistCm': serializer.toJson<double?>(waistCm),
      'chestCm': serializer.toJson<double?>(chestCm),
      'armCm': serializer.toJson<double?>(armCm),
      'thighCm': serializer.toJson<double?>(thighCm),
    };
  }

  Measurement copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    DateTime? measuredAt,
    Value<double?> waistCm = const Value.absent(),
    Value<double?> chestCm = const Value.absent(),
    Value<double?> armCm = const Value.absent(),
    Value<double?> thighCm = const Value.absent(),
  }) => Measurement(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    measuredAt: measuredAt ?? this.measuredAt,
    waistCm: waistCm.present ? waistCm.value : this.waistCm,
    chestCm: chestCm.present ? chestCm.value : this.chestCm,
    armCm: armCm.present ? armCm.value : this.armCm,
    thighCm: thighCm.present ? thighCm.value : this.thighCm,
  );
  Measurement copyWithCompanion(MeasurementsCompanion data) {
    return Measurement(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      waistCm: data.waistCm.present ? data.waistCm.value : this.waistCm,
      chestCm: data.chestCm.present ? data.chestCm.value : this.chestCm,
      armCm: data.armCm.present ? data.armCm.value : this.armCm,
      thighCm: data.thighCm.present ? data.thighCm.value : this.thighCm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Measurement(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('waistCm: $waistCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    measuredAt,
    waistCm,
    chestCm,
    armCm,
    thighCm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Measurement &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.measuredAt == this.measuredAt &&
          other.waistCm == this.waistCm &&
          other.chestCm == this.chestCm &&
          other.armCm == this.armCm &&
          other.thighCm == this.thighCm);
}

class MeasurementsCompanion extends UpdateCompanion<Measurement> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<DateTime> measuredAt;
  final Value<double?> waistCm;
  final Value<double?> chestCm;
  final Value<double?> armCm;
  final Value<double?> thighCm;
  final Value<int> rowid;
  const MeasurementsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    required DateTime measuredAt,
    this.waistCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       measuredAt = Value(measuredAt);
  static Insertable<Measurement> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<DateTime>? measuredAt,
    Expression<double>? waistCm,
    Expression<double>? chestCm,
    Expression<double>? armCm,
    Expression<double>? thighCm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (waistCm != null) 'waist_cm': waistCm,
      if (chestCm != null) 'chest_cm': chestCm,
      if (armCm != null) 'arm_cm': armCm,
      if (thighCm != null) 'thigh_cm': thighCm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<DateTime>? measuredAt,
    Value<double?>? waistCm,
    Value<double?>? chestCm,
    Value<double?>? armCm,
    Value<double?>? thighCm,
    Value<int>? rowid,
  }) {
    return MeasurementsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      measuredAt: measuredAt ?? this.measuredAt,
      waistCm: waistCm ?? this.waistCm,
      chestCm: chestCm ?? this.chestCm,
      armCm: armCm ?? this.armCm,
      thighCm: thighCm ?? this.thighCm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (waistCm.present) {
      map['waist_cm'] = Variable<double>(waistCm.value);
    }
    if (chestCm.present) {
      map['chest_cm'] = Variable<double>(chestCm.value);
    }
    if (armCm.present) {
      map['arm_cm'] = Variable<double>(armCm.value);
    }
    if (thighCm.present) {
      map['thigh_cm'] = Variable<double>(thighCm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('waistCm: $waistCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressPhotosTable extends ProgressPhotos
    with TableInfo<$ProgressPhotosTable, ProgressPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _poseMeta = const VerificationMeta('pose');
  @override
  late final GeneratedColumn<String> pose = GeneratedColumn<String>(
    'pose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    takenAt,
    pose,
    fileName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('pose')) {
      context.handle(
        _poseMeta,
        pose.isAcceptableOrUnknown(data['pose']!, _poseMeta),
      );
    } else if (isInserting) {
      context.missing(_poseMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgressPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhoto(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      pose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pose'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
    );
  }

  @override
  $ProgressPhotosTable createAlias(String alias) {
    return $ProgressPhotosTable(attachedDatabase, alias);
  }
}

class ProgressPhoto extends DataClass implements Insertable<ProgressPhoto> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// Local date, yyyy-MM-dd.
  final String date;
  final DateTime takenAt;

  /// front, side, back
  final String pose;

  /// File name inside the app's private photo folder.
  final String fileName;
  const ProgressPhoto({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    required this.takenAt,
    required this.pose,
    required this.fileName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['pose'] = Variable<String>(pose);
    map['file_name'] = Variable<String>(fileName);
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      takenAt: Value(takenAt),
      pose: Value(pose),
      fileName: Value(fileName),
    );
  }

  factory ProgressPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhoto(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      pose: serializer.fromJson<String>(json['pose']),
      fileName: serializer.fromJson<String>(json['fileName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'pose': serializer.toJson<String>(pose),
      'fileName': serializer.toJson<String>(fileName),
    };
  }

  ProgressPhoto copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    DateTime? takenAt,
    String? pose,
    String? fileName,
  }) => ProgressPhoto(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    takenAt: takenAt ?? this.takenAt,
    pose: pose ?? this.pose,
    fileName: fileName ?? this.fileName,
  );
  ProgressPhoto copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhoto(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      pose: data.pose.present ? data.pose.value : this.pose,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhoto(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('takenAt: $takenAt, ')
          ..write('pose: $pose, ')
          ..write('fileName: $fileName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    takenAt,
    pose,
    fileName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhoto &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.takenAt == this.takenAt &&
          other.pose == this.pose &&
          other.fileName == this.fileName);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhoto> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<DateTime> takenAt;
  final Value<String> pose;
  final Value<String> fileName;
  final Value<int> rowid;
  const ProgressPhotosCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.pose = const Value.absent(),
    this.fileName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    required DateTime takenAt,
    required String pose,
    required String fileName,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       takenAt = Value(takenAt),
       pose = Value(pose),
       fileName = Value(fileName);
  static Insertable<ProgressPhoto> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<DateTime>? takenAt,
    Expression<String>? pose,
    Expression<String>? fileName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (takenAt != null) 'taken_at': takenAt,
      if (pose != null) 'pose': pose,
      if (fileName != null) 'file_name': fileName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<DateTime>? takenAt,
    Value<String>? pose,
    Value<String>? fileName,
    Value<int>? rowid,
  }) {
    return ProgressPhotosCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      takenAt: takenAt ?? this.takenAt,
      pose: pose ?? this.pose,
      fileName: fileName ?? this.fileName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (pose.present) {
      map['pose'] = Variable<String>(pose.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('takenAt: $takenAt, ')
          ..write('pose: $pose, ')
          ..write('fileName: $fileName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CarryCalibrationsTable extends CarryCalibrations
    with TableInfo<$CarryCalibrationsTable, CarryCalibration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CarryCalibrationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _testedAtMeta = const VerificationMeta(
    'testedAt',
  );
  @override
  late final GeneratedColumn<DateTime> testedAt = GeneratedColumn<DateTime>(
    'tested_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _load1KgMeta = const VerificationMeta(
    'load1Kg',
  );
  @override
  late final GeneratedColumn<double> load1Kg = GeneratedColumn<double>(
    'load1_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _time1SMeta = const VerificationMeta('time1S');
  @override
  late final GeneratedColumn<int> time1S = GeneratedColumn<int>(
    'time1_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _load2KgMeta = const VerificationMeta(
    'load2Kg',
  );
  @override
  late final GeneratedColumn<double> load2Kg = GeneratedColumn<double>(
    'load2_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _time2SMeta = const VerificationMeta('time2S');
  @override
  late final GeneratedColumn<int> time2S = GeneratedColumn<int>(
    'time2_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    testedAt,
    load1Kg,
    time1S,
    load2Kg,
    time2S,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'carry_calibrations';
  @override
  VerificationContext validateIntegrity(
    Insertable<CarryCalibration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('tested_at')) {
      context.handle(
        _testedAtMeta,
        testedAt.isAcceptableOrUnknown(data['tested_at']!, _testedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_testedAtMeta);
    }
    if (data.containsKey('load1_kg')) {
      context.handle(
        _load1KgMeta,
        load1Kg.isAcceptableOrUnknown(data['load1_kg']!, _load1KgMeta),
      );
    } else if (isInserting) {
      context.missing(_load1KgMeta);
    }
    if (data.containsKey('time1_s')) {
      context.handle(
        _time1SMeta,
        time1S.isAcceptableOrUnknown(data['time1_s']!, _time1SMeta),
      );
    } else if (isInserting) {
      context.missing(_time1SMeta);
    }
    if (data.containsKey('load2_kg')) {
      context.handle(
        _load2KgMeta,
        load2Kg.isAcceptableOrUnknown(data['load2_kg']!, _load2KgMeta),
      );
    } else if (isInserting) {
      context.missing(_load2KgMeta);
    }
    if (data.containsKey('time2_s')) {
      context.handle(
        _time2SMeta,
        time2S.isAcceptableOrUnknown(data['time2_s']!, _time2SMeta),
      );
    } else if (isInserting) {
      context.missing(_time2SMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CarryCalibration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CarryCalibration(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      testedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tested_at'],
      )!,
      load1Kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}load1_kg'],
      )!,
      time1S: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time1_s'],
      )!,
      load2Kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}load2_kg'],
      )!,
      time2S: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time2_s'],
      )!,
    );
  }

  @override
  $CarryCalibrationsTable createAlias(String alias) {
    return $CarryCalibrationsTable(attachedDatabase, alias);
  }
}

class CarryCalibration extends DataClass
    implements Insertable<CarryCalibration> {
  final DateTime createdAt;
  final DateTime updatedAt;

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  final String phase;
  final String id;

  /// Local date, yyyy-MM-dd.
  final String date;
  final DateTime testedAt;
  final double load1Kg;
  final int time1S;
  final double load2Kg;
  final int time2S;
  const CarryCalibration({
    required this.createdAt,
    required this.updatedAt,
    required this.phase,
    required this.id,
    required this.date,
    required this.testedAt,
    required this.load1Kg,
    required this.time1S,
    required this.load2Kg,
    required this.time2S,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['phase'] = Variable<String>(phase);
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['tested_at'] = Variable<DateTime>(testedAt);
    map['load1_kg'] = Variable<double>(load1Kg);
    map['time1_s'] = Variable<int>(time1S);
    map['load2_kg'] = Variable<double>(load2Kg);
    map['time2_s'] = Variable<int>(time2S);
    return map;
  }

  CarryCalibrationsCompanion toCompanion(bool nullToAbsent) {
    return CarryCalibrationsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      phase: Value(phase),
      id: Value(id),
      date: Value(date),
      testedAt: Value(testedAt),
      load1Kg: Value(load1Kg),
      time1S: Value(time1S),
      load2Kg: Value(load2Kg),
      time2S: Value(time2S),
    );
  }

  factory CarryCalibration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CarryCalibration(
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      phase: serializer.fromJson<String>(json['phase']),
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      testedAt: serializer.fromJson<DateTime>(json['testedAt']),
      load1Kg: serializer.fromJson<double>(json['load1Kg']),
      time1S: serializer.fromJson<int>(json['time1S']),
      load2Kg: serializer.fromJson<double>(json['load2Kg']),
      time2S: serializer.fromJson<int>(json['time2S']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'phase': serializer.toJson<String>(phase),
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'testedAt': serializer.toJson<DateTime>(testedAt),
      'load1Kg': serializer.toJson<double>(load1Kg),
      'time1S': serializer.toJson<int>(time1S),
      'load2Kg': serializer.toJson<double>(load2Kg),
      'time2S': serializer.toJson<int>(time2S),
    };
  }

  CarryCalibration copyWith({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phase,
    String? id,
    String? date,
    DateTime? testedAt,
    double? load1Kg,
    int? time1S,
    double? load2Kg,
    int? time2S,
  }) => CarryCalibration(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    phase: phase ?? this.phase,
    id: id ?? this.id,
    date: date ?? this.date,
    testedAt: testedAt ?? this.testedAt,
    load1Kg: load1Kg ?? this.load1Kg,
    time1S: time1S ?? this.time1S,
    load2Kg: load2Kg ?? this.load2Kg,
    time2S: time2S ?? this.time2S,
  );
  CarryCalibration copyWithCompanion(CarryCalibrationsCompanion data) {
    return CarryCalibration(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      phase: data.phase.present ? data.phase.value : this.phase,
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      testedAt: data.testedAt.present ? data.testedAt.value : this.testedAt,
      load1Kg: data.load1Kg.present ? data.load1Kg.value : this.load1Kg,
      time1S: data.time1S.present ? data.time1S.value : this.time1S,
      load2Kg: data.load2Kg.present ? data.load2Kg.value : this.load2Kg,
      time2S: data.time2S.present ? data.time2S.value : this.time2S,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CarryCalibration(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('testedAt: $testedAt, ')
          ..write('load1Kg: $load1Kg, ')
          ..write('time1S: $time1S, ')
          ..write('load2Kg: $load2Kg, ')
          ..write('time2S: $time2S')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    phase,
    id,
    date,
    testedAt,
    load1Kg,
    time1S,
    load2Kg,
    time2S,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CarryCalibration &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.phase == this.phase &&
          other.id == this.id &&
          other.date == this.date &&
          other.testedAt == this.testedAt &&
          other.load1Kg == this.load1Kg &&
          other.time1S == this.time1S &&
          other.load2Kg == this.load2Kg &&
          other.time2S == this.time2S);
}

class CarryCalibrationsCompanion extends UpdateCompanion<CarryCalibration> {
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> phase;
  final Value<String> id;
  final Value<String> date;
  final Value<DateTime> testedAt;
  final Value<double> load1Kg;
  final Value<int> time1S;
  final Value<double> load2Kg;
  final Value<int> time2S;
  final Value<int> rowid;
  const CarryCalibrationsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.phase = const Value.absent(),
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.testedAt = const Value.absent(),
    this.load1Kg = const Value.absent(),
    this.time1S = const Value.absent(),
    this.load2Kg = const Value.absent(),
    this.time2S = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CarryCalibrationsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String phase,
    required String id,
    required String date,
    required DateTime testedAt,
    required double load1Kg,
    required int time1S,
    required double load2Kg,
    required int time2S,
    this.rowid = const Value.absent(),
  }) : phase = Value(phase),
       id = Value(id),
       date = Value(date),
       testedAt = Value(testedAt),
       load1Kg = Value(load1Kg),
       time1S = Value(time1S),
       load2Kg = Value(load2Kg),
       time2S = Value(time2S);
  static Insertable<CarryCalibration> custom({
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? phase,
    Expression<String>? id,
    Expression<String>? date,
    Expression<DateTime>? testedAt,
    Expression<double>? load1Kg,
    Expression<int>? time1S,
    Expression<double>? load2Kg,
    Expression<int>? time2S,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (phase != null) 'phase': phase,
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (testedAt != null) 'tested_at': testedAt,
      if (load1Kg != null) 'load1_kg': load1Kg,
      if (time1S != null) 'time1_s': time1S,
      if (load2Kg != null) 'load2_kg': load2Kg,
      if (time2S != null) 'time2_s': time2S,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CarryCalibrationsCompanion copyWith({
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? phase,
    Value<String>? id,
    Value<String>? date,
    Value<DateTime>? testedAt,
    Value<double>? load1Kg,
    Value<int>? time1S,
    Value<double>? load2Kg,
    Value<int>? time2S,
    Value<int>? rowid,
  }) {
    return CarryCalibrationsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phase: phase ?? this.phase,
      id: id ?? this.id,
      date: date ?? this.date,
      testedAt: testedAt ?? this.testedAt,
      load1Kg: load1Kg ?? this.load1Kg,
      time1S: time1S ?? this.time1S,
      load2Kg: load2Kg ?? this.load2Kg,
      time2S: time2S ?? this.time2S,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (testedAt.present) {
      map['tested_at'] = Variable<DateTime>(testedAt.value);
    }
    if (load1Kg.present) {
      map['load1_kg'] = Variable<double>(load1Kg.value);
    }
    if (time1S.present) {
      map['time1_s'] = Variable<int>(time1S.value);
    }
    if (load2Kg.present) {
      map['load2_kg'] = Variable<double>(load2Kg.value);
    }
    if (time2S.present) {
      map['time2_s'] = Variable<int>(time2S.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CarryCalibrationsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('phase: $phase, ')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('testedAt: $testedAt, ')
          ..write('load1Kg: $load1Kg, ')
          ..write('time1S: $time1S, ')
          ..write('load2Kg: $load2Kg, ')
          ..write('time2S: $time2S, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SetLogsTable setLogs = $SetLogsTable(this);
  late final $SubstitutionsTable substitutions = $SubstitutionsTable(this);
  late final $SkippedExercisesTable skippedExercises = $SkippedExercisesTable(
    this,
  );
  late final $BodyWeightsTable bodyWeights = $BodyWeightsTable(this);
  late final $AlgoOutputsTable algoOutputs = $AlgoOutputsTable(this);
  late final $AuditLogTable auditLog = $AuditLogTable(this);
  late final $KeyValuesTable keyValues = $KeyValuesTable(this);
  late final $MorningCheckinsTable morningCheckins = $MorningCheckinsTable(
    this,
  );
  late final $CaffeineEventsTable caffeineEvents = $CaffeineEventsTable(this);
  late final $MealEventsTable mealEvents = $MealEventsTable(this);
  late final $EveningCheckinsTable eveningCheckins = $EveningCheckinsTable(
    this,
  );
  late final $SupplementIntakesTable supplementIntakes =
      $SupplementIntakesTable(this);
  late final $MissedSessionsTable missedSessions = $MissedSessionsTable(this);
  late final $HealthRecordsTable healthRecords = $HealthRecordsTable(this);
  late final $RenphoMeasurementsTable renphoMeasurements =
      $RenphoMeasurementsTable(this);
  late final $MeasurementsTable measurements = $MeasurementsTable(this);
  late final $ProgressPhotosTable progressPhotos = $ProgressPhotosTable(this);
  late final $CarryCalibrationsTable carryCalibrations =
      $CarryCalibrationsTable(this);
  late final Index healthRecordsTypeStart = Index(
    'health_records_type_start',
    'CREATE INDEX health_records_type_start ON health_records (type, start_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    exercises,
    sessions,
    setLogs,
    substitutions,
    skippedExercises,
    bodyWeights,
    algoOutputs,
    auditLog,
    keyValues,
    morningCheckins,
    caffeineEvents,
    mealEvents,
    eveningCheckins,
    supplementIntakes,
    missedSessions,
    healthRecords,
    renphoMeasurements,
    measurements,
    progressPhotos,
    carryCalibrations,
    healthRecordsTypeStart,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('set_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('substitutions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('skipped_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('algo_outputs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'evening_checkins',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('supplement_intakes', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ExercisesTableCreateCompanionBuilder = ExercisesCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  required String phase,
  required String id,
  required String name,
  required String day,
  required int position,
  required int workingSets,
  Value<int> warmupSets,
  Value<int> dropSets,
  required String cls,
  required double incrementKg,
  required String muscleGroup,
  required bool isPrimary,
  required bool iso,
  Value<double?> startLoad,
  Value<String?> startReps,
  Value<bool> inProgram,
  Value<int> rowid,
});
typedef $$ExercisesTableUpdateCompanionBuilder = ExercisesCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> phase,
  Value<String> id,
  Value<String> name,
  Value<String> day,
  Value<int> position,
  Value<int> workingSets,
  Value<int> warmupSets,
  Value<int> dropSets,
  Value<String> cls,
  Value<double> incrementKg,
  Value<String> muscleGroup,
  Value<bool> isPrimary,
  Value<bool> iso,
  Value<double?> startLoad,
  Value<String?> startReps,
  Value<bool> inProgram,
  Value<int> rowid,
});

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, Exercise> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SetLogsTable, List<SetLog>> _setLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.setLogs,
    aliasName: 'exercises__id__set_logs__exercise_id',
  );

  $$SetLogsTableProcessedTableManager get setLogsRefs {
    final manager = $$SetLogsTableTableManager(
      $_db,
      $_db.setLogs,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_setLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkippedExercisesTable, List<SkippedExercise>>
  _skippedExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.skippedExercises,
    aliasName: 'exercises__id__skipped_exercises__exercise_id',
  );

  $$SkippedExercisesTableProcessedTableManager get skippedExercisesRefs {
    final manager = $$SkippedExercisesTableTableManager(
      $_db,
      $_db.skippedExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _skippedExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlgoOutputsTable, List<AlgoOutput>>
  _algoOutputsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.algoOutputs,
    aliasName: 'exercises__id__algo_outputs__exercise_id',
  );

  $$AlgoOutputsTableProcessedTableManager get algoOutputsRefs {
    final manager = $$AlgoOutputsTableTableManager(
      $_db,
      $_db.algoOutputs,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_algoOutputsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workingSets => $composableBuilder(
    column: $table.workingSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warmupSets => $composableBuilder(
    column: $table.warmupSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dropSets => $composableBuilder(
    column: $table.dropSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cls => $composableBuilder(
    column: $table.cls,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incrementKg => $composableBuilder(
    column: $table.incrementKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get iso => $composableBuilder(
    column: $table.iso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startLoad => $composableBuilder(
    column: $table.startLoad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startReps => $composableBuilder(
    column: $table.startReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inProgram => $composableBuilder(
    column: $table.inProgram,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> setLogsRefs(
    Expression<bool> Function($$SetLogsTableFilterComposer f) f,
  ) {
    final $$SetLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableFilterComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skippedExercisesRefs(
    Expression<bool> Function($$SkippedExercisesTableFilterComposer f) f,
  ) {
    final $$SkippedExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skippedExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkippedExercisesTableFilterComposer(
            $db: $db,
            $table: $db.skippedExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> algoOutputsRefs(
    Expression<bool> Function($$AlgoOutputsTableFilterComposer f) f,
  ) {
    final $$AlgoOutputsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.algoOutputs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlgoOutputsTableFilterComposer(
            $db: $db,
            $table: $db.algoOutputs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workingSets => $composableBuilder(
    column: $table.workingSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warmupSets => $composableBuilder(
    column: $table.warmupSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dropSets => $composableBuilder(
    column: $table.dropSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cls => $composableBuilder(
    column: $table.cls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incrementKg => $composableBuilder(
    column: $table.incrementKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get iso => $composableBuilder(
    column: $table.iso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startLoad => $composableBuilder(
    column: $table.startLoad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startReps => $composableBuilder(
    column: $table.startReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inProgram => $composableBuilder(
    column: $table.inProgram,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get workingSets => $composableBuilder(
    column: $table.workingSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warmupSets => $composableBuilder(
    column: $table.warmupSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dropSets =>
      $composableBuilder(column: $table.dropSets, builder: (column) => column);

  GeneratedColumn<String> get cls =>
      $composableBuilder(column: $table.cls, builder: (column) => column);

  GeneratedColumn<double> get incrementKg => $composableBuilder(
    column: $table.incrementKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);

  GeneratedColumn<bool> get iso =>
      $composableBuilder(column: $table.iso, builder: (column) => column);

  GeneratedColumn<double> get startLoad =>
      $composableBuilder(column: $table.startLoad, builder: (column) => column);

  GeneratedColumn<String> get startReps =>
      $composableBuilder(column: $table.startReps, builder: (column) => column);

  GeneratedColumn<bool> get inProgram =>
      $composableBuilder(column: $table.inProgram, builder: (column) => column);

  Expression<T> setLogsRefs<T extends Object>(
    Expression<T> Function($$SetLogsTableAnnotationComposer a) f,
  ) {
    final $$SetLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skippedExercisesRefs<T extends Object>(
    Expression<T> Function($$SkippedExercisesTableAnnotationComposer a) f,
  ) {
    final $$SkippedExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skippedExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkippedExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.skippedExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> algoOutputsRefs<T extends Object>(
    Expression<T> Function($$AlgoOutputsTableAnnotationComposer a) f,
  ) {
    final $$AlgoOutputsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.algoOutputs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlgoOutputsTableAnnotationComposer(
            $db: $db,
            $table: $db.algoOutputs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          Exercise,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (Exercise, $$ExercisesTableReferences),
          Exercise,
          PrefetchHooks Function({
            bool setLogsRefs,
            bool skippedExercisesRefs,
            bool algoOutputsRefs,
          })
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> workingSets = const Value.absent(),
                Value<int> warmupSets = const Value.absent(),
                Value<int> dropSets = const Value.absent(),
                Value<String> cls = const Value.absent(),
                Value<double> incrementKg = const Value.absent(),
                Value<String> muscleGroup = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<bool> iso = const Value.absent(),
                Value<double?> startLoad = const Value.absent(),
                Value<String?> startReps = const Value.absent(),
                Value<bool> inProgram = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                name: name,
                day: day,
                position: position,
                workingSets: workingSets,
                warmupSets: warmupSets,
                dropSets: dropSets,
                cls: cls,
                incrementKg: incrementKg,
                muscleGroup: muscleGroup,
                isPrimary: isPrimary,
                iso: iso,
                startLoad: startLoad,
                startReps: startReps,
                inProgram: inProgram,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String name,
                required String day,
                required int position,
                required int workingSets,
                Value<int> warmupSets = const Value.absent(),
                Value<int> dropSets = const Value.absent(),
                required String cls,
                required double incrementKg,
                required String muscleGroup,
                required bool isPrimary,
                required bool iso,
                Value<double?> startLoad = const Value.absent(),
                Value<String?> startReps = const Value.absent(),
                Value<bool> inProgram = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                name: name,
                day: day,
                position: position,
                workingSets: workingSets,
                warmupSets: warmupSets,
                dropSets: dropSets,
                cls: cls,
                incrementKg: incrementKg,
                muscleGroup: muscleGroup,
                isPrimary: isPrimary,
                iso: iso,
                startLoad: startLoad,
                startReps: startReps,
                inProgram: inProgram,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExercisesTable, Exercise>(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                setLogsRefs = false,
                skippedExercisesRefs = false,
                algoOutputsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (setLogsRefs) db.setLogs,
                    if (skippedExercisesRefs) db.skippedExercises,
                    if (algoOutputsRefs) db.algoOutputs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (setLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          $ExercisesTable,
                          SetLog,
                          $SetLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._setLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).setLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (skippedExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          $ExercisesTable,
                          SkippedExercise,
                          $SkippedExercisesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._skippedExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).skippedExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (algoOutputsRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          $ExercisesTable,
                          AlgoOutput,
                          $AlgoOutputsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._algoOutputsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).algoOutputsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      Exercise,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (Exercise, $$ExercisesTableReferences),
      Exercise,
      PrefetchHooks Function({
        bool setLogsRefs,
        bool skippedExercisesRefs,
        bool algoOutputsRefs,
      })
    >;
typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  required String phase,
  required String id,
  required String plannedDay,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<bool> endedAuto,
  Value<String?> gym,
  Value<String?> lastMeal,
  Value<String?> lastMealSize,
  Value<int?> sessionRpe,
  Value<bool> isDeload,
  required String algorithmVersion,
  required String mode,
  required String trigger,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> phase,
  Value<String> id,
  Value<String> plannedDay,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<bool> endedAuto,
  Value<String?> gym,
  Value<String?> lastMeal,
  Value<String?> lastMealSize,
  Value<int?> sessionRpe,
  Value<bool> isDeload,
  Value<String> algorithmVersion,
  Value<String> mode,
  Value<String> trigger,
  Value<int> rowid,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SetLogsTable, List<SetLog>> _setLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.setLogs,
    aliasName: 'sessions__id__set_logs__session_id',
  );

  $$SetLogsTableProcessedTableManager get setLogsRefs {
    final manager = $$SetLogsTableTableManager(
      $_db,
      $_db.setLogs,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_setLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SubstitutionsTable, List<Substitution>>
  _substitutionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.substitutions,
    aliasName: 'sessions__id__substitutions__session_id',
  );

  $$SubstitutionsTableProcessedTableManager get substitutionsRefs {
    final manager = $$SubstitutionsTableTableManager(
      $_db,
      $_db.substitutions,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_substitutionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkippedExercisesTable, List<SkippedExercise>>
  _skippedExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.skippedExercises,
    aliasName: 'sessions__id__skipped_exercises__session_id',
  );

  $$SkippedExercisesTableProcessedTableManager get skippedExercisesRefs {
    final manager = $$SkippedExercisesTableTableManager(
      $_db,
      $_db.skippedExercises,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _skippedExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlgoOutputsTable, List<AlgoOutput>>
  _algoOutputsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.algoOutputs,
    aliasName: 'sessions__id__algo_outputs__session_id',
  );

  $$AlgoOutputsTableProcessedTableManager get algoOutputsRefs {
    final manager = $$AlgoOutputsTableTableManager(
      $_db,
      $_db.algoOutputs,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_algoOutputsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get endedAuto => $composableBuilder(
    column: $table.endedAuto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gym => $composableBuilder(
    column: $table.gym,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMeal => $composableBuilder(
    column: $table.lastMeal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMealSize => $composableBuilder(
    column: $table.lastMealSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionRpe => $composableBuilder(
    column: $table.sessionRpe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeload => $composableBuilder(
    column: $table.isDeload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get algorithmVersion => $composableBuilder(
    column: $table.algorithmVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> setLogsRefs(
    Expression<bool> Function($$SetLogsTableFilterComposer f) f,
  ) {
    final $$SetLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableFilterComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> substitutionsRefs(
    Expression<bool> Function($$SubstitutionsTableFilterComposer f) f,
  ) {
    final $$SubstitutionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.substitutions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubstitutionsTableFilterComposer(
            $db: $db,
            $table: $db.substitutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skippedExercisesRefs(
    Expression<bool> Function($$SkippedExercisesTableFilterComposer f) f,
  ) {
    final $$SkippedExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skippedExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkippedExercisesTableFilterComposer(
            $db: $db,
            $table: $db.skippedExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> algoOutputsRefs(
    Expression<bool> Function($$AlgoOutputsTableFilterComposer f) f,
  ) {
    final $$AlgoOutputsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.algoOutputs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlgoOutputsTableFilterComposer(
            $db: $db,
            $table: $db.algoOutputs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get endedAuto => $composableBuilder(
    column: $table.endedAuto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gym => $composableBuilder(
    column: $table.gym,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMeal => $composableBuilder(
    column: $table.lastMeal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMealSize => $composableBuilder(
    column: $table.lastMealSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionRpe => $composableBuilder(
    column: $table.sessionRpe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeload => $composableBuilder(
    column: $table.isDeload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get algorithmVersion => $composableBuilder(
    column: $table.algorithmVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<bool> get endedAuto =>
      $composableBuilder(column: $table.endedAuto, builder: (column) => column);

  GeneratedColumn<String> get gym =>
      $composableBuilder(column: $table.gym, builder: (column) => column);

  GeneratedColumn<String> get lastMeal =>
      $composableBuilder(column: $table.lastMeal, builder: (column) => column);

  GeneratedColumn<String> get lastMealSize => $composableBuilder(
    column: $table.lastMealSize,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionRpe => $composableBuilder(
    column: $table.sessionRpe,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeload =>
      $composableBuilder(column: $table.isDeload, builder: (column) => column);

  GeneratedColumn<String> get algorithmVersion => $composableBuilder(
    column: $table.algorithmVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);

  Expression<T> setLogsRefs<T extends Object>(
    Expression<T> Function($$SetLogsTableAnnotationComposer a) f,
  ) {
    final $$SetLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> substitutionsRefs<T extends Object>(
    Expression<T> Function($$SubstitutionsTableAnnotationComposer a) f,
  ) {
    final $$SubstitutionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.substitutions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubstitutionsTableAnnotationComposer(
            $db: $db,
            $table: $db.substitutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skippedExercisesRefs<T extends Object>(
    Expression<T> Function($$SkippedExercisesTableAnnotationComposer a) f,
  ) {
    final $$SkippedExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skippedExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkippedExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.skippedExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> algoOutputsRefs<T extends Object>(
    Expression<T> Function($$AlgoOutputsTableAnnotationComposer a) f,
  ) {
    final $$AlgoOutputsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.algoOutputs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlgoOutputsTableAnnotationComposer(
            $db: $db,
            $table: $db.algoOutputs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({
            bool setLogsRefs,
            bool substitutionsRefs,
            bool skippedExercisesRefs,
            bool algoOutputsRefs,
          })
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> plannedDay = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> endedAuto = const Value.absent(),
                Value<String?> gym = const Value.absent(),
                Value<String?> lastMeal = const Value.absent(),
                Value<String?> lastMealSize = const Value.absent(),
                Value<int?> sessionRpe = const Value.absent(),
                Value<bool> isDeload = const Value.absent(),
                Value<String> algorithmVersion = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                plannedDay: plannedDay,
                startedAt: startedAt,
                endedAt: endedAt,
                endedAuto: endedAuto,
                gym: gym,
                lastMeal: lastMeal,
                lastMealSize: lastMealSize,
                sessionRpe: sessionRpe,
                isDeload: isDeload,
                algorithmVersion: algorithmVersion,
                mode: mode,
                trigger: trigger,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String plannedDay,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> endedAuto = const Value.absent(),
                Value<String?> gym = const Value.absent(),
                Value<String?> lastMeal = const Value.absent(),
                Value<String?> lastMealSize = const Value.absent(),
                Value<int?> sessionRpe = const Value.absent(),
                Value<bool> isDeload = const Value.absent(),
                required String algorithmVersion,
                required String mode,
                required String trigger,
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                plannedDay: plannedDay,
                startedAt: startedAt,
                endedAt: endedAt,
                endedAuto: endedAuto,
                gym: gym,
                lastMeal: lastMeal,
                lastMealSize: lastMealSize,
                sessionRpe: sessionRpe,
                isDeload: isDeload,
                algorithmVersion: algorithmVersion,
                mode: mode,
                trigger: trigger,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                setLogsRefs = false,
                substitutionsRefs = false,
                skippedExercisesRefs = false,
                algoOutputsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (setLogsRefs) db.setLogs,
                    if (substitutionsRefs) db.substitutions,
                    if (skippedExercisesRefs) db.skippedExercises,
                    if (algoOutputsRefs) db.algoOutputs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (setLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          SetLog,
                          $SetLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._setLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).setLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (substitutionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          Substitution,
                          $SubstitutionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._substitutionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).substitutionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (skippedExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          SkippedExercise,
                          $SkippedExercisesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._skippedExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).skippedExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (algoOutputsRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          AlgoOutput,
                          $AlgoOutputsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._algoOutputsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).algoOutputsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({
        bool setLogsRefs,
        bool substitutionsRefs,
        bool skippedExercisesRefs,
        bool algoOutputsRefs,
      })
    >;
typedef $$SetLogsTableCreateCompanionBuilder = SetLogsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  required String phase,
  required String id,
  required String sessionId,
  required String exerciseId,
  required int setIndex,
  required String setType,
  Value<String> side,
  required double loadKg,
  Value<double?> bwUsedKg,
  Value<int?> reps,
  Value<int?> rir,
  Value<int?> durationS,
  required DateTime completedAt,
  Value<double?> targetLoadKg,
  Value<int?> targetReps,
  Value<int?> targetTimeS,
  Value<int?> pain,
  Value<String?> painLocation,
  Value<String?> note,
  Value<int> rowid,
});
typedef $$SetLogsTableUpdateCompanionBuilder = SetLogsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> phase,
  Value<String> id,
  Value<String> sessionId,
  Value<String> exerciseId,
  Value<int> setIndex,
  Value<String> setType,
  Value<String> side,
  Value<double> loadKg,
  Value<double?> bwUsedKg,
  Value<int?> reps,
  Value<int?> rir,
  Value<int?> durationS,
  Value<DateTime> completedAt,
  Value<double?> targetLoadKg,
  Value<int?> targetReps,
  Value<int?> targetTimeS,
  Value<int?> pain,
  Value<String?> painLocation,
  Value<String?> note,
  Value<int> rowid,
});

final class $$SetLogsTableReferences
    extends BaseReferences<_$AppDatabase, $SetLogsTable, SetLog> {
  $$SetLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('set_logs__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('set_logs__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SetLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setIndex => $composableBuilder(
    column: $table.setIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get loadKg => $composableBuilder(
    column: $table.loadKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bwUsedKg => $composableBuilder(
    column: $table.bwUsedKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetLoadKg => $composableBuilder(
    column: $table.targetLoadKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetTimeS => $composableBuilder(
    column: $table.targetTimeS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pain => $composableBuilder(
    column: $table.pain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get painLocation => $composableBuilder(
    column: $table.painLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setIndex => $composableBuilder(
    column: $table.setIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get loadKg => $composableBuilder(
    column: $table.loadKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bwUsedKg => $composableBuilder(
    column: $table.bwUsedKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetLoadKg => $composableBuilder(
    column: $table.targetLoadKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetTimeS => $composableBuilder(
    column: $table.targetTimeS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pain => $composableBuilder(
    column: $table.pain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get painLocation => $composableBuilder(
    column: $table.painLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setIndex =>
      $composableBuilder(column: $table.setIndex, builder: (column) => column);

  GeneratedColumn<String> get setType =>
      $composableBuilder(column: $table.setType, builder: (column) => column);

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<double> get loadKg =>
      $composableBuilder(column: $table.loadKg, builder: (column) => column);

  GeneratedColumn<double> get bwUsedKg =>
      $composableBuilder(column: $table.bwUsedKg, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get rir =>
      $composableBuilder(column: $table.rir, builder: (column) => column);

  GeneratedColumn<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetLoadKg => $composableBuilder(
    column: $table.targetLoadKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetTimeS => $composableBuilder(
    column: $table.targetTimeS,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pain =>
      $composableBuilder(column: $table.pain, builder: (column) => column);

  GeneratedColumn<String> get painLocation => $composableBuilder(
    column: $table.painLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SetLogsTable,
          SetLog,
          $$SetLogsTableFilterComposer,
          $$SetLogsTableOrderingComposer,
          $$SetLogsTableAnnotationComposer,
          $$SetLogsTableCreateCompanionBuilder,
          $$SetLogsTableUpdateCompanionBuilder,
          (SetLog, $$SetLogsTableReferences),
          SetLog,
          PrefetchHooks Function({bool sessionId, bool exerciseId})
        > {
  $$SetLogsTableTableManager(_$AppDatabase db, $SetLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> setIndex = const Value.absent(),
                Value<String> setType = const Value.absent(),
                Value<String> side = const Value.absent(),
                Value<double> loadKg = const Value.absent(),
                Value<double?> bwUsedKg = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<int?> rir = const Value.absent(),
                Value<int?> durationS = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<double?> targetLoadKg = const Value.absent(),
                Value<int?> targetReps = const Value.absent(),
                Value<int?> targetTimeS = const Value.absent(),
                Value<int?> pain = const Value.absent(),
                Value<String?> painLocation = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetLogsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setIndex: setIndex,
                setType: setType,
                side: side,
                loadKg: loadKg,
                bwUsedKg: bwUsedKg,
                reps: reps,
                rir: rir,
                durationS: durationS,
                completedAt: completedAt,
                targetLoadKg: targetLoadKg,
                targetReps: targetReps,
                targetTimeS: targetTimeS,
                pain: pain,
                painLocation: painLocation,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String sessionId,
                required String exerciseId,
                required int setIndex,
                required String setType,
                Value<String> side = const Value.absent(),
                required double loadKg,
                Value<double?> bwUsedKg = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<int?> rir = const Value.absent(),
                Value<int?> durationS = const Value.absent(),
                required DateTime completedAt,
                Value<double?> targetLoadKg = const Value.absent(),
                Value<int?> targetReps = const Value.absent(),
                Value<int?> targetTimeS = const Value.absent(),
                Value<int?> pain = const Value.absent(),
                Value<String?> painLocation = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetLogsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setIndex: setIndex,
                setType: setType,
                side: side,
                loadKg: loadKg,
                bwUsedKg: bwUsedKg,
                reps: reps,
                rir: rir,
                durationS: durationS,
                completedAt: completedAt,
                targetLoadKg: targetLoadKg,
                targetReps: targetReps,
                targetTimeS: targetTimeS,
                pain: pain,
                painLocation: painLocation,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetLogsTable, SetLog>(table),
                  $$SetLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$SetLogsTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$SetLogsTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exerciseId,
                        referencedTable: $$SetLogsTableReferences
                            ._exerciseIdTable(db),
                        referencedColumn: $$SetLogsTableReferences
                            ._exerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SetLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SetLogsTable,
      SetLog,
      $$SetLogsTableFilterComposer,
      $$SetLogsTableOrderingComposer,
      $$SetLogsTableAnnotationComposer,
      $$SetLogsTableCreateCompanionBuilder,
      $$SetLogsTableUpdateCompanionBuilder,
      (SetLog, $$SetLogsTableReferences),
      SetLog,
      PrefetchHooks Function({bool sessionId, bool exerciseId})
    >;
typedef $$SubstitutionsTableCreateCompanionBuilder =
    SubstitutionsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String sessionId,
      required String plannedExerciseId,
      required String usedExerciseId,
      Value<String?> reason,
      Value<int> rowid,
    });
typedef $$SubstitutionsTableUpdateCompanionBuilder =
    SubstitutionsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> sessionId,
      Value<String> plannedExerciseId,
      Value<String> usedExerciseId,
      Value<String?> reason,
      Value<int> rowid,
    });

final class $$SubstitutionsTableReferences
    extends BaseReferences<_$AppDatabase, $SubstitutionsTable, Substitution> {
  $$SubstitutionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('substitutions__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _plannedExerciseIdTable(_$AppDatabase db) => db
      .exercises
      .createAlias('substitutions__planned_exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get plannedExerciseId {
    final $_column = $_itemColumn<String>('planned_exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plannedExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _usedExerciseIdTable(_$AppDatabase db) => db.exercises
      .createAlias('substitutions__used_exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get usedExerciseId {
    final $_column = $_itemColumn<String>('used_exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usedExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SubstitutionsTableFilterComposer
    extends Composer<_$AppDatabase, $SubstitutionsTable> {
  $$SubstitutionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get plannedExerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get usedExerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubstitutionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubstitutionsTable> {
  $$SubstitutionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get plannedExerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get usedExerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubstitutionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubstitutionsTable> {
  $$SubstitutionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get plannedExerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get usedExerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usedExerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubstitutionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubstitutionsTable,
          Substitution,
          $$SubstitutionsTableFilterComposer,
          $$SubstitutionsTableOrderingComposer,
          $$SubstitutionsTableAnnotationComposer,
          $$SubstitutionsTableCreateCompanionBuilder,
          $$SubstitutionsTableUpdateCompanionBuilder,
          (Substitution, $$SubstitutionsTableReferences),
          Substitution,
          PrefetchHooks Function({
            bool sessionId,
            bool plannedExerciseId,
            bool usedExerciseId,
          })
        > {
  $$SubstitutionsTableTableManager(_$AppDatabase db, $SubstitutionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubstitutionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubstitutionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubstitutionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> plannedExerciseId = const Value.absent(),
                Value<String> usedExerciseId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubstitutionsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                plannedExerciseId: plannedExerciseId,
                usedExerciseId: usedExerciseId,
                reason: reason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String sessionId,
                required String plannedExerciseId,
                required String usedExerciseId,
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubstitutionsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                plannedExerciseId: plannedExerciseId,
                usedExerciseId: usedExerciseId,
                reason: reason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SubstitutionsTable, Substitution>(table),
                  $$SubstitutionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionId = false,
                plannedExerciseId = false,
                usedExerciseId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable: $$SubstitutionsTableReferences
                                ._sessionIdTable(db),
                            referencedColumn: $$SubstitutionsTableReferences
                                ._sessionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (plannedExerciseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.plannedExerciseId,
                            referencedTable: $$SubstitutionsTableReferences
                                ._plannedExerciseIdTable(db),
                            referencedColumn: $$SubstitutionsTableReferences
                                ._plannedExerciseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (usedExerciseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usedExerciseId,
                            referencedTable: $$SubstitutionsTableReferences
                                ._usedExerciseIdTable(db),
                            referencedColumn: $$SubstitutionsTableReferences
                                ._usedExerciseIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$SubstitutionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubstitutionsTable,
      Substitution,
      $$SubstitutionsTableFilterComposer,
      $$SubstitutionsTableOrderingComposer,
      $$SubstitutionsTableAnnotationComposer,
      $$SubstitutionsTableCreateCompanionBuilder,
      $$SubstitutionsTableUpdateCompanionBuilder,
      (Substitution, $$SubstitutionsTableReferences),
      Substitution,
      PrefetchHooks Function({
        bool sessionId,
        bool plannedExerciseId,
        bool usedExerciseId,
      })
    >;
typedef $$SkippedExercisesTableCreateCompanionBuilder =
    SkippedExercisesCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String sessionId,
      required String exerciseId,
      Value<String?> reason,
      Value<int> rowid,
    });
typedef $$SkippedExercisesTableUpdateCompanionBuilder =
    SkippedExercisesCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<String?> reason,
      Value<int> rowid,
    });

final class $$SkippedExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $SkippedExercisesTable, SkippedExercise> {
  $$SkippedExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('skipped_exercises__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('skipped_exercises__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkippedExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $SkippedExercisesTable> {
  $$SkippedExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkippedExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $SkippedExercisesTable> {
  $$SkippedExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkippedExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SkippedExercisesTable> {
  $$SkippedExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkippedExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SkippedExercisesTable,
          SkippedExercise,
          $$SkippedExercisesTableFilterComposer,
          $$SkippedExercisesTableOrderingComposer,
          $$SkippedExercisesTableAnnotationComposer,
          $$SkippedExercisesTableCreateCompanionBuilder,
          $$SkippedExercisesTableUpdateCompanionBuilder,
          (SkippedExercise, $$SkippedExercisesTableReferences),
          SkippedExercise,
          PrefetchHooks Function({bool sessionId, bool exerciseId})
        > {
  $$SkippedExercisesTableTableManager(
    _$AppDatabase db,
    $SkippedExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkippedExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkippedExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkippedExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkippedExercisesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                reason: reason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String sessionId,
                required String exerciseId,
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkippedExercisesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                reason: reason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SkippedExercisesTable, SkippedExercise>(table),
                  $$SkippedExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$SkippedExercisesTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$SkippedExercisesTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exerciseId,
                        referencedTable: $$SkippedExercisesTableReferences
                            ._exerciseIdTable(db),
                        referencedColumn: $$SkippedExercisesTableReferences
                            ._exerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SkippedExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SkippedExercisesTable,
      SkippedExercise,
      $$SkippedExercisesTableFilterComposer,
      $$SkippedExercisesTableOrderingComposer,
      $$SkippedExercisesTableAnnotationComposer,
      $$SkippedExercisesTableCreateCompanionBuilder,
      $$SkippedExercisesTableUpdateCompanionBuilder,
      (SkippedExercise, $$SkippedExercisesTableReferences),
      SkippedExercise,
      PrefetchHooks Function({bool sessionId, bool exerciseId})
    >;
typedef $$BodyWeightsTableCreateCompanionBuilder =
    BodyWeightsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      required DateTime measuredAt,
      required double kg,
      Value<String> source,
      Value<String?> origin,
      Value<int> rowid,
    });
typedef $$BodyWeightsTableUpdateCompanionBuilder =
    BodyWeightsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<DateTime> measuredAt,
      Value<double> kg,
      Value<String> source,
      Value<String?> origin,
      Value<int> rowid,
    });

class $$BodyWeightsTableFilterComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyWeightsTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyWeightsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);
}

class $$BodyWeightsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BodyWeightsTable,
          BodyWeight,
          $$BodyWeightsTableFilterComposer,
          $$BodyWeightsTableOrderingComposer,
          $$BodyWeightsTableAnnotationComposer,
          $$BodyWeightsTableCreateCompanionBuilder,
          $$BodyWeightsTableUpdateCompanionBuilder,
          (
            BodyWeight,
            BaseReferences<_$AppDatabase, $BodyWeightsTable, BodyWeight>,
          ),
          BodyWeight,
          PrefetchHooks Function()
        > {
  $$BodyWeightsTableTableManager(_$AppDatabase db, $BodyWeightsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyWeightsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyWeightsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyWeightsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<double> kg = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyWeightsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                measuredAt: measuredAt,
                kg: kg,
                source: source,
                origin: origin,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                required DateTime measuredAt,
                required double kg,
                Value<String> source = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyWeightsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                measuredAt: measuredAt,
                kg: kg,
                source: source,
                origin: origin,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BodyWeightsTable, BodyWeight>(table),
                  BaseReferences<_$AppDatabase, $BodyWeightsTable, BodyWeight>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyWeightsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BodyWeightsTable,
      BodyWeight,
      $$BodyWeightsTableFilterComposer,
      $$BodyWeightsTableOrderingComposer,
      $$BodyWeightsTableAnnotationComposer,
      $$BodyWeightsTableCreateCompanionBuilder,
      $$BodyWeightsTableUpdateCompanionBuilder,
      (
        BodyWeight,
        BaseReferences<_$AppDatabase, $BodyWeightsTable, BodyWeight>,
      ),
      BodyWeight,
      PrefetchHooks Function()
    >;
typedef $$AlgoOutputsTableCreateCompanionBuilder =
    AlgoOutputsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String sessionId,
      required String exerciseId,
      required double e,
      required double eHat,
      Value<double?> slope,
      required double rate,
      required double sessionRate,
      required double repLoss,
      Value<double?> rho,
      Value<double?> carryExponent,
      required String events,
      required String nextLoads,
      required String nextTargets,
      required bool inBridge,
      Value<double?> sessionRho,
      Value<String?> deloadWeekDecided,
      Value<int> rowid,
    });
typedef $$AlgoOutputsTableUpdateCompanionBuilder =
    AlgoOutputsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<double> e,
      Value<double> eHat,
      Value<double?> slope,
      Value<double> rate,
      Value<double> sessionRate,
      Value<double> repLoss,
      Value<double?> rho,
      Value<double?> carryExponent,
      Value<String> events,
      Value<String> nextLoads,
      Value<String> nextTargets,
      Value<bool> inBridge,
      Value<double?> sessionRho,
      Value<String?> deloadWeekDecided,
      Value<int> rowid,
    });

final class $$AlgoOutputsTableReferences
    extends BaseReferences<_$AppDatabase, $AlgoOutputsTable, AlgoOutput> {
  $$AlgoOutputsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('algo_outputs__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('algo_outputs__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AlgoOutputsTableFilterComposer
    extends Composer<_$AppDatabase, $AlgoOutputsTable> {
  $$AlgoOutputsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get e => $composableBuilder(
    column: $table.e,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get eHat => $composableBuilder(
    column: $table.eHat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get slope => $composableBuilder(
    column: $table.slope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sessionRate => $composableBuilder(
    column: $table.sessionRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get repLoss => $composableBuilder(
    column: $table.repLoss,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rho => $composableBuilder(
    column: $table.rho,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carryExponent => $composableBuilder(
    column: $table.carryExponent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get events => $composableBuilder(
    column: $table.events,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextLoads => $composableBuilder(
    column: $table.nextLoads,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextTargets => $composableBuilder(
    column: $table.nextTargets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inBridge => $composableBuilder(
    column: $table.inBridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sessionRho => $composableBuilder(
    column: $table.sessionRho,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deloadWeekDecided => $composableBuilder(
    column: $table.deloadWeekDecided,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlgoOutputsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlgoOutputsTable> {
  $$AlgoOutputsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get e => $composableBuilder(
    column: $table.e,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get eHat => $composableBuilder(
    column: $table.eHat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get slope => $composableBuilder(
    column: $table.slope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sessionRate => $composableBuilder(
    column: $table.sessionRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get repLoss => $composableBuilder(
    column: $table.repLoss,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rho => $composableBuilder(
    column: $table.rho,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carryExponent => $composableBuilder(
    column: $table.carryExponent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get events => $composableBuilder(
    column: $table.events,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextLoads => $composableBuilder(
    column: $table.nextLoads,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextTargets => $composableBuilder(
    column: $table.nextTargets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inBridge => $composableBuilder(
    column: $table.inBridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sessionRho => $composableBuilder(
    column: $table.sessionRho,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deloadWeekDecided => $composableBuilder(
    column: $table.deloadWeekDecided,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlgoOutputsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlgoOutputsTable> {
  $$AlgoOutputsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<double> get e =>
      $composableBuilder(column: $table.e, builder: (column) => column);

  GeneratedColumn<double> get eHat =>
      $composableBuilder(column: $table.eHat, builder: (column) => column);

  GeneratedColumn<double> get slope =>
      $composableBuilder(column: $table.slope, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<double> get sessionRate => $composableBuilder(
    column: $table.sessionRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get repLoss =>
      $composableBuilder(column: $table.repLoss, builder: (column) => column);

  GeneratedColumn<double> get rho =>
      $composableBuilder(column: $table.rho, builder: (column) => column);

  GeneratedColumn<double> get carryExponent => $composableBuilder(
    column: $table.carryExponent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get events =>
      $composableBuilder(column: $table.events, builder: (column) => column);

  GeneratedColumn<String> get nextLoads =>
      $composableBuilder(column: $table.nextLoads, builder: (column) => column);

  GeneratedColumn<String> get nextTargets => $composableBuilder(
    column: $table.nextTargets,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get inBridge =>
      $composableBuilder(column: $table.inBridge, builder: (column) => column);

  GeneratedColumn<double> get sessionRho => $composableBuilder(
    column: $table.sessionRho,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deloadWeekDecided => $composableBuilder(
    column: $table.deloadWeekDecided,
    builder: (column) => column,
  );

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlgoOutputsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlgoOutputsTable,
          AlgoOutput,
          $$AlgoOutputsTableFilterComposer,
          $$AlgoOutputsTableOrderingComposer,
          $$AlgoOutputsTableAnnotationComposer,
          $$AlgoOutputsTableCreateCompanionBuilder,
          $$AlgoOutputsTableUpdateCompanionBuilder,
          (AlgoOutput, $$AlgoOutputsTableReferences),
          AlgoOutput,
          PrefetchHooks Function({bool sessionId, bool exerciseId})
        > {
  $$AlgoOutputsTableTableManager(_$AppDatabase db, $AlgoOutputsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlgoOutputsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlgoOutputsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlgoOutputsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<double> e = const Value.absent(),
                Value<double> eHat = const Value.absent(),
                Value<double?> slope = const Value.absent(),
                Value<double> rate = const Value.absent(),
                Value<double> sessionRate = const Value.absent(),
                Value<double> repLoss = const Value.absent(),
                Value<double?> rho = const Value.absent(),
                Value<double?> carryExponent = const Value.absent(),
                Value<String> events = const Value.absent(),
                Value<String> nextLoads = const Value.absent(),
                Value<String> nextTargets = const Value.absent(),
                Value<bool> inBridge = const Value.absent(),
                Value<double?> sessionRho = const Value.absent(),
                Value<String?> deloadWeekDecided = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlgoOutputsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                sessionId: sessionId,
                exerciseId: exerciseId,
                e: e,
                eHat: eHat,
                slope: slope,
                rate: rate,
                sessionRate: sessionRate,
                repLoss: repLoss,
                rho: rho,
                carryExponent: carryExponent,
                events: events,
                nextLoads: nextLoads,
                nextTargets: nextTargets,
                inBridge: inBridge,
                sessionRho: sessionRho,
                deloadWeekDecided: deloadWeekDecided,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String sessionId,
                required String exerciseId,
                required double e,
                required double eHat,
                Value<double?> slope = const Value.absent(),
                required double rate,
                required double sessionRate,
                required double repLoss,
                Value<double?> rho = const Value.absent(),
                Value<double?> carryExponent = const Value.absent(),
                required String events,
                required String nextLoads,
                required String nextTargets,
                required bool inBridge,
                Value<double?> sessionRho = const Value.absent(),
                Value<String?> deloadWeekDecided = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlgoOutputsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                sessionId: sessionId,
                exerciseId: exerciseId,
                e: e,
                eHat: eHat,
                slope: slope,
                rate: rate,
                sessionRate: sessionRate,
                repLoss: repLoss,
                rho: rho,
                carryExponent: carryExponent,
                events: events,
                nextLoads: nextLoads,
                nextTargets: nextTargets,
                inBridge: inBridge,
                sessionRho: sessionRho,
                deloadWeekDecided: deloadWeekDecided,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlgoOutputsTable, AlgoOutput>(table),
                  $$AlgoOutputsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$AlgoOutputsTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$AlgoOutputsTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exerciseId,
                        referencedTable: $$AlgoOutputsTableReferences
                            ._exerciseIdTable(db),
                        referencedColumn: $$AlgoOutputsTableReferences
                            ._exerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AlgoOutputsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlgoOutputsTable,
      AlgoOutput,
      $$AlgoOutputsTableFilterComposer,
      $$AlgoOutputsTableOrderingComposer,
      $$AlgoOutputsTableAnnotationComposer,
      $$AlgoOutputsTableCreateCompanionBuilder,
      $$AlgoOutputsTableUpdateCompanionBuilder,
      (AlgoOutput, $$AlgoOutputsTableReferences),
      AlgoOutput,
      PrefetchHooks Function({bool sessionId, bool exerciseId})
    >;
typedef $$AuditLogTableCreateCompanionBuilder = AuditLogCompanion Function({
  Value<int> id,
  required String tableName_,
  required String rowId,
  required String field,
  Value<String?> oldValue,
  Value<String?> newValue,
  required DateTime editedAt,
});
typedef $$AuditLogTableUpdateCompanionBuilder = AuditLogCompanion Function({
  Value<int> id,
  Value<String> tableName_,
  Value<String> rowId,
  Value<String> field,
  Value<String?> oldValue,
  Value<String?> newValue,
  Value<DateTime> editedAt,
});

class $$AuditLogTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogTable> {
  $$AuditLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tableName_ => $composableBuilder(
    column: $table.tableName_,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get field => $composableBuilder(
    column: $table.field,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogTable> {
  $$AuditLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tableName_ => $composableBuilder(
    column: $table.tableName_,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get field => $composableBuilder(
    column: $table.field,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogTable> {
  $$AuditLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tableName_ => $composableBuilder(
    column: $table.tableName_,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<String> get field =>
      $composableBuilder(column: $table.field, builder: (column) => column);

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);

  GeneratedColumn<DateTime> get editedAt =>
      $composableBuilder(column: $table.editedAt, builder: (column) => column);
}

class $$AuditLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogTable,
          AuditLogData,
          $$AuditLogTableFilterComposer,
          $$AuditLogTableOrderingComposer,
          $$AuditLogTableAnnotationComposer,
          $$AuditLogTableCreateCompanionBuilder,
          $$AuditLogTableUpdateCompanionBuilder,
          (
            AuditLogData,
            BaseReferences<_$AppDatabase, $AuditLogTable, AuditLogData>,
          ),
          AuditLogData,
          PrefetchHooks Function()
        > {
  $$AuditLogTableTableManager(_$AppDatabase db, $AuditLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tableName_ = const Value.absent(),
                Value<String> rowId = const Value.absent(),
                Value<String> field = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<DateTime> editedAt = const Value.absent(),
              }) => AuditLogCompanion(
                id: id,
                tableName_: tableName_,
                rowId: rowId,
                field: field,
                oldValue: oldValue,
                newValue: newValue,
                editedAt: editedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tableName_,
                required String rowId,
                required String field,
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                required DateTime editedAt,
              }) => AuditLogCompanion.insert(
                id: id,
                tableName_: tableName_,
                rowId: rowId,
                field: field,
                oldValue: oldValue,
                newValue: newValue,
                editedAt: editedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogTable, AuditLogData>(table),
                  BaseReferences<_$AppDatabase, $AuditLogTable, AuditLogData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogTable,
      AuditLogData,
      $$AuditLogTableFilterComposer,
      $$AuditLogTableOrderingComposer,
      $$AuditLogTableAnnotationComposer,
      $$AuditLogTableCreateCompanionBuilder,
      $$AuditLogTableUpdateCompanionBuilder,
      (
        AuditLogData,
        BaseReferences<_$AppDatabase, $AuditLogTable, AuditLogData>,
      ),
      AuditLogData,
      PrefetchHooks Function()
    >;
typedef $$KeyValuesTableCreateCompanionBuilder = KeyValuesCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$KeyValuesTableUpdateCompanionBuilder = KeyValuesCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$KeyValuesTableFilterComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KeyValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KeyValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KeyValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KeyValuesTable,
          KeyValue,
          $$KeyValuesTableFilterComposer,
          $$KeyValuesTableOrderingComposer,
          $$KeyValuesTableAnnotationComposer,
          $$KeyValuesTableCreateCompanionBuilder,
          $$KeyValuesTableUpdateCompanionBuilder,
          (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
          KeyValue,
          PrefetchHooks Function()
        > {
  $$KeyValuesTableTableManager(_$AppDatabase db, $KeyValuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KeyValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KeyValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KeyValuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => KeyValuesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => KeyValuesCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KeyValuesTable, KeyValue>(table),
                  BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KeyValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KeyValuesTable,
      KeyValue,
      $$KeyValuesTableFilterComposer,
      $$KeyValuesTableOrderingComposer,
      $$KeyValuesTableAnnotationComposer,
      $$KeyValuesTableCreateCompanionBuilder,
      $$KeyValuesTableUpdateCompanionBuilder,
      (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
      KeyValue,
      PrefetchHooks Function()
    >;
typedef $$MorningCheckinsTableCreateCompanionBuilder =
    MorningCheckinsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      Value<int?> energy,
      Value<int?> mood,
      Value<int?> stress,
      Value<int?> sleepQuality,
      Value<int?> soreness,
      Value<String?> illness,
      Value<int?> alcoholPrevDayUnits,
      required DateTime checkinTime,
      Value<bool> checkinLate,
      Value<int> rowid,
    });
typedef $$MorningCheckinsTableUpdateCompanionBuilder =
    MorningCheckinsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<int?> energy,
      Value<int?> mood,
      Value<int?> stress,
      Value<int?> sleepQuality,
      Value<int?> soreness,
      Value<String?> illness,
      Value<int?> alcoholPrevDayUnits,
      Value<DateTime> checkinTime,
      Value<bool> checkinLate,
      Value<int> rowid,
    });

class $$MorningCheckinsTableFilterComposer
    extends Composer<_$AppDatabase, $MorningCheckinsTable> {
  $$MorningCheckinsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stress => $composableBuilder(
    column: $table.stress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get soreness => $composableBuilder(
    column: $table.soreness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get illness => $composableBuilder(
    column: $table.illness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alcoholPrevDayUnits => $composableBuilder(
    column: $table.alcoholPrevDayUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get checkinLate => $composableBuilder(
    column: $table.checkinLate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MorningCheckinsTableOrderingComposer
    extends Composer<_$AppDatabase, $MorningCheckinsTable> {
  $$MorningCheckinsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stress => $composableBuilder(
    column: $table.stress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get soreness => $composableBuilder(
    column: $table.soreness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get illness => $composableBuilder(
    column: $table.illness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alcoholPrevDayUnits => $composableBuilder(
    column: $table.alcoholPrevDayUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get checkinLate => $composableBuilder(
    column: $table.checkinLate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MorningCheckinsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MorningCheckinsTable> {
  $$MorningCheckinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<int> get stress =>
      $composableBuilder(column: $table.stress, builder: (column) => column);

  GeneratedColumn<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<int> get soreness =>
      $composableBuilder(column: $table.soreness, builder: (column) => column);

  GeneratedColumn<String> get illness =>
      $composableBuilder(column: $table.illness, builder: (column) => column);

  GeneratedColumn<int> get alcoholPrevDayUnits => $composableBuilder(
    column: $table.alcoholPrevDayUnits,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get checkinLate => $composableBuilder(
    column: $table.checkinLate,
    builder: (column) => column,
  );
}

class $$MorningCheckinsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MorningCheckinsTable,
          MorningCheckin,
          $$MorningCheckinsTableFilterComposer,
          $$MorningCheckinsTableOrderingComposer,
          $$MorningCheckinsTableAnnotationComposer,
          $$MorningCheckinsTableCreateCompanionBuilder,
          $$MorningCheckinsTableUpdateCompanionBuilder,
          (
            MorningCheckin,
            BaseReferences<
              _$AppDatabase,
              $MorningCheckinsTable,
              MorningCheckin
            >,
          ),
          MorningCheckin,
          PrefetchHooks Function()
        > {
  $$MorningCheckinsTableTableManager(
    _$AppDatabase db,
    $MorningCheckinsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MorningCheckinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MorningCheckinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MorningCheckinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int?> energy = const Value.absent(),
                Value<int?> mood = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<int?> soreness = const Value.absent(),
                Value<String?> illness = const Value.absent(),
                Value<int?> alcoholPrevDayUnits = const Value.absent(),
                Value<DateTime> checkinTime = const Value.absent(),
                Value<bool> checkinLate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MorningCheckinsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                energy: energy,
                mood: mood,
                stress: stress,
                sleepQuality: sleepQuality,
                soreness: soreness,
                illness: illness,
                alcoholPrevDayUnits: alcoholPrevDayUnits,
                checkinTime: checkinTime,
                checkinLate: checkinLate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                Value<int?> energy = const Value.absent(),
                Value<int?> mood = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<int?> soreness = const Value.absent(),
                Value<String?> illness = const Value.absent(),
                Value<int?> alcoholPrevDayUnits = const Value.absent(),
                required DateTime checkinTime,
                Value<bool> checkinLate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MorningCheckinsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                energy: energy,
                mood: mood,
                stress: stress,
                sleepQuality: sleepQuality,
                soreness: soreness,
                illness: illness,
                alcoholPrevDayUnits: alcoholPrevDayUnits,
                checkinTime: checkinTime,
                checkinLate: checkinLate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MorningCheckinsTable, MorningCheckin>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MorningCheckinsTable,
                    MorningCheckin
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MorningCheckinsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MorningCheckinsTable,
      MorningCheckin,
      $$MorningCheckinsTableFilterComposer,
      $$MorningCheckinsTableOrderingComposer,
      $$MorningCheckinsTableAnnotationComposer,
      $$MorningCheckinsTableCreateCompanionBuilder,
      $$MorningCheckinsTableUpdateCompanionBuilder,
      (
        MorningCheckin,
        BaseReferences<_$AppDatabase, $MorningCheckinsTable, MorningCheckin>,
      ),
      MorningCheckin,
      PrefetchHooks Function()
    >;
typedef $$CaffeineEventsTableCreateCompanionBuilder =
    CaffeineEventsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required DateTime at,
      required String date,
      Value<int> amount,
      Value<String> type,
      Value<int> rowid,
    });
typedef $$CaffeineEventsTableUpdateCompanionBuilder =
    CaffeineEventsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<DateTime> at,
      Value<String> date,
      Value<int> amount,
      Value<String> type,
      Value<int> rowid,
    });

class $$CaffeineEventsTableFilterComposer
    extends Composer<_$AppDatabase, $CaffeineEventsTable> {
  $$CaffeineEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CaffeineEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $CaffeineEventsTable> {
  $$CaffeineEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CaffeineEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CaffeineEventsTable> {
  $$CaffeineEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$CaffeineEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CaffeineEventsTable,
          CaffeineEvent,
          $$CaffeineEventsTableFilterComposer,
          $$CaffeineEventsTableOrderingComposer,
          $$CaffeineEventsTableAnnotationComposer,
          $$CaffeineEventsTableCreateCompanionBuilder,
          $$CaffeineEventsTableUpdateCompanionBuilder,
          (
            CaffeineEvent,
            BaseReferences<_$AppDatabase, $CaffeineEventsTable, CaffeineEvent>,
          ),
          CaffeineEvent,
          PrefetchHooks Function()
        > {
  $$CaffeineEventsTableTableManager(
    _$AppDatabase db,
    $CaffeineEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CaffeineEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CaffeineEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CaffeineEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CaffeineEventsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                at: at,
                date: date,
                amount: amount,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required DateTime at,
                required String date,
                Value<int> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CaffeineEventsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                at: at,
                date: date,
                amount: amount,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CaffeineEventsTable, CaffeineEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CaffeineEventsTable,
                    CaffeineEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CaffeineEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CaffeineEventsTable,
      CaffeineEvent,
      $$CaffeineEventsTableFilterComposer,
      $$CaffeineEventsTableOrderingComposer,
      $$CaffeineEventsTableAnnotationComposer,
      $$CaffeineEventsTableCreateCompanionBuilder,
      $$CaffeineEventsTableUpdateCompanionBuilder,
      (
        CaffeineEvent,
        BaseReferences<_$AppDatabase, $CaffeineEventsTable, CaffeineEvent>,
      ),
      CaffeineEvent,
      PrefetchHooks Function()
    >;
typedef $$MealEventsTableCreateCompanionBuilder = MealEventsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  required String phase,
  required String id,
  required DateTime at,
  required String date,
  required String size,
  Value<int> rowid,
});
typedef $$MealEventsTableUpdateCompanionBuilder = MealEventsCompanion Function({
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> phase,
  Value<String> id,
  Value<DateTime> at,
  Value<String> date,
  Value<String> size,
  Value<int> rowid,
});

class $$MealEventsTableFilterComposer
    extends Composer<_$AppDatabase, $MealEventsTable> {
  $$MealEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealEventsTable> {
  $$MealEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealEventsTable> {
  $$MealEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);
}

class $$MealEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealEventsTable,
          MealEvent,
          $$MealEventsTableFilterComposer,
          $$MealEventsTableOrderingComposer,
          $$MealEventsTableAnnotationComposer,
          $$MealEventsTableCreateCompanionBuilder,
          $$MealEventsTableUpdateCompanionBuilder,
          (
            MealEvent,
            BaseReferences<_$AppDatabase, $MealEventsTable, MealEvent>,
          ),
          MealEvent,
          PrefetchHooks Function()
        > {
  $$MealEventsTableTableManager(_$AppDatabase db, $MealEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> size = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealEventsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                at: at,
                date: date,
                size: size,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required DateTime at,
                required String date,
                required String size,
                Value<int> rowid = const Value.absent(),
              }) => MealEventsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                at: at,
                date: date,
                size: size,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealEventsTable, MealEvent>(table),
                  BaseReferences<_$AppDatabase, $MealEventsTable, MealEvent>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealEventsTable,
      MealEvent,
      $$MealEventsTableFilterComposer,
      $$MealEventsTableOrderingComposer,
      $$MealEventsTableAnnotationComposer,
      $$MealEventsTableCreateCompanionBuilder,
      $$MealEventsTableUpdateCompanionBuilder,
      (MealEvent, BaseReferences<_$AppDatabase, $MealEventsTable, MealEvent>),
      MealEvent,
      PrefetchHooks Function()
    >;
typedef $$EveningCheckinsTableCreateCompanionBuilder =
    EveningCheckinsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      Value<String?> proteinTargetHit,
      Value<int?> proteinTargetG,
      Value<String?> notes,
      required DateTime checkinTime,
      Value<String> source,
      Value<int> rowid,
    });
typedef $$EveningCheckinsTableUpdateCompanionBuilder =
    EveningCheckinsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<String?> proteinTargetHit,
      Value<int?> proteinTargetG,
      Value<String?> notes,
      Value<DateTime> checkinTime,
      Value<String> source,
      Value<int> rowid,
    });

final class $$EveningCheckinsTableReferences
    extends
        BaseReferences<_$AppDatabase, $EveningCheckinsTable, EveningCheckin> {
  $$EveningCheckinsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SupplementIntakesTable, List<SupplementIntake>>
  _supplementIntakesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.supplementIntakes,
        aliasName:
            'evening_checkins__id__supplement_intakes__evening_checkin_id',
      );

  $$SupplementIntakesTableProcessedTableManager get supplementIntakesRefs {
    final manager =
        $$SupplementIntakesTableTableManager(
          $_db,
          $_db.supplementIntakes,
        ).filter(
          (f) => f.eveningCheckinId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _supplementIntakesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EveningCheckinsTableFilterComposer
    extends Composer<_$AppDatabase, $EveningCheckinsTable> {
  $$EveningCheckinsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proteinTargetHit => $composableBuilder(
    column: $table.proteinTargetHit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> supplementIntakesRefs(
    Expression<bool> Function($$SupplementIntakesTableFilterComposer f) f,
  ) {
    final $$SupplementIntakesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplementIntakes,
      getReferencedColumn: (t) => t.eveningCheckinId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplementIntakesTableFilterComposer(
            $db: $db,
            $table: $db.supplementIntakes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EveningCheckinsTableOrderingComposer
    extends Composer<_$AppDatabase, $EveningCheckinsTable> {
  $$EveningCheckinsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proteinTargetHit => $composableBuilder(
    column: $table.proteinTargetHit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EveningCheckinsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EveningCheckinsTable> {
  $$EveningCheckinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get proteinTargetHit => $composableBuilder(
    column: $table.proteinTargetHit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get checkinTime => $composableBuilder(
    column: $table.checkinTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  Expression<T> supplementIntakesRefs<T extends Object>(
    Expression<T> Function($$SupplementIntakesTableAnnotationComposer a) f,
  ) {
    final $$SupplementIntakesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.supplementIntakes,
          getReferencedColumn: (t) => t.eveningCheckinId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupplementIntakesTableAnnotationComposer(
                $db: $db,
                $table: $db.supplementIntakes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EveningCheckinsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EveningCheckinsTable,
          EveningCheckin,
          $$EveningCheckinsTableFilterComposer,
          $$EveningCheckinsTableOrderingComposer,
          $$EveningCheckinsTableAnnotationComposer,
          $$EveningCheckinsTableCreateCompanionBuilder,
          $$EveningCheckinsTableUpdateCompanionBuilder,
          (EveningCheckin, $$EveningCheckinsTableReferences),
          EveningCheckin,
          PrefetchHooks Function({bool supplementIntakesRefs})
        > {
  $$EveningCheckinsTableTableManager(
    _$AppDatabase db,
    $EveningCheckinsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EveningCheckinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EveningCheckinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EveningCheckinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String?> proteinTargetHit = const Value.absent(),
                Value<int?> proteinTargetG = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> checkinTime = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EveningCheckinsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                proteinTargetHit: proteinTargetHit,
                proteinTargetG: proteinTargetG,
                notes: notes,
                checkinTime: checkinTime,
                source: source,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                Value<String?> proteinTargetHit = const Value.absent(),
                Value<int?> proteinTargetG = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime checkinTime,
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EveningCheckinsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                proteinTargetHit: proteinTargetHit,
                proteinTargetG: proteinTargetG,
                notes: notes,
                checkinTime: checkinTime,
                source: source,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EveningCheckinsTable, EveningCheckin>(table),
                  $$EveningCheckinsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({supplementIntakesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (supplementIntakesRefs) db.supplementIntakes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (supplementIntakesRefs)
                    await $_getPrefetchedDataByColumns<
                      EveningCheckin,
                      $EveningCheckinsTable,
                      SupplementIntake,
                      $SupplementIntakesTable
                    >(
                      currentTable: table,
                      referencedTable: $$EveningCheckinsTableReferences
                          ._supplementIntakesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$EveningCheckinsTableReferences(
                            db,
                            table,
                            p0,
                          ).supplementIntakesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'evening_checkin_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EveningCheckinsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EveningCheckinsTable,
      EveningCheckin,
      $$EveningCheckinsTableFilterComposer,
      $$EveningCheckinsTableOrderingComposer,
      $$EveningCheckinsTableAnnotationComposer,
      $$EveningCheckinsTableCreateCompanionBuilder,
      $$EveningCheckinsTableUpdateCompanionBuilder,
      (EveningCheckin, $$EveningCheckinsTableReferences),
      EveningCheckin,
      PrefetchHooks Function({bool supplementIntakesRefs})
    >;
typedef $$SupplementIntakesTableCreateCompanionBuilder =
    SupplementIntakesCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String eveningCheckinId,
      required String date,
      required String supplementId,
      required String name,
      Value<double?> dose,
      Value<String?> unit,
      required bool taken,
      Value<int> rowid,
    });
typedef $$SupplementIntakesTableUpdateCompanionBuilder =
    SupplementIntakesCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> eveningCheckinId,
      Value<String> date,
      Value<String> supplementId,
      Value<String> name,
      Value<double?> dose,
      Value<String?> unit,
      Value<bool> taken,
      Value<int> rowid,
    });

final class $$SupplementIntakesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SupplementIntakesTable,
          SupplementIntake
        > {
  $$SupplementIntakesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EveningCheckinsTable _eveningCheckinIdTable(_$AppDatabase db) =>
      db.eveningCheckins.createAlias(
        'supplement_intakes__evening_checkin_id__evening_checkins__id',
      );

  $$EveningCheckinsTableProcessedTableManager get eveningCheckinId {
    final $_column = $_itemColumn<String>('evening_checkin_id')!;

    final manager = $$EveningCheckinsTableTableManager(
      $_db,
      $_db.eveningCheckins,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eveningCheckinIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SupplementIntakesTableFilterComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplementId => $composableBuilder(
    column: $table.supplementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get taken => $composableBuilder(
    column: $table.taken,
    builder: (column) => ColumnFilters(column),
  );

  $$EveningCheckinsTableFilterComposer get eveningCheckinId {
    final $$EveningCheckinsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eveningCheckinId,
      referencedTable: $db.eveningCheckins,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EveningCheckinsTableFilterComposer(
            $db: $db,
            $table: $db.eveningCheckins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplementId => $composableBuilder(
    column: $table.supplementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get taken => $composableBuilder(
    column: $table.taken,
    builder: (column) => ColumnOrderings(column),
  );

  $$EveningCheckinsTableOrderingComposer get eveningCheckinId {
    final $$EveningCheckinsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eveningCheckinId,
      referencedTable: $db.eveningCheckins,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EveningCheckinsTableOrderingComposer(
            $db: $db,
            $table: $db.eveningCheckins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get supplementId => $composableBuilder(
    column: $table.supplementId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<bool> get taken =>
      $composableBuilder(column: $table.taken, builder: (column) => column);

  $$EveningCheckinsTableAnnotationComposer get eveningCheckinId {
    final $$EveningCheckinsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eveningCheckinId,
      referencedTable: $db.eveningCheckins,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EveningCheckinsTableAnnotationComposer(
            $db: $db,
            $table: $db.eveningCheckins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplementIntakesTable,
          SupplementIntake,
          $$SupplementIntakesTableFilterComposer,
          $$SupplementIntakesTableOrderingComposer,
          $$SupplementIntakesTableAnnotationComposer,
          $$SupplementIntakesTableCreateCompanionBuilder,
          $$SupplementIntakesTableUpdateCompanionBuilder,
          (SupplementIntake, $$SupplementIntakesTableReferences),
          SupplementIntake,
          PrefetchHooks Function({bool eveningCheckinId})
        > {
  $$SupplementIntakesTableTableManager(
    _$AppDatabase db,
    $SupplementIntakesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplementIntakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplementIntakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplementIntakesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> eveningCheckinId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> supplementId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> dose = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<bool> taken = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupplementIntakesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                eveningCheckinId: eveningCheckinId,
                date: date,
                supplementId: supplementId,
                name: name,
                dose: dose,
                unit: unit,
                taken: taken,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String eveningCheckinId,
                required String date,
                required String supplementId,
                required String name,
                Value<double?> dose = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                required bool taken,
                Value<int> rowid = const Value.absent(),
              }) => SupplementIntakesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                eveningCheckinId: eveningCheckinId,
                date: date,
                supplementId: supplementId,
                name: name,
                dose: dose,
                unit: unit,
                taken: taken,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SupplementIntakesTable, SupplementIntake>(table),
                  $$SupplementIntakesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({eveningCheckinId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (eveningCheckinId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.eveningCheckinId,
                        referencedTable: $$SupplementIntakesTableReferences
                            ._eveningCheckinIdTable(db),
                        referencedColumn: $$SupplementIntakesTableReferences
                            ._eveningCheckinIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SupplementIntakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplementIntakesTable,
      SupplementIntake,
      $$SupplementIntakesTableFilterComposer,
      $$SupplementIntakesTableOrderingComposer,
      $$SupplementIntakesTableAnnotationComposer,
      $$SupplementIntakesTableCreateCompanionBuilder,
      $$SupplementIntakesTableUpdateCompanionBuilder,
      (SupplementIntake, $$SupplementIntakesTableReferences),
      SupplementIntake,
      PrefetchHooks Function({bool eveningCheckinId})
    >;
typedef $$MissedSessionsTableCreateCompanionBuilder =
    MissedSessionsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      required String plannedDay,
      Value<String?> reason,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$MissedSessionsTableUpdateCompanionBuilder =
    MissedSessionsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<String> plannedDay,
      Value<String?> reason,
      Value<String?> note,
      Value<int> rowid,
    });

class $$MissedSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $MissedSessionsTable> {
  $$MissedSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MissedSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MissedSessionsTable> {
  $$MissedSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MissedSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MissedSessionsTable> {
  $$MissedSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get plannedDay => $composableBuilder(
    column: $table.plannedDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$MissedSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MissedSessionsTable,
          MissedSession,
          $$MissedSessionsTableFilterComposer,
          $$MissedSessionsTableOrderingComposer,
          $$MissedSessionsTableAnnotationComposer,
          $$MissedSessionsTableCreateCompanionBuilder,
          $$MissedSessionsTableUpdateCompanionBuilder,
          (
            MissedSession,
            BaseReferences<_$AppDatabase, $MissedSessionsTable, MissedSession>,
          ),
          MissedSession,
          PrefetchHooks Function()
        > {
  $$MissedSessionsTableTableManager(
    _$AppDatabase db,
    $MissedSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MissedSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MissedSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MissedSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> plannedDay = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MissedSessionsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                plannedDay: plannedDay,
                reason: reason,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                required String plannedDay,
                Value<String?> reason = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MissedSessionsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                plannedDay: plannedDay,
                reason: reason,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MissedSessionsTable, MissedSession>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MissedSessionsTable,
                    MissedSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MissedSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MissedSessionsTable,
      MissedSession,
      $$MissedSessionsTableFilterComposer,
      $$MissedSessionsTableOrderingComposer,
      $$MissedSessionsTableAnnotationComposer,
      $$MissedSessionsTableCreateCompanionBuilder,
      $$MissedSessionsTableUpdateCompanionBuilder,
      (
        MissedSession,
        BaseReferences<_$AppDatabase, $MissedSessionsTable, MissedSession>,
      ),
      MissedSession,
      PrefetchHooks Function()
    >;
typedef $$HealthRecordsTableCreateCompanionBuilder =
    HealthRecordsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String type,
      required DateTime startAt,
      required DateTime endAt,
      required double value,
      required String unit,
      required String origin,
      required String date,
      Value<int> rowid,
    });
typedef $$HealthRecordsTableUpdateCompanionBuilder =
    HealthRecordsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> type,
      Value<DateTime> startAt,
      Value<DateTime> endAt,
      Value<double> value,
      Value<String> unit,
      Value<String> origin,
      Value<String> date,
      Value<int> rowid,
    });

class $$HealthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$HealthRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthRecordsTable,
          HealthRecord,
          $$HealthRecordsTableFilterComposer,
          $$HealthRecordsTableOrderingComposer,
          $$HealthRecordsTableAnnotationComposer,
          $$HealthRecordsTableCreateCompanionBuilder,
          $$HealthRecordsTableUpdateCompanionBuilder,
          (
            HealthRecord,
            BaseReferences<_$AppDatabase, $HealthRecordsTable, HealthRecord>,
          ),
          HealthRecord,
          PrefetchHooks Function()
        > {
  $$HealthRecordsTableTableManager(_$AppDatabase db, $HealthRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthRecordsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                type: type,
                startAt: startAt,
                endAt: endAt,
                value: value,
                unit: unit,
                origin: origin,
                date: date,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String type,
                required DateTime startAt,
                required DateTime endAt,
                required double value,
                required String unit,
                required String origin,
                required String date,
                Value<int> rowid = const Value.absent(),
              }) => HealthRecordsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                type: type,
                startAt: startAt,
                endAt: endAt,
                value: value,
                unit: unit,
                origin: origin,
                date: date,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HealthRecordsTable, HealthRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HealthRecordsTable,
                    HealthRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthRecordsTable,
      HealthRecord,
      $$HealthRecordsTableFilterComposer,
      $$HealthRecordsTableOrderingComposer,
      $$HealthRecordsTableAnnotationComposer,
      $$HealthRecordsTableCreateCompanionBuilder,
      $$HealthRecordsTableUpdateCompanionBuilder,
      (
        HealthRecord,
        BaseReferences<_$AppDatabase, $HealthRecordsTable, HealthRecord>,
      ),
      HealthRecord,
      PrefetchHooks Function()
    >;
typedef $$RenphoMeasurementsTableCreateCompanionBuilder =
    RenphoMeasurementsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required DateTime measuredAt,
      required String date,
      Value<double?> weightKg,
      Value<double?> bmi,
      Value<double?> bodyFatPct,
      Value<double?> fatFreeMassKg,
      Value<double?> subcutaneousFatPct,
      Value<double?> visceralFat,
      Value<double?> bodyWaterPct,
      Value<double?> skeletalMusclePct,
      Value<double?> muscleMassKg,
      Value<double?> boneMassKg,
      Value<double?> proteinPct,
      Value<double?> bmrKcal,
      Value<double?> metabolicAge,
      required String raw,
      Value<int> rowid,
    });
typedef $$RenphoMeasurementsTableUpdateCompanionBuilder =
    RenphoMeasurementsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<DateTime> measuredAt,
      Value<String> date,
      Value<double?> weightKg,
      Value<double?> bmi,
      Value<double?> bodyFatPct,
      Value<double?> fatFreeMassKg,
      Value<double?> subcutaneousFatPct,
      Value<double?> visceralFat,
      Value<double?> bodyWaterPct,
      Value<double?> skeletalMusclePct,
      Value<double?> muscleMassKg,
      Value<double?> boneMassKg,
      Value<double?> proteinPct,
      Value<double?> bmrKcal,
      Value<double?> metabolicAge,
      Value<String> raw,
      Value<int> rowid,
    });

class $$RenphoMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $RenphoMeasurementsTable> {
  $$RenphoMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bmi => $composableBuilder(
    column: $table.bmi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyFatPct => $composableBuilder(
    column: $table.bodyFatPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatFreeMassKg => $composableBuilder(
    column: $table.fatFreeMassKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subcutaneousFatPct => $composableBuilder(
    column: $table.subcutaneousFatPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get visceralFat => $composableBuilder(
    column: $table.visceralFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyWaterPct => $composableBuilder(
    column: $table.bodyWaterPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get skeletalMusclePct => $composableBuilder(
    column: $table.skeletalMusclePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get muscleMassKg => $composableBuilder(
    column: $table.muscleMassKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get boneMassKg => $composableBuilder(
    column: $table.boneMassKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPct => $composableBuilder(
    column: $table.proteinPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bmrKcal => $composableBuilder(
    column: $table.bmrKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get metabolicAge => $composableBuilder(
    column: $table.metabolicAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get raw => $composableBuilder(
    column: $table.raw,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RenphoMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $RenphoMeasurementsTable> {
  $$RenphoMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bmi => $composableBuilder(
    column: $table.bmi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyFatPct => $composableBuilder(
    column: $table.bodyFatPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatFreeMassKg => $composableBuilder(
    column: $table.fatFreeMassKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subcutaneousFatPct => $composableBuilder(
    column: $table.subcutaneousFatPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get visceralFat => $composableBuilder(
    column: $table.visceralFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyWaterPct => $composableBuilder(
    column: $table.bodyWaterPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get skeletalMusclePct => $composableBuilder(
    column: $table.skeletalMusclePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get muscleMassKg => $composableBuilder(
    column: $table.muscleMassKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get boneMassKg => $composableBuilder(
    column: $table.boneMassKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPct => $composableBuilder(
    column: $table.proteinPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bmrKcal => $composableBuilder(
    column: $table.bmrKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get metabolicAge => $composableBuilder(
    column: $table.metabolicAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get raw => $composableBuilder(
    column: $table.raw,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RenphoMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RenphoMeasurementsTable> {
  $$RenphoMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get bmi =>
      $composableBuilder(column: $table.bmi, builder: (column) => column);

  GeneratedColumn<double> get bodyFatPct => $composableBuilder(
    column: $table.bodyFatPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatFreeMassKg => $composableBuilder(
    column: $table.fatFreeMassKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subcutaneousFatPct => $composableBuilder(
    column: $table.subcutaneousFatPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get visceralFat => $composableBuilder(
    column: $table.visceralFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bodyWaterPct => $composableBuilder(
    column: $table.bodyWaterPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get skeletalMusclePct => $composableBuilder(
    column: $table.skeletalMusclePct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get muscleMassKg => $composableBuilder(
    column: $table.muscleMassKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get boneMassKg => $composableBuilder(
    column: $table.boneMassKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPct => $composableBuilder(
    column: $table.proteinPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bmrKcal =>
      $composableBuilder(column: $table.bmrKcal, builder: (column) => column);

  GeneratedColumn<double> get metabolicAge => $composableBuilder(
    column: $table.metabolicAge,
    builder: (column) => column,
  );

  GeneratedColumn<String> get raw =>
      $composableBuilder(column: $table.raw, builder: (column) => column);
}

class $$RenphoMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RenphoMeasurementsTable,
          RenphoMeasurement,
          $$RenphoMeasurementsTableFilterComposer,
          $$RenphoMeasurementsTableOrderingComposer,
          $$RenphoMeasurementsTableAnnotationComposer,
          $$RenphoMeasurementsTableCreateCompanionBuilder,
          $$RenphoMeasurementsTableUpdateCompanionBuilder,
          (
            RenphoMeasurement,
            BaseReferences<
              _$AppDatabase,
              $RenphoMeasurementsTable,
              RenphoMeasurement
            >,
          ),
          RenphoMeasurement,
          PrefetchHooks Function()
        > {
  $$RenphoMeasurementsTableTableManager(
    _$AppDatabase db,
    $RenphoMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RenphoMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RenphoMeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RenphoMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> bmi = const Value.absent(),
                Value<double?> bodyFatPct = const Value.absent(),
                Value<double?> fatFreeMassKg = const Value.absent(),
                Value<double?> subcutaneousFatPct = const Value.absent(),
                Value<double?> visceralFat = const Value.absent(),
                Value<double?> bodyWaterPct = const Value.absent(),
                Value<double?> skeletalMusclePct = const Value.absent(),
                Value<double?> muscleMassKg = const Value.absent(),
                Value<double?> boneMassKg = const Value.absent(),
                Value<double?> proteinPct = const Value.absent(),
                Value<double?> bmrKcal = const Value.absent(),
                Value<double?> metabolicAge = const Value.absent(),
                Value<String> raw = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RenphoMeasurementsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                measuredAt: measuredAt,
                date: date,
                weightKg: weightKg,
                bmi: bmi,
                bodyFatPct: bodyFatPct,
                fatFreeMassKg: fatFreeMassKg,
                subcutaneousFatPct: subcutaneousFatPct,
                visceralFat: visceralFat,
                bodyWaterPct: bodyWaterPct,
                skeletalMusclePct: skeletalMusclePct,
                muscleMassKg: muscleMassKg,
                boneMassKg: boneMassKg,
                proteinPct: proteinPct,
                bmrKcal: bmrKcal,
                metabolicAge: metabolicAge,
                raw: raw,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required DateTime measuredAt,
                required String date,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> bmi = const Value.absent(),
                Value<double?> bodyFatPct = const Value.absent(),
                Value<double?> fatFreeMassKg = const Value.absent(),
                Value<double?> subcutaneousFatPct = const Value.absent(),
                Value<double?> visceralFat = const Value.absent(),
                Value<double?> bodyWaterPct = const Value.absent(),
                Value<double?> skeletalMusclePct = const Value.absent(),
                Value<double?> muscleMassKg = const Value.absent(),
                Value<double?> boneMassKg = const Value.absent(),
                Value<double?> proteinPct = const Value.absent(),
                Value<double?> bmrKcal = const Value.absent(),
                Value<double?> metabolicAge = const Value.absent(),
                required String raw,
                Value<int> rowid = const Value.absent(),
              }) => RenphoMeasurementsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                measuredAt: measuredAt,
                date: date,
                weightKg: weightKg,
                bmi: bmi,
                bodyFatPct: bodyFatPct,
                fatFreeMassKg: fatFreeMassKg,
                subcutaneousFatPct: subcutaneousFatPct,
                visceralFat: visceralFat,
                bodyWaterPct: bodyWaterPct,
                skeletalMusclePct: skeletalMusclePct,
                muscleMassKg: muscleMassKg,
                boneMassKg: boneMassKg,
                proteinPct: proteinPct,
                bmrKcal: bmrKcal,
                metabolicAge: metabolicAge,
                raw: raw,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RenphoMeasurementsTable, RenphoMeasurement>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $RenphoMeasurementsTable,
                    RenphoMeasurement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RenphoMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RenphoMeasurementsTable,
      RenphoMeasurement,
      $$RenphoMeasurementsTableFilterComposer,
      $$RenphoMeasurementsTableOrderingComposer,
      $$RenphoMeasurementsTableAnnotationComposer,
      $$RenphoMeasurementsTableCreateCompanionBuilder,
      $$RenphoMeasurementsTableUpdateCompanionBuilder,
      (
        RenphoMeasurement,
        BaseReferences<
          _$AppDatabase,
          $RenphoMeasurementsTable,
          RenphoMeasurement
        >,
      ),
      RenphoMeasurement,
      PrefetchHooks Function()
    >;
typedef $$MeasurementsTableCreateCompanionBuilder =
    MeasurementsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      required DateTime measuredAt,
      Value<double?> waistCm,
      Value<double?> chestCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<int> rowid,
    });
typedef $$MeasurementsTableUpdateCompanionBuilder =
    MeasurementsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<DateTime> measuredAt,
      Value<double?> waistCm,
      Value<double?> chestCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<int> rowid,
    });

class $$MeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waistCm =>
      $composableBuilder(column: $table.waistCm, builder: (column) => column);

  GeneratedColumn<double> get chestCm =>
      $composableBuilder(column: $table.chestCm, builder: (column) => column);

  GeneratedColumn<double> get armCm =>
      $composableBuilder(column: $table.armCm, builder: (column) => column);

  GeneratedColumn<double> get thighCm =>
      $composableBuilder(column: $table.thighCm, builder: (column) => column);
}

class $$MeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementsTable,
          Measurement,
          $$MeasurementsTableFilterComposer,
          $$MeasurementsTableOrderingComposer,
          $$MeasurementsTableAnnotationComposer,
          $$MeasurementsTableCreateCompanionBuilder,
          $$MeasurementsTableUpdateCompanionBuilder,
          (
            Measurement,
            BaseReferences<_$AppDatabase, $MeasurementsTable, Measurement>,
          ),
          Measurement,
          PrefetchHooks Function()
        > {
  $$MeasurementsTableTableManager(_$AppDatabase db, $MeasurementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeasurementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                measuredAt: measuredAt,
                waistCm: waistCm,
                chestCm: chestCm,
                armCm: armCm,
                thighCm: thighCm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                required DateTime measuredAt,
                Value<double?> waistCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                measuredAt: measuredAt,
                waistCm: waistCm,
                chestCm: chestCm,
                armCm: armCm,
                thighCm: thighCm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeasurementsTable, Measurement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MeasurementsTable,
                    Measurement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementsTable,
      Measurement,
      $$MeasurementsTableFilterComposer,
      $$MeasurementsTableOrderingComposer,
      $$MeasurementsTableAnnotationComposer,
      $$MeasurementsTableCreateCompanionBuilder,
      $$MeasurementsTableUpdateCompanionBuilder,
      (
        Measurement,
        BaseReferences<_$AppDatabase, $MeasurementsTable, Measurement>,
      ),
      Measurement,
      PrefetchHooks Function()
    >;
typedef $$ProgressPhotosTableCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      required DateTime takenAt,
      required String pose,
      required String fileName,
      Value<int> rowid,
    });
typedef $$ProgressPhotosTableUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<DateTime> takenAt,
      Value<String> pose,
      Value<String> fileName,
      Value<int> rowid,
    });

class $$ProgressPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProgressPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgressPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get pose =>
      $composableBuilder(column: $table.pose, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);
}

class $$ProgressPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgressPhotosTable,
          ProgressPhoto,
          $$ProgressPhotosTableFilterComposer,
          $$ProgressPhotosTableOrderingComposer,
          $$ProgressPhotosTableAnnotationComposer,
          $$ProgressPhotosTableCreateCompanionBuilder,
          $$ProgressPhotosTableUpdateCompanionBuilder,
          (
            ProgressPhoto,
            BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
          ),
          ProgressPhoto,
          PrefetchHooks Function()
        > {
  $$ProgressPhotosTableTableManager(
    _$AppDatabase db,
    $ProgressPhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> pose = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                takenAt: takenAt,
                pose: pose,
                fileName: fileName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                required DateTime takenAt,
                required String pose,
                required String fileName,
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                takenAt: takenAt,
                pose: pose,
                fileName: fileName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgressPhotosTable, ProgressPhoto>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProgressPhotosTable,
                    ProgressPhoto
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProgressPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgressPhotosTable,
      ProgressPhoto,
      $$ProgressPhotosTableFilterComposer,
      $$ProgressPhotosTableOrderingComposer,
      $$ProgressPhotosTableAnnotationComposer,
      $$ProgressPhotosTableCreateCompanionBuilder,
      $$ProgressPhotosTableUpdateCompanionBuilder,
      (
        ProgressPhoto,
        BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
      ),
      ProgressPhoto,
      PrefetchHooks Function()
    >;
typedef $$CarryCalibrationsTableCreateCompanionBuilder =
    CarryCalibrationsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String phase,
      required String id,
      required String date,
      required DateTime testedAt,
      required double load1Kg,
      required int time1S,
      required double load2Kg,
      required int time2S,
      Value<int> rowid,
    });
typedef $$CarryCalibrationsTableUpdateCompanionBuilder =
    CarryCalibrationsCompanion Function({
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> phase,
      Value<String> id,
      Value<String> date,
      Value<DateTime> testedAt,
      Value<double> load1Kg,
      Value<int> time1S,
      Value<double> load2Kg,
      Value<int> time2S,
      Value<int> rowid,
    });

class $$CarryCalibrationsTableFilterComposer
    extends Composer<_$AppDatabase, $CarryCalibrationsTable> {
  $$CarryCalibrationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get testedAt => $composableBuilder(
    column: $table.testedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get load1Kg => $composableBuilder(
    column: $table.load1Kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get time1S => $composableBuilder(
    column: $table.time1S,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get load2Kg => $composableBuilder(
    column: $table.load2Kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get time2S => $composableBuilder(
    column: $table.time2S,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CarryCalibrationsTableOrderingComposer
    extends Composer<_$AppDatabase, $CarryCalibrationsTable> {
  $$CarryCalibrationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get testedAt => $composableBuilder(
    column: $table.testedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get load1Kg => $composableBuilder(
    column: $table.load1Kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get time1S => $composableBuilder(
    column: $table.time1S,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get load2Kg => $composableBuilder(
    column: $table.load2Kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get time2S => $composableBuilder(
    column: $table.time2S,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CarryCalibrationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CarryCalibrationsTable> {
  $$CarryCalibrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get testedAt =>
      $composableBuilder(column: $table.testedAt, builder: (column) => column);

  GeneratedColumn<double> get load1Kg =>
      $composableBuilder(column: $table.load1Kg, builder: (column) => column);

  GeneratedColumn<int> get time1S =>
      $composableBuilder(column: $table.time1S, builder: (column) => column);

  GeneratedColumn<double> get load2Kg =>
      $composableBuilder(column: $table.load2Kg, builder: (column) => column);

  GeneratedColumn<int> get time2S =>
      $composableBuilder(column: $table.time2S, builder: (column) => column);
}

class $$CarryCalibrationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CarryCalibrationsTable,
          CarryCalibration,
          $$CarryCalibrationsTableFilterComposer,
          $$CarryCalibrationsTableOrderingComposer,
          $$CarryCalibrationsTableAnnotationComposer,
          $$CarryCalibrationsTableCreateCompanionBuilder,
          $$CarryCalibrationsTableUpdateCompanionBuilder,
          (
            CarryCalibration,
            BaseReferences<
              _$AppDatabase,
              $CarryCalibrationsTable,
              CarryCalibration
            >,
          ),
          CarryCalibration,
          PrefetchHooks Function()
        > {
  $$CarryCalibrationsTableTableManager(
    _$AppDatabase db,
    $CarryCalibrationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CarryCalibrationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CarryCalibrationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CarryCalibrationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> testedAt = const Value.absent(),
                Value<double> load1Kg = const Value.absent(),
                Value<int> time1S = const Value.absent(),
                Value<double> load2Kg = const Value.absent(),
                Value<int> time2S = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CarryCalibrationsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                testedAt: testedAt,
                load1Kg: load1Kg,
                time1S: time1S,
                load2Kg: load2Kg,
                time2S: time2S,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String phase,
                required String id,
                required String date,
                required DateTime testedAt,
                required double load1Kg,
                required int time1S,
                required double load2Kg,
                required int time2S,
                Value<int> rowid = const Value.absent(),
              }) => CarryCalibrationsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                phase: phase,
                id: id,
                date: date,
                testedAt: testedAt,
                load1Kg: load1Kg,
                time1S: time1S,
                load2Kg: load2Kg,
                time2S: time2S,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CarryCalibrationsTable, CarryCalibration>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CarryCalibrationsTable,
                    CarryCalibration
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CarryCalibrationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CarryCalibrationsTable,
      CarryCalibration,
      $$CarryCalibrationsTableFilterComposer,
      $$CarryCalibrationsTableOrderingComposer,
      $$CarryCalibrationsTableAnnotationComposer,
      $$CarryCalibrationsTableCreateCompanionBuilder,
      $$CarryCalibrationsTableUpdateCompanionBuilder,
      (
        CarryCalibration,
        BaseReferences<
          _$AppDatabase,
          $CarryCalibrationsTable,
          CarryCalibration
        >,
      ),
      CarryCalibration,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SetLogsTableTableManager get setLogs =>
      $$SetLogsTableTableManager(_db, _db.setLogs);
  $$SubstitutionsTableTableManager get substitutions =>
      $$SubstitutionsTableTableManager(_db, _db.substitutions);
  $$SkippedExercisesTableTableManager get skippedExercises =>
      $$SkippedExercisesTableTableManager(_db, _db.skippedExercises);
  $$BodyWeightsTableTableManager get bodyWeights =>
      $$BodyWeightsTableTableManager(_db, _db.bodyWeights);
  $$AlgoOutputsTableTableManager get algoOutputs =>
      $$AlgoOutputsTableTableManager(_db, _db.algoOutputs);
  $$AuditLogTableTableManager get auditLog =>
      $$AuditLogTableTableManager(_db, _db.auditLog);
  $$KeyValuesTableTableManager get keyValues =>
      $$KeyValuesTableTableManager(_db, _db.keyValues);
  $$MorningCheckinsTableTableManager get morningCheckins =>
      $$MorningCheckinsTableTableManager(_db, _db.morningCheckins);
  $$CaffeineEventsTableTableManager get caffeineEvents =>
      $$CaffeineEventsTableTableManager(_db, _db.caffeineEvents);
  $$MealEventsTableTableManager get mealEvents =>
      $$MealEventsTableTableManager(_db, _db.mealEvents);
  $$EveningCheckinsTableTableManager get eveningCheckins =>
      $$EveningCheckinsTableTableManager(_db, _db.eveningCheckins);
  $$SupplementIntakesTableTableManager get supplementIntakes =>
      $$SupplementIntakesTableTableManager(_db, _db.supplementIntakes);
  $$MissedSessionsTableTableManager get missedSessions =>
      $$MissedSessionsTableTableManager(_db, _db.missedSessions);
  $$HealthRecordsTableTableManager get healthRecords =>
      $$HealthRecordsTableTableManager(_db, _db.healthRecords);
  $$RenphoMeasurementsTableTableManager get renphoMeasurements =>
      $$RenphoMeasurementsTableTableManager(_db, _db.renphoMeasurements);
  $$MeasurementsTableTableManager get measurements =>
      $$MeasurementsTableTableManager(_db, _db.measurements);
  $$ProgressPhotosTableTableManager get progressPhotos =>
      $$ProgressPhotosTableTableManager(_db, _db.progressPhotos);
  $$CarryCalibrationsTableTableManager get carryCalibrations =>
      $$CarryCalibrationsTableTableManager(_db, _db.carryCalibrations);
}
