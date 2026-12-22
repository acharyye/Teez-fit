import 'model.dart';

/// A per-exercise rep range (decision #20): rep targets go up to [targetMax],
/// the load increases at [targetMax] × n total reps, and sets continue to the
/// target RIR up to [cap] reps.
class RepRange {
  const RepRange({required this.targetMax, required this.cap});
  final int targetMax;
  final int cap;

  Map<String, Object?> toJson() => {'targetMax': targetMax, 'cap': cap};
  factory RepRange.fromJson(Map<String, Object?> j) => RepRange(
    targetMax: (j['targetMax']! as num).toInt(),
    cap: (j['cap']! as num).toInt(),
  );
}

/// Per-exercise rep ranges in the default config. Empty: every exercise uses
/// the standard range (see decision #20 and
/// engine/tool/crosscheck/rep_range_experiment.py).
const Map<String, RepRange> defaultRepRanges = {};

/// All tunable parameters of the algorithm (spec 01 §13), stored as one JSON
/// object with its version string. A quarterly change creates a new config,
/// not new code.
class EngineConfig {
  const EngineConfig({
    this.version = '1.2.2',
    this.mode = Mode.normal,
    this.trigger = IncreaseTrigger.totalReps,
    this.alpha = 0.4,
    this.epleyK = 30,
    this.multiIncrementReps = 8,
    this.repFloor = 6,
    this.repTargetMax = 10,
    this.repCap = 12,
    this.defaultRepLoss = 1,
    this.halfLifeWeeks = 6,
    this.minSessionsForSlope = 3,
    this.priorRate = 0.005,
    this.shrinkage = 6,
    this.shrinkagePrimary = 3,
    this.rateCap = 0.015,
    this.readinessWindow = 5,
    this.deloadThresholdNormal = -0.05,
    this.deloadThresholdHardcore = -0.03,
    this.resetWindowWeeks = 8,
    this.resetSlope = -0.01,
    this.resetMinPoints = 3,
    this.resetFactor = 0.9,
    this.breakDays = 14,
    this.breakDaysExercise = 28,
    this.breakFactor = 0.9,
    this.deloadLoadFactor = 0.9,
    this.deloadSetFraction = 2 / 3,
    this.deloadRir = 3,
    this.deloadRepCap = 10,
    this.carryTMin = 30,
    this.carryTMax = 60,
    this.carryRounding = 5,
    this.carryExponent = 2,
    this.carryExponentMin = 1,
    this.carryExponentMax = 4,
    this.carryMinLoadsForFit = 3,
    this.rStarCompound = const {Mode.normal: 2, Mode.hardcore: 1},
    this.rStarIso = const {Mode.normal: 1, Mode.hardcore: 0},
    this.growthMultiplier = const {Mode.normal: 1.0, Mode.hardcore: 1.5},
    this.repFloorDelta = const {Mode.normal: -1, Mode.hardcore: 1},
    this.hardcoreMinTargetAfterIncrease = 8,
    this.bodyweightWindowDays = 7,
    this.bodyweightMinEntries = 3,
    this.bodyweightTypoKg = 2,
    this.repRanges = defaultRepRanges,
  });

  final String version;
  final Mode mode;
  final IncreaseTrigger trigger;

  /// EWMA factor for Ê, d and P̂ (§5.2).
  final double alpha;

  /// Epley constant (30). A per-exercise κ is a v1.3 candidate (03 A1).
  final double epleyK;

  /// A load jump may span several increments while r̂ stays ≥ this (§7.1).
  final int multiIncrementReps;

  /// Minimum rep target; bridge and miss threshold (§7.1–7.4).
  final int repFloor;

  /// Per-set target ceiling and trigger reps per set (10n).
  final int repTargetMax;

  /// Sets continue to target RIR up to this many reps (§7.3).
  final int repCap;
  final double defaultRepLoss;
  final double halfLifeWeeks;
  final int minSessionsForSlope;
  final double priorRate;
  final double shrinkage;
  final double shrinkagePrimary;
  final double rateCap;
  final int readinessWindow;
  final double deloadThresholdNormal;
  final double deloadThresholdHardcore;
  final double resetWindowWeeks;
  final double resetSlope;
  final int resetMinPoints;
  final double resetFactor;

  /// Return after a break (§7.4, v1.2.2): since the exercise was last done,
  /// a stretch of more than [breakDays] days without any session, or the
  /// exercise not done for more than [breakDaysExercise] days. (v1.2.1: the
  /// exercise's own gap > 14 days.)
  final int breakDays;
  final int breakDaysExercise;
  final double breakFactor;
  final double deloadLoadFactor;
  final double deloadSetFraction;
  final int deloadRir;
  final int deloadRepCap;
  final int carryTMin;
  final int carryTMax;
  final int carryRounding;
  final double carryExponent;
  final double carryExponentMin;
  final double carryExponentMax;
  final int carryMinLoadsForFit;
  final Map<Mode, int> rStarCompound;
  final Map<Mode, int> rStarIso;
  final Map<Mode, double> growthMultiplier;
  final Map<Mode, int> repFloorDelta;
  final int hardcoreMinTargetAfterIncrease;
  final int bodyweightWindowDays;
  final int bodyweightMinEntries;
  final double bodyweightTypoKg;

  /// Per-exercise rep ranges; other exercises use [repTargetMax] / [repCap].
  final Map<String, RepRange> repRanges;

  int repTargetMaxFor(String exerciseId) =>
      repRanges[exerciseId]?.targetMax ?? repTargetMax;
  int repCapFor(String exerciseId) => repRanges[exerciseId]?.cap ?? repCap;

  int rStar({required bool iso}) => (iso ? rStarIso : rStarCompound)[mode]!;
  double get m => growthMultiplier[mode]!;
  int get floorDelta => repFloorDelta[mode]!;
  double get deloadThreshold =>
      mode == Mode.normal ? deloadThresholdNormal : deloadThresholdHardcore;

  EngineConfig copyWith({Mode? mode, IncreaseTrigger? trigger}) {
    final j = toJson();
    if (mode != null) j['mode'] = mode.name;
    if (trigger != null) j['trigger'] = trigger.name;
    return EngineConfig.fromJson(j);
  }

  Map<String, Object?> toJson() => {
    'version': version,
    'mode': mode.name,
    'trigger': trigger.name,
    'alpha': alpha,
    'epleyK': epleyK,
    'multiIncrementReps': multiIncrementReps,
    'repFloor': repFloor,
    'repTargetMax': repTargetMax,
    'repCap': repCap,
    'defaultRepLoss': defaultRepLoss,
    'halfLifeWeeks': halfLifeWeeks,
    'minSessionsForSlope': minSessionsForSlope,
    'priorRate': priorRate,
    'shrinkage': shrinkage,
    'shrinkagePrimary': shrinkagePrimary,
    'rateCap': rateCap,
    'readinessWindow': readinessWindow,
    'deloadThresholdNormal': deloadThresholdNormal,
    'deloadThresholdHardcore': deloadThresholdHardcore,
    'resetWindowWeeks': resetWindowWeeks,
    'resetSlope': resetSlope,
    'resetMinPoints': resetMinPoints,
    'resetFactor': resetFactor,
    'breakDays': breakDays,
    'breakDaysExercise': breakDaysExercise,
    'breakFactor': breakFactor,
    'deloadLoadFactor': deloadLoadFactor,
    'deloadSetFraction': deloadSetFraction,
    'deloadRir': deloadRir,
    'deloadRepCap': deloadRepCap,
    'carryTMin': carryTMin,
    'carryTMax': carryTMax,
    'carryRounding': carryRounding,
    'carryExponent': carryExponent,
    'carryExponentMin': carryExponentMin,
    'carryExponentMax': carryExponentMax,
    'carryMinLoadsForFit': carryMinLoadsForFit,
    'rStarCompound': _modeMap(rStarCompound),
    'rStarIso': _modeMap(rStarIso),
    'growthMultiplier': _modeMap(growthMultiplier),
    'repFloorDelta': _modeMap(repFloorDelta),
    'hardcoreMinTargetAfterIncrease': hardcoreMinTargetAfterIncrease,
    'bodyweightWindowDays': bodyweightWindowDays,
    'bodyweightMinEntries': bodyweightMinEntries,
    'bodyweightTypoKg': bodyweightTypoKg,
    'repRanges': {for (final e in repRanges.entries) e.key: e.value.toJson()},
  };

  factory EngineConfig.fromJson(Map<String, Object?> j) {
    const d = EngineConfig();
    double dbl(String k, double def) => (j[k] as num?)?.toDouble() ?? def;
    int integer(String k, int def) => (j[k] as num?)?.toInt() ?? def;
    Map<Mode, T> modes<T extends num>(
      String k,
      Map<Mode, T> def,
      T Function(num) cast,
    ) {
      final raw = j[k] as Map<String, Object?>?;
      if (raw == null) return def;
      return {for (final m in Mode.values) m: cast(raw[m.name]! as num)};
    }

    return EngineConfig(
      version: j['version'] as String? ?? d.version,
      mode: Mode.values.byName(j['mode'] as String? ?? d.mode.name),
      trigger: IncreaseTrigger.values.byName(
        j['trigger'] as String? ?? d.trigger.name,
      ),
      alpha: dbl('alpha', d.alpha),
      epleyK: dbl('epleyK', d.epleyK),
      multiIncrementReps: integer('multiIncrementReps', d.multiIncrementReps),
      repFloor: integer('repFloor', d.repFloor),
      repTargetMax: integer('repTargetMax', d.repTargetMax),
      repCap: integer('repCap', d.repCap),
      defaultRepLoss: dbl('defaultRepLoss', d.defaultRepLoss),
      halfLifeWeeks: dbl('halfLifeWeeks', d.halfLifeWeeks),
      minSessionsForSlope: integer(
        'minSessionsForSlope',
        d.minSessionsForSlope,
      ),
      priorRate: dbl('priorRate', d.priorRate),
      shrinkage: dbl('shrinkage', d.shrinkage),
      shrinkagePrimary: dbl('shrinkagePrimary', d.shrinkagePrimary),
      rateCap: dbl('rateCap', d.rateCap),
      readinessWindow: integer('readinessWindow', d.readinessWindow),
      deloadThresholdNormal: dbl(
        'deloadThresholdNormal',
        d.deloadThresholdNormal,
      ),
      deloadThresholdHardcore: dbl(
        'deloadThresholdHardcore',
        d.deloadThresholdHardcore,
      ),
      resetWindowWeeks: dbl('resetWindowWeeks', d.resetWindowWeeks),
      resetSlope: dbl('resetSlope', d.resetSlope),
      resetMinPoints: integer('resetMinPoints', d.resetMinPoints),
      resetFactor: dbl('resetFactor', d.resetFactor),
      breakDays: integer('breakDays', d.breakDays),
      breakDaysExercise: integer('breakDaysExercise', d.breakDaysExercise),
      breakFactor: dbl('breakFactor', d.breakFactor),
      deloadLoadFactor: dbl('deloadLoadFactor', d.deloadLoadFactor),
      deloadSetFraction: dbl('deloadSetFraction', d.deloadSetFraction),
      deloadRir: integer('deloadRir', d.deloadRir),
      deloadRepCap: integer('deloadRepCap', d.deloadRepCap),
      carryTMin: integer('carryTMin', d.carryTMin),
      carryTMax: integer('carryTMax', d.carryTMax),
      carryRounding: integer('carryRounding', d.carryRounding),
      carryExponent: dbl('carryExponent', d.carryExponent),
      carryExponentMin: dbl('carryExponentMin', d.carryExponentMin),
      carryExponentMax: dbl('carryExponentMax', d.carryExponentMax),
      carryMinLoadsForFit: integer(
        'carryMinLoadsForFit',
        d.carryMinLoadsForFit,
      ),
      rStarCompound: modes('rStarCompound', d.rStarCompound, (v) => v.toInt()),
      rStarIso: modes('rStarIso', d.rStarIso, (v) => v.toInt()),
      growthMultiplier: modes(
        'growthMultiplier',
        d.growthMultiplier,
        (v) => v.toDouble(),
      ),
      repFloorDelta: modes('repFloorDelta', d.repFloorDelta, (v) => v.toInt()),
      hardcoreMinTargetAfterIncrease: integer(
        'hardcoreMinTargetAfterIncrease',
        d.hardcoreMinTargetAfterIncrease,
      ),
      bodyweightWindowDays: integer(
        'bodyweightWindowDays',
        d.bodyweightWindowDays,
      ),
      bodyweightMinEntries: integer(
        'bodyweightMinEntries',
        d.bodyweightMinEntries,
      ),
      bodyweightTypoKg: dbl('bodyweightTypoKg', d.bodyweightTypoKg),
      repRanges: j['repRanges'] == null
          ? d.repRanges
          : {
              for (final e in (j['repRanges']! as Map<String, Object?>).entries)
                e.key: RepRange.fromJson(e.value! as Map<String, Object?>),
            },
    );
  }

  static Map<String, num> _modeMap(Map<Mode, num> m) => {
    for (final e in m.entries) e.key.name: e.value,
  };
}
