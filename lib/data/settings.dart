import 'package:engine/engine.dart';

/// Phase boundaries (spec 02 §2), stored in settings, never hard-coded.
/// Dates are local calendar dates in ISO form (yyyy-MM-dd).
class PhaseDates {
  const PhaseDates({
    required this.calibrationStart,
    required this.analysisStart,
  });

  final String calibrationStart;
  final String analysisStart;

  String phaseOn(DateTime t) {
    final d = isoDate(t);
    if (d.compareTo(calibrationStart) < 0) return 'dry_run';
    if (d.compareTo(analysisStart) < 0) return 'calibration';
    return 'analysis';
  }

  Map<String, Object?> toJson() => {
    'calibrationStart': calibrationStart,
    'analysisStart': analysisStart,
  };

  factory PhaseDates.fromJson(Map<String, Object?> j) => PhaseDates(
    calibrationStart: j['calibrationStart']! as String,
    analysisStart: j['analysisStart']! as String,
  );
}

/// The analysis period's start after the restart with program v2 (#53);
/// it was 15 Dec 2026.
const analysisStartV2 = '2027-01-11';

/// The rotation of program v2 (#52): shoulders on Lower are three sessions
/// from Push, and Upper sits next to neither Push nor Pull.
const rotationV2 = [
  TrainingDay.push,
  TrainingDay.legs,
  TrainingDay.upper,
  TrainingDay.lower,
  TrainingDay.pull,
];

/// [s] moved to program v2 (#52, #53), or [s] itself when nothing changes.
/// A week plan with a retired workout gets [rotationV2] on its weekdays in
/// order (five days), otherwise Arms & Shoulders → Lower and Chest & Back →
/// Upper in place. The analysis start moves from 15 Dec 2026 to
/// [analysisStartV2].
Settings toProgramV2(Settings s) {
  var out = s;
  if (s.schedule.values.any((d) => d.retired)) {
    final days = s.schedule.keys.toList()..sort();
    out = out.copyWith(
      schedule: days.length == rotationV2.length
          ? {for (var i = 0; i < days.length; i++) days[i]: rotationV2[i]}
          : {
              for (final e in s.schedule.entries)
                e.key: switch (e.value) {
                  TrainingDay.armsShoulders => TrainingDay.lower,
                  TrainingDay.chestBack => TrainingDay.upper,
                  final d => d,
                },
            },
    );
  }
  if (s.phases.analysisStart == '2026-12-15') {
    out = out.copyWith(
      phases: PhaseDates(
        calibrationStart: s.phases.calibrationStart,
        analysisStart: analysisStartV2,
      ),
    );
  }
  return out;
}

/// Local calendar date as yyyy-MM-dd.
String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// One supplement of the stack (spec 02 §3). Dose and unit stay empty until
/// the owner confirms them. A weekly supplement is asked only on [weekday];
/// without a weekday it isn't asked at all.
class Supplement {
  const Supplement({
    required this.id,
    required this.name,
    this.dose,
    this.unit,
    this.weekly = false,
    this.weekday,
  });

  final String id;
  final String name;
  final double? dose;
  final String? unit;
  final bool weekly;

  /// 1 = Monday … 7 = Sunday; only for weekly supplements.
  final int? weekday;

  bool scheduledOn(DateTime d) => !weekly || weekday == d.weekday;

  /// "5 g", or '' when no dose is set.
  String get doseText => dose == null
      ? ''
      : '${dose! % 1 == 0 ? dose!.toInt() : dose} ${unit ?? ''}'.trim();

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'dose': dose,
    'unit': unit,
    'schedule': weekly ? 'weekly' : 'daily',
    'weekday': weekday,
  };

  factory Supplement.fromJson(Map<String, Object?> j) => Supplement(
    id: j['id']! as String,
    name: j['name']! as String,
    dose: (j['dose'] as num?)?.toDouble(),
    unit: j['unit'] as String?,
    weekly: j['schedule'] == 'weekly',
    weekday: (j['weekday'] as num?)?.toInt(),
  );
}

/// Reminder times (spec 04 §5) as minutes after midnight.
class ReminderTimes {
  const ReminderTimes({
    this.enabled = true,
    this.morning = 7 * 60 + 30,
    this.evening = 21 * 60,
    this.missed = 21 * 60 + 30,
    this.training = const {},
  });

  final bool enabled;
  final int morning;
  final int evening;
  final int missed;

  /// Optional training reminder per weekday (1 = Monday … 7 = Sunday →
  /// minutes after midnight); none by default (spec 04 §5).
  final Map<int, int> training;

  ReminderTimes copyWith({
    bool? enabled,
    int? morning,
    int? evening,
    int? missed,
    Map<int, int>? training,
  }) => ReminderTimes(
    enabled: enabled ?? this.enabled,
    morning: morning ?? this.morning,
    evening: evening ?? this.evening,
    missed: missed ?? this.missed,
    training: training ?? this.training,
  );

  Map<String, Object?> toJson() => {
    'enabled': enabled,
    'morning': hhmm(morning),
    'evening': hhmm(evening),
    'missed': hhmm(missed),
    'training': {for (final e in training.entries) '${e.key}': hhmm(e.value)},
  };

  factory ReminderTimes.fromJson(Map<String, Object?> j) {
    const d = ReminderTimes();
    int t(String k, int def) {
      final v = j[k] as String?;
      if (v == null) return def;
      final p = v.split(':');
      return int.parse(p[0]) * 60 + int.parse(p[1]);
    }

    return ReminderTimes(
      enabled: j['enabled'] as bool? ?? d.enabled,
      morning: t('morning', d.morning),
      evening: t('evening', d.evening),
      missed: t('missed', d.missed),
      training: {
        for (final e
            in ((j['training'] as Map?) ?? const {})
                .cast<String, String>()
                .entries)
          int.parse(e.key): _minutes(e.value),
      },
    );
  }
}

int _minutes(String v) {
  final p = v.split(':');
  return int.parse(p[0]) * 60 + int.parse(p[1]);
}

/// "07:30" for 450 minutes.
String hhmm(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

/// Protein target (spec 02 §7): factor × 7-day bodyweight, rounded to 5 g.
int? proteinTargetG(double factor, double? bw7d) =>
    bw7d == null ? null : ((factor * bw7d) / 5).round() * 5;

/// User settings (spec 02 §3, 04 §4.6). Health Connect settings arrive
/// with M4.
class Settings {
  const Settings({
    this.mode = Mode.normal,
    this.trigger = IncreaseTrigger.totalReps,
    this.defaultGym = '',
    this.proteinFactor = 1.7,
    this.hrMaxBpm,
    this.phases = const PhaseDates(
      calibrationStart: '2026-12-01',
      analysisStart: analysisStartV2,
    ),
    this.schedule = defaultSchedule,
    this.supplements = defaultSupplements,
    this.reminders = const ReminderTimes(),
    this.trainingWeekdays,
  });

  /// Decision #16: creatine, omega-3, chia seeds daily; vitamin D weekly
  /// (weekday to be set). Doses empty until confirmed.
  static const List<Supplement> defaultSupplements = [
    Supplement(id: 'creatine', name: 'Creatine'),
    Supplement(id: 'omega3', name: 'Omega-3'),
    Supplement(id: 'chia', name: 'Chia seeds'),
    Supplement(id: 'vitamin_d', name: 'Vitamin D', weekly: true),
  ];

  /// Weekday (1 = Monday) → training day. Days not listed are rest days.
  /// This is the week-1 plan, editable until [rotationStart]; its order
  /// (Monday first) is the rotation order after that (decision #45).
  static const Map<int, TrainingDay> defaultSchedule = {
    DateTime.monday: TrainingDay.push,
    DateTime.tuesday: TrainingDay.legs,
    DateTime.wednesday: TrainingDay.upper,
    DateTime.thursday: TrainingDay.lower,
    DateTime.friday: TrainingDay.pull,
  };

  final Mode mode;
  final IncreaseTrigger trigger;
  final String defaultGym;
  final double proteinFactor;
  final int? hrMaxBpm;
  final PhaseDates phases;
  final Map<int, TrainingDay> schedule;
  final List<Supplement> supplements;
  final ReminderTimes reminders;

  /// The training weekdays once the rotation runs; null = the days of the
  /// week-1 plan ([schedule]). Editable after week 1 (decision #45).
  final List<int>? trainingWeekdays;

  /// The first day of the rotation: one week after the calibration start.
  /// Before it (dry run and calibration week 1) the week-1 plan applies.
  String get rotationStart {
    final c = DateTime.parse(phases.calibrationStart);
    return isoDate(DateTime(c.year, c.month, c.day + 7));
  }

  /// True from [rotationStart] on: the workout order is then locked.
  bool rotatesOn(DateTime d) => isoDate(d).compareTo(rotationStart) >= 0;

  /// The workouts in rotation order: the week-1 plan, Monday first.
  List<TrainingDay> get rotation => [
    for (final k in schedule.keys.toList()..sort()) schedule[k]!,
  ];

  /// The training weekdays in use after week 1.
  Set<int> get trainingDays => {...trainingWeekdays ?? schedule.keys};

  /// Whether [d] is a training day.
  bool trainsOn(DateTime d) => rotatesOn(d)
      ? trainingDays.contains(d.weekday)
      : schedule.containsKey(d.weekday);

  /// The workout after [last] in the rotation; the first one without a
  /// previous workout (or one not in the rotation).
  TrainingDay nextAfter(TrainingDay? last) {
    final r = rotation;
    if (r.isEmpty) return TrainingDay.push;
    final i = last == null ? -1 : r.indexOf(last);
    return r[(i + 1) % r.length];
  }

  /// The workout due on [d], or null on a rest day. Before [rotationStart]
  /// the week-1 plan; from then on a training day gets the workout after
  /// [lastDone], the workout of the last session before [d], so a missed
  /// workout moves to the next training day (decision #45).
  TrainingDay? plannedOn(DateTime d, {TrainingDay? lastDone}) {
    if (!rotatesOn(d)) return schedule[d.weekday];
    return trainingDays.contains(d.weekday) ? nextAfter(lastDone) : null;
  }

  /// The first training day on or after [d] (null if none in two weeks).
  DateTime? nextTrainingDate(DateTime d) {
    for (var i = 0; i < 14; i++) {
      final x = DateTime(d.year, d.month, d.day + i);
      if (trainsOn(x)) return x;
    }
    return null;
  }

  EngineConfig get engineConfig => EngineConfig(mode: mode, trigger: trigger);

  Settings copyWith({
    Mode? mode,
    IncreaseTrigger? trigger,
    String? defaultGym,
    double? proteinFactor,
    PhaseDates? phases,
    Map<int, TrainingDay>? schedule,
    List<Supplement>? supplements,
    ReminderTimes? reminders,
    List<int>? trainingWeekdays,
  }) => Settings(
    mode: mode ?? this.mode,
    trigger: trigger ?? this.trigger,
    defaultGym: defaultGym ?? this.defaultGym,
    proteinFactor: proteinFactor ?? this.proteinFactor,
    hrMaxBpm: hrMaxBpm,
    phases: phases ?? this.phases,
    schedule: schedule ?? this.schedule,
    supplements: supplements ?? this.supplements,
    reminders: reminders ?? this.reminders,
    trainingWeekdays: trainingWeekdays ?? this.trainingWeekdays,
  );

  Map<String, Object?> toJson() => {
    'mode': mode.name,
    'trigger': trigger.name,
    'defaultGym': defaultGym,
    'proteinFactor': proteinFactor,
    'hrMaxBpm': hrMaxBpm,
    'phases': phases.toJson(),
    'schedule': {for (final e in schedule.entries) '${e.key}': e.value.name},
    'supplements': [for (final x in supplements) x.toJson()],
    'reminders': reminders.toJson(),
    if (trainingWeekdays != null) 'trainingWeekdays': trainingWeekdays,
    'algorithmVersion': engineConfig.version,
  };

  factory Settings.fromJson(Map<String, Object?> j) {
    const d = Settings();
    final sched = j['schedule'] as Map<String, Object?>?;
    return Settings(
      mode: Mode.values.byName(j['mode'] as String? ?? d.mode.name),
      trigger: IncreaseTrigger.values.byName(
        j['trigger'] as String? ?? d.trigger.name,
      ),
      defaultGym: j['defaultGym'] as String? ?? d.defaultGym,
      proteinFactor:
          (j['proteinFactor'] as num?)?.toDouble() ?? d.proteinFactor,
      hrMaxBpm: (j['hrMaxBpm'] as num?)?.toInt(),
      phases: j['phases'] == null
          ? d.phases
          : PhaseDates.fromJson(j['phases']! as Map<String, Object?>),
      schedule: sched == null
          ? d.schedule
          : {
              for (final e in sched.entries)
                int.parse(e.key): TrainingDay.values.byName(e.value! as String),
            },
      supplements: j['supplements'] == null
          ? d.supplements
          : [
              for (final x in j['supplements']! as List)
                Supplement.fromJson(x as Map<String, Object?>),
            ],
      reminders: j['reminders'] == null
          ? d.reminders
          : ReminderTimes.fromJson(j['reminders']! as Map<String, Object?>),
      trainingWeekdays: (j['trainingWeekdays'] as List?)
          ?.map((x) => (x as num).toInt())
          .toList(),
    );
  }
}

/// The week-1 plan with workout [w] on [weekday] (decision #45). Every
/// workout stays on exactly one day: [w] leaves its old day, and the
/// workout that was on [weekday] (if any) takes that old day, so two
/// workouts swap and a workout moved to a rest day frees its old day.
Map<int, TrainingDay> assignWorkout(
  Map<int, TrainingDay> plan,
  int weekday,
  TrainingDay w,
) {
  final out = {...plan};
  final from = [
    for (final e in plan.entries)
      if (e.value == w) e.key,
  ].firstOrNull;
  if (from == weekday) return out;
  final current = plan[weekday];
  out[weekday] = w;
  if (from != null) {
    if (current == null) {
      out.remove(from);
    } else {
      out[from] = current;
    }
  }
  return out;
}
