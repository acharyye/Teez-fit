import 'dart:collection';
import 'dart:math' as math;

import 'config.dart';
import 'model.dart';
import 'prescription.dart';
import 'rules.dart';

enum EventKind {
  increase,
  bridgeStart,
  bridgeStep,
  bridgeBack,
  bridgeDone,
  bridgeCancel,
  missDrop,
  localReset,
  breakReturn,
  loadOverride,
}

class EngineEvent {
  const EngineEvent(this.kind, {this.steps});
  final EventKind kind;

  /// Increments in a load increase.
  final int? steps;

  @override
  String toString() => steps == null ? kind.name : '${kind.name}($steps)';
}

/// Derived values for one exercise after one session (spec 02 §5.4).
class ExerciseResult {
  ExerciseResult({
    required this.exerciseId,
    required this.day,
    required this.e,
    required this.eHat,
    required this.slope,
    required this.rate,
    required this.sessionRate,
    required this.repLoss,
    required this.rho,
    required this.carryExponent,
    required this.events,
    required this.nextLoads,
    required this.nextTargets,
    required this.inBridge,
  });

  final String exerciseId;
  final Day day;

  /// Session e1RM E (class T: performance index P).
  final double e;

  /// Smoothed trend Ê (class T: P̂).
  final double eHat;

  /// ĝ_i, the exercise's own time-weighted slope (null with < 3 sessions).
  final double? slope;

  /// Pooled weekly rate g_i.
  final double rate;

  /// g_s used for the next prescription.
  final double sessionRate;
  final double repLoss;

  /// Readiness residual ρ_i (null on the calibration session).
  final double? rho;
  final double? carryExponent;
  final List<EngineEvent> events;
  final List<double> nextLoads;
  final List<int> nextTargets;
  final bool inBridge;
}

class SessionResult {
  SessionResult({
    required this.day,
    required this.isDeload,
    required this.exercises,
    required this.rho,
    required this.deloadWeekDecided,
  });

  final Day day;
  final bool isDeload;
  final List<ExerciseResult> exercises;

  /// Session readiness ρ: mean of the exercise residuals.
  final double? rho;

  /// Monday of the deload week this session triggered, if any.
  final Day? deloadWeekDecided;
}

class _ExState {
  _ExState(this.def, this.repLoss);

  final ExerciseDef def;
  double w = 0;
  List<double> loads = [];
  List<int> targets = [];
  double eHat = 0;
  List<double> histT = [];
  List<double> histY = [];
  List<(double, double, int)> histRaw = []; // carry: (week, load, t1)
  int n = 0;
  double repLoss;
  int missCount = 0;
  bool bridge = false;
  double bridgeW = 0;
  int bridgeSets = 0;
  int bridgeFails = 0;
  Day lastDay = 0;
  double? slope;
  double? pred;
  double gsUsed = 0;
  double lastChangeWk = -99;
  double b = 2;
  int tMinCount = 0;
  Reason reason = const LocalResetReason();

  /// The state just before the last prescription decision, and that
  /// decision's inputs: a mode or trigger change re-decides from here.
  _ExState? pre;
  _Decision? decision;

  _ExState copy() => _ExState(def, repLoss)
    ..w = w
    ..loads = [...loads]
    ..targets = [...targets]
    ..eHat = eHat
    ..histT = [...histT]
    ..histY = [...histY]
    ..histRaw = [...histRaw]
    ..n = n
    ..missCount = missCount
    ..bridge = bridge
    ..bridgeW = bridgeW
    ..bridgeSets = bridgeSets
    ..bridgeFails = bridgeFails
    ..lastDay = lastDay
    ..slope = slope
    ..pred = pred
    ..gsUsed = gsUsed
    ..lastChangeWk = lastChangeWk
    ..b = b
    ..tMinCount = tMinCount
    ..reason = reason
    ..pre = pre
    ..decision = decision;
}

/// Inputs of one prescription decision (sim.py: _prescribe_R / _prescribe_T
/// plus the local-reset check).
class _Decision {
  const _Decision({
    required this.wk,
    required this.day,
    required this.mode,
    required this.trigger,
    this.repsMin = const [],
    this.sideTotals = const [],
    this.times = const [],
    this.initial = false,
  });

  final double wk;
  final Day day;
  final Mode mode;
  final IncreaseTrigger trigger;
  final List<int> repsMin;
  final List<int> sideTotals;
  final List<int> times;

  /// First session: no local-reset check.
  final bool initial;

  bool sameSettings(EngineConfig c) => c.mode == mode && c.trigger == trigger;

  _Decision under(EngineConfig c) => _Decision(
    wk: wk,
    day: day,
    mode: c.mode,
    trigger: c.trigger,
    repsMin: repsMin,
    sideTotals: sideTotals,
    times: times,
    initial: initial,
  );
}

/// Replays the training history in date order and prescribes next sessions.
///
/// Feed bodyweights, carry calibrations and manual deloads first (they are
/// looked up by date), then [logSession] for every session in date order.
/// Raw data is never changed; to apply an edit, build a new engine and replay.
class Engine {
  Engine({
    required List<ExerciseDef> program,
    required this.config,
    Map<String, EngineConfig> configsByVersion = const {},
    Day? originDay,
  }) : _defs = {for (final e in program) e.id: e},
       _order = {for (var i = 0; i < program.length; i++) program[i].id: i},
       _configs = {...configsByVersion, config.version: config},
       _origin = originDay;

  /// The configuration for new prescriptions (current mode and trigger).
  EngineConfig config;
  final Map<String, ExerciseDef> _defs;
  final Map<String, int> _order;
  final Map<String, EngineConfig> _configs;
  final Map<String, _ExState> _st = {};
  final SplayTreeMap<Day, double> _bw = SplayTreeMap();
  final Map<String, List<CarryCalibration>> _carryCal = {};
  final Set<Day> _manualDeloadWeeks = {};
  final List<Day> _decidedDeloadWeeks = [];
  final List<double> _rhoWindow = [];
  bool _globalDue = false;
  Day? _pendingDeloadWeek;
  Day? _origin;
  Day? _lastSessionDay;

  /// Days with a session, in order (for the break rule, §7.4).
  final List<Day> _sessionDays = [];

  // ---- inputs -------------------------------------------------------------

  /// Adds a morning weight. A later entry on the same day replaces it.
  void addBodyweight(BodyweightEntry e) => _bw[e.day] = e.kg;

  void addCarryCalibration(CarryCalibration c) =>
      (_carryCal[c.exerciseId] ??= []).add(c);

  /// The user asked for a deload in the week starting [weekStart] (Monday).
  void addManualDeload(Day weekStart) => _manualDeloadWeeks.add(weekStart);

  // ---- queries ------------------------------------------------------------

  /// Mondays of the deload weeks decided by the readiness rule.
  List<Day> get decidedDeloadWeeks => List.unmodifiable(_decidedDeloadWeeks);

  bool isDeloadWeek(Day day) {
    final w = weekStartOf(day);
    return _decidedDeloadWeeks.contains(w) || _manualDeloadWeeks.contains(w);
  }

  /// The last [EngineConfig.readinessWindow] session residuals since the last
  /// deload.
  List<double> get readinessWindow => List.unmodifiable(_rhoWindow);

  bool get globalDeloadDue => _globalDue;

  /// 7-day average bodyweight on [day] (§11.1), or null with no entries.
  double? bodyweightAverage(Day day) {
    final from = day - config.bodyweightWindowDays + 1;
    final vals = [
      for (final e in _bw.entries)
        if (e.key >= from && e.key <= day) e.value,
    ];
    if (vals.length >= config.bodyweightMinEntries) {
      return vals.reduce((a, b) => a + b) / vals.length;
    }
    final last = _bw.lastKeyBefore(day + 1);
    if (last != null) return _bw[last];
    return _bw.isEmpty ? null : _bw[_bw.firstKey()];
  }

  /// Prescription for [exerciseId] on [day]. Does not change engine state.
  Prescription prescribe(String exerciseId, Day day, {bool? deload}) {
    final def = _def(exerciseId);
    final s = _st[exerciseId];
    final isDeload = deload ?? isDeloadWeek(day);
    if (s == null) {
      final load = def.startLoad;
      return Prescription(
        exerciseId: exerciseId,
        cls: def.cls,
        loads: load == null ? const [] : List.filled(def.workingSets, load),
        targets: null,
        rStar: config.rStar(iso: def.iso),
        repCap: config.repCapFor(def.id),
        reason: CalibrationReason(
          config.rStar(iso: def.iso),
          timed: def.cls == ExerciseClass.timed,
        ),
        isCalibration: true,
        bodyweightUsed: def.cls == ExerciseClass.bodyweight
            ? bodyweightAverage(day)
            : null,
      );
    }
    return _plan(_redecide(s, config).copy(), day, isDeload, config);
  }

  /// Derived state of an exercise, for display (null before its first session).
  ({double eHat, double? slope, double rate, double repLoss, double? b})?
  estimates(String exerciseId) {
    final s = _st[exerciseId];
    if (s == null) return null;
    return (
      eHat: s.eHat,
      slope: s.slope,
      rate: _rate(s.def),
      repLoss: s.repLoss,
      b: s.def.cls == ExerciseClass.timed ? s.b : null,
    );
  }

  // ---- processing ---------------------------------------------------------

  /// Processes one finished session. Sessions must arrive in date order.
  SessionResult logSession(SessionLog session) {
    final day = session.day;
    if (_lastSessionDay != null && day < _lastSessionDay!) {
      throw ArgumentError(
        'Sessions must be logged in date order '
        '($day after $_lastSessionDay).',
      );
    }
    if (_sessionDays.isEmpty || _sessionDays.last != day) {
      _sessionDays.add(day);
    }
    _lastSessionDay = day;
    _origin ??= day;
    final cfg = _configFor(session);
    final week = weekStartOf(day);

    // A decided deload week has started (even if it had no sessions).
    if (_pendingDeloadWeek != null && week >= _pendingDeloadWeek!) {
      _rhoWindow.clear();
      _globalDue = false;
      _pendingDeloadWeek = null;
    }
    if (session.isDeload) {
      _rhoWindow.clear();
      _globalDue = false;
    }

    final logs = [
      for (final l in session.exercises)
        if (!l.isEmpty) l,
    ]..sort((a, b) => _orderOf(a.exerciseId).compareTo(_orderOf(b.exerciseId)));

    final results = <ExerciseResult>[];
    for (final log in logs) {
      final def = _def(log.exerciseId);
      var s = _st[def.id];
      if (s == null) {
        if (session.isDeload) continue; // never calibrate on a deload
        s = _st[def.id] = _ExState(def, cfg.defaultRepLoss);
        results.add(_initialise(s, day, log, cfg));
        continue;
      }
      s = _st[def.id] = _redecide(s, cfg);
      final events = <EngineEvent>[];
      _plan(s, day, session.isDeload, cfg, events: events);
      final r = _log(s, day, log, session.isDeload, cfg, events);
      if (r != null) results.add(r);
    }

    double? rho;
    Day? decided;
    final rhos = [
      for (final r in results)
        if (r.rho != null) r.rho!,
    ];
    if (rhos.isNotEmpty && !session.isDeload) {
      rho = rhos.reduce((a, b) => a + b) / rhos.length;
      _rhoWindow.add(rho);
      final n = cfg.readinessWindow;
      final recent = _rhoWindow.length > n
          ? _rhoWindow.sublist(_rhoWindow.length - n)
          : _rhoWindow;
      _globalDue =
          recent.length >= n &&
          recent.reduce((a, b) => a + b) / recent.length < cfg.deloadThreshold;
      if (_globalDue && _pendingDeloadWeek == null) {
        decided = _pendingDeloadWeek = week + 7;
        _decidedDeloadWeeks.add(decided);
      }
    } else if (session.isDeload) {
      _globalDue = false;
    }
    return SessionResult(
      day: day,
      isDeload: session.isDeload,
      exercises: results,
      rho: rho,
      deloadWeekDecided: decided,
    );
  }

  // ---- internals ----------------------------------------------------------

  /// The longest stretch in days between [from] and [to] without a session
  /// (sessions on [from] and [to] themselves bound it).
  int _longestIdle(Day from, Day to) {
    var longest = 0;
    var next = to;
    for (var i = _sessionDays.length - 1; i >= 0; i--) {
      final d = _sessionDays[i];
      if (d >= to) continue;
      if (d <= from) break;
      longest = math.max(longest, next - d);
      next = d;
    }
    return math.max(longest, next - from);
  }

  ExerciseDef _def(String id) =>
      _defs[id] ?? (throw ArgumentError('Unknown exercise "$id".'));

  int _orderOf(String id) => _order[id] ?? (1 << 30);

  EngineConfig _configFor(SessionLog s) {
    final base =
        (s.algorithmVersion == null ? null : _configs[s.algorithmVersion!]) ??
        config;
    return (s.mode == null && s.trigger == null) ||
            (s.mode == base.mode && s.trigger == base.trigger)
        ? base
        : base.copyWith(mode: s.mode, trigger: s.trigger);
  }

  double _wk(Day day) => (day - _origin!) / 7.0;

  double _bwOrThrow(Day day) =>
      bodyweightAverage(day) ??
      (throw StateError('A bodyweight entry is needed for chin-up loads.'));

  double _total(ExerciseDef e, double w, Day day) =>
      e.cls == ExerciseClass.bodyweight ? _bwOrThrow(day) + w : w;

  double _rHat(_ExState s, double totalLoad, EngineConfig cfg) => predictedReps(
    s.eHat,
    totalLoad,
    cfg.rStar(iso: s.def.iso),
    k: cfg.epleyK,
  );

  double? _calibratedB(String id, Day day) {
    final cals = _carryCal[id];
    if (cals == null) return null;
    CarryCalibration? best;
    for (final c in cals) {
      if (c.day <= day && (best == null || c.day >= best.day)) best = c;
    }
    return best?.exponent(
      lo: config.carryExponentMin,
      hi: config.carryExponentMax,
    );
  }

  // §8: pooled rate --------------------------------------------------------

  (double, double) _pooled(Iterable<_ExState> states) {
    var num = 0.0, den = 0.0;
    for (final s in states) {
      if (s.slope != null) {
        num += s.n * s.slope!;
        den += s.n;
      }
    }
    return den > 0 ? (num / den, den) : (0.0, 0.0);
  }

  double _rate(ExerciseDef def, [EngineConfig? c]) {
    final cfg = c ?? config;
    final all = _st.values;
    final (gh, ng) = _pooled(all);
    final gGlob = shrink(ng, gh, cfg.shrinkage, cfg.priorRate);
    final (gmHat, nm) = _pooled(
      all.where((s) => s.def.muscleGroup == def.muscleGroup),
    );
    final gm = shrink(nm, gmHat, cfg.shrinkage, gGlob);
    final s = _st[def.id];
    final k = def.primary ? cfg.shrinkagePrimary : cfg.shrinkage;
    final ni = (s != null && s.slope != null) ? s.n.toDouble() : 0.0;
    return ((ni != 0 ? ni * s!.slope! : 0.0) + k * gm) / (ni + k);
  }

  double _gs(ExerciseDef def, EngineConfig cfg) =>
      math.min(math.max(_rate(def, cfg), 0.0), cfg.rateCap) / 1.0; // f_i = 1

  void _setPred(_ExState s, EngineConfig cfg) {
    final gs = _gs(s.def, cfg);
    s.gsUsed = gs;
    s.pred = s.def.cls == ExerciseClass.timed ? s.eHat + gs : s.eHat * (1 + gs);
  }

  void _updateSlope(_ExState s, EngineConfig cfg) {
    if (s.n >= cfg.minSessionsForSlope) {
      final last = s.histT.last;
      final wts = [
        for (final t in s.histT)
          math.pow(2.0, -(last - t) / cfg.halfLifeWeeks).toDouble(),
      ];
      s.slope = wlsSlope(s.histT, s.histY, wts);
    } else {
      s.slope = null;
    }
  }

  // §10.3: carry ------------------------------------------------------------

  List<double> _carrySeries(_ExState s, EngineConfig cfg) {
    double? ph;
    final ys = <double>[];
    for (final (_, w, t1) in s.histRaw) {
      final p = carryIndex(w, t1, s.b);
      ph = ph == null ? p : ewma(ph, p, cfg.alpha);
      ys.add(ph);
    }
    return ys;
  }

  void _fitB(_ExState s, EngineConfig cfg) {
    final raw = [
      for (final r in s.histRaw)
        if (r.$3 < cfg.carryTMax) r,
    ];
    final loads = {for (final r in raw) (r.$2 * 100).round()};
    if (loads.length < cfg.carryMinLoadsForFit) return;
    final slope = olsPartialSlope(
      [for (final r in raw) math.log(r.$2)],
      [for (final r in raw) r.$1],
      [for (final r in raw) math.log(math.max(r.$3, 1))],
    );
    if (slope == null) return;
    s.b = (-slope).clamp(cfg.carryExponentMin, cfg.carryExponentMax).toDouble();
  }

  // §4: first session ---------------------------------------------------------

  ExerciseResult _initialise(
    _ExState s,
    Day day,
    ExerciseLog log,
    EngineConfig cfg,
  ) {
    final e = s.def;
    final wk = _wk(day);
    s.lastDay = day;
    s.b = _calibratedB(e.id, day) ?? cfg.carryExponent;
    final events = <EngineEvent>[];
    double eObs;
    if (e.cls == ExerciseClass.timed) {
      final t = log.timedSets;
      s.w = t.first.load;
      s.histRaw = [(wk, s.w, t.first.seconds)];
      s.histT = [wk];
      s.histY = _carrySeries(s, cfg);
      s.n = 1;
      s.eHat = eObs = s.histY.last;
      _record(
        s,
        _Decision(
          wk: wk,
          day: day,
          mode: cfg.mode,
          trigger: cfg.trigger,
          times: [for (final x in t) x.seconds],
          initial: true,
        ),
        cfg,
        events,
      );
    } else {
      final sides = _sides(log);
      s.w = sides.first.first.load;
      final wt = _total(e, s.w, day);
      eObs = [
        for (final side in sides)
          effortE1rm(wt, side.first.reps, side.first.rir, k: cfg.epleyK),
      ].reduce(math.min);
      s.eHat = eObs;
      s.n = 1;
      s.histT = [wk];
      s.histY = [math.log(eObs)];
      final logged = [for (final x in sides.first) x.load];
      s.loads = logged.length == e.workingSets
          ? logged
          : List.filled(e.workingSets, s.w);
      _record(
        s,
        _Decision(
          wk: wk,
          day: day,
          mode: cfg.mode,
          trigger: cfg.trigger,
          repsMin: _repsMin(sides),
          sideTotals: _sideTotals(sides),
          initial: true,
        ),
        cfg,
        events,
      );
    }
    return _result(s, day, eObs, null, events);
  }

  // Prescription decisions ------------------------------------------------------

  void _decide(
    _ExState s,
    _Decision d,
    EngineConfig cfg,
    List<EngineEvent> ev,
  ) {
    if (s.def.cls == ExerciseClass.timed) {
      _prescribeT(s, d.wk, d.times, cfg);
    } else {
      _prescribeR(s, d.wk, d.repsMin, d.sideTotals, d.day, cfg, ev);
    }
    if (!d.initial) _checkReset(s, d.wk, d.day, cfg, ev);
  }

  void _record(
    _ExState s,
    _Decision d,
    EngineConfig cfg,
    List<EngineEvent> ev,
  ) {
    s.pre = s.copy()
      ..pre = null
      ..decision = null;
    s.decision = d;
    _decide(s, d, cfg, ev);
  }

  /// The state with its last decision re-made under [cfg]'s mode and trigger
  /// (a settings change applies to the very next prescription).
  _ExState _redecide(_ExState s, EngineConfig cfg) {
    final d = s.decision, pre = s.pre;
    if (d == null || pre == null || d.sameSettings(cfg)) return s;
    final t = pre.copy();
    _decide(t, d, cfg, <EngineEvent>[]);
    return t
      ..pre = pre
      ..decision = d.under(cfg);
  }

  // Session planning (plan() in sim.py): break return and deload. ------------

  Prescription _plan(
    _ExState s,
    Day day,
    bool deload,
    EngineConfig cfg, {
    List<EngineEvent>? events,
  }) {
    final e = s.def;
    final n = e.workingSets;
    final d = e.increment;
    final gap = day - s.lastDay;
    // §7.4 (v1.2.2): a real break is a stretch of more than breakDays with
    // no training at all since the exercise was last done, or the exercise
    // not done for more than breakDaysExercise. A workout that only slipped
    // in the rotation while training went on is not a break.
    if ((_longestIdle(s.lastDay, day) > cfg.breakDays ||
            gap > cfg.breakDaysExercise) &&
        !deload) {
      if (e.cls == ExerciseClass.bodyweight) {
        final tot = _total(e, s.w, day);
        s.w = floorTo(cfg.breakFactor * tot - _bwOrThrow(day), d);
      } else {
        s.w = math.max(d, floorTo(cfg.breakFactor * s.w, d));
      }
      s.bridge = false;
      s.loads = List.filled(n, s.w);
      if (e.cls == ExerciseClass.timed) {
        s.targets = List.filled(n, cfg.carryTMin);
      } else {
        final tau = targetAtNewLoad(
          _rHat(s, _total(e, s.w, day), cfg),
          floor: cfg.repFloor,
          max: cfg.repTargetMaxFor(e.id),
        );
        s.targets = stepDownTargets(tau, s.repLoss, n);
      }
      s.lastChangeWk = _wk(day);
      _setPred(s, cfg);
      s.reason = BreakReturnReason(gap);
      events?.add(const EngineEvent(EventKind.breakReturn));
    }
    final bw = e.cls == ExerciseClass.bodyweight ? _bwOrThrow(day) : null;
    if (deload) {
      final nd = (cfg.deloadSetFraction * n - 1e-9).ceil();
      final loads = [
        for (final w in s.loads.take(nd))
          e.cls == ExerciseClass.bodyweight
              ? floorTo(cfg.deloadLoadFactor * (bw! + w) - bw, d)
              : math.max(d, floorTo(cfg.deloadLoadFactor * w, d)),
      ];
      return Prescription(
        exerciseId: e.id,
        cls: e.cls,
        loads: loads,
        targets: null,
        rStar: cfg.deloadRir,
        repCap: cfg.deloadRepCap,
        reason: DeloadReason(sets: nd, rir: cfg.deloadRir),
        isDeload: true,
        bodyweightUsed: bw,
      );
    }
    return Prescription(
      exerciseId: e.id,
      cls: e.cls,
      loads: [...s.loads],
      targets: [...s.targets],
      rStar: cfg.rStar(iso: e.iso),
      repCap: cfg.repCapFor(e.id),
      reason: s.reason,
      newLoadSets: s.bridge ? s.bridgeSets : 0,
      bodyweightUsed: bw,
    );
  }

  // log_session() in sim.py ---------------------------------------------------

  ExerciseResult? _log(
    _ExState s,
    Day day,
    ExerciseLog log,
    bool deload,
    EngineConfig cfg,
    List<EngineEvent> events,
  ) {
    final e = s.def;
    final wk = _wk(day);
    s.lastDay = day;
    if (deload) return null;
    final a = cfg.alpha;
    double? rho;
    double eObs;
    if (e.cls == ExerciseClass.timed) {
      final times = [for (final t in log.timedSets) t.seconds];
      final load0 = log.timedSets.first.load;
      if (load0 != s.w) {
        s.w = load0; // the lifter used another load than prescribed
        events.add(const EngineEvent(EventKind.loadOverride));
      }
      s.histRaw.add((wk, load0, times.first));
      final calB = _calibratedB(e.id, day);
      if (calB != null) {
        s.b = calB;
      } else {
        _fitB(s, cfg);
      }
      final ys = _carrySeries(s, cfg);
      eObs = carryIndex(load0, times.first, s.b);
      if (s.pred != null) rho = eObs - s.pred!;
      s.eHat = ys.last;
      s.histT.add(wk);
      s.histY = ys;
      s.n += 1;
      _updateSlope(s, cfg);
      _record(
        s,
        _Decision(
          wk: wk,
          day: day,
          mode: cfg.mode,
          trigger: cfg.trigger,
          times: times,
        ),
        cfg,
        events,
      );
    } else {
      final sides = _sides(log);
      final loads = [for (final x in sides.first) x.load];
      _reconcileLoads(s, loads, events);
      final wt = _total(e, loads.first, day);
      eObs = [
        for (final side in sides)
          effortE1rm(wt, side.first.reps, side.first.rir, k: cfg.epleyK),
      ].reduce(math.min);
      if (s.pred != null) rho = math.log(eObs / s.pred!);
      s.eHat = ewma(s.eHat, eObs, a);
      s.histT.add(wk);
      s.histY.add(math.log(s.eHat));
      s.n += 1;
      _updateSlope(s, cfg);
      final repsMin = _repsMin(sides);
      if (loads.toSet().length == 1 && repsMin.length > 1) {
        var drop = 0;
        for (var j = 0; j < repsMin.length - 1; j++) {
          drop += repsMin[j] - repsMin[j + 1];
        }
        s.repLoss = ewma(
          s.repLoss,
          math.max(0.0, drop / (repsMin.length - 1)),
          a,
        );
      }
      _record(
        s,
        _Decision(
          wk: wk,
          day: day,
          mode: cfg.mode,
          trigger: cfg.trigger,
          repsMin: repsMin,
          sideTotals: _sideTotals(sides),
        ),
        cfg,
        events,
      );
    }
    return _result(s, day, eObs, rho, events);
  }

  /// When the logged loads differ from the prescription, the logged loads
  /// win: a bridge is dropped and the most used load becomes current.
  void _reconcileLoads(_ExState s, List<double> logged, List<EngineEvent> ev) {
    var same = logged.length <= s.loads.length;
    for (var j = 0; same && j < logged.length; j++) {
      same = logged[j] == s.loads[j];
    }
    if (same) return;
    final counts = <double, int>{};
    for (final w in logged) {
      counts[w] = (counts[w] ?? 0) + 1;
    }
    var best = logged.first;
    for (final w in logged) {
      if (counts[w]! > counts[best]!) best = w;
    }
    s.bridge = false;
    s.w = best;
    s.loads = [...logged];
    ev.add(const EngineEvent(EventKind.loadOverride));
  }

  List<List<WorkingSet>> _sides(ExerciseLog log) {
    if (log.sets.isEmpty) {
      throw ArgumentError('No working sets for ${log.exerciseId}.');
    }
    if (_def(log.exerciseId).cls != ExerciseClass.unilateral) return [log.sets];
    final l = [
      for (final x in log.sets)
        if (x.side != Side.right) x,
    ];
    final r = [
      for (final x in log.sets)
        if (x.side != Side.left) x,
    ];
    return [if (l.isNotEmpty) l, if (r.isNotEmpty) r];
  }

  /// Reps per set, weaker side for class U.
  List<int> _repsMin(List<List<WorkingSet>> sides) {
    final n = sides.map((s) => s.length).reduce(math.min);
    return [
      for (var j = 0; j < n; j++) sides.map((s) => s[j].reps).reduce(math.min),
    ];
  }

  List<int> _sideTotals(List<List<WorkingSet>> sides) => [
    for (final side in sides) side.fold(0, (t, x) => t + x.reps),
  ];

  // §7: prescription for rep classes -----------------------------------------

  void _prescribeR(
    _ExState s,
    double wk,
    List<int> repsMin,
    List<int> sideTotals,
    Day day,
    EngineConfig cfg,
    List<EngineEvent> ev,
  ) {
    final e = s.def;
    final n = e.workingSets;
    final gs = _setPredAndGet(s, cfg);
    double? bridgeDone;
    var bridgeCancelled = false;
    if (s.bridge) {
      var back = false;
      final atNew = repsMin.take(s.bridgeSets);
      if (atNew.every((r) => r >= cfg.repFloor)) {
        s.bridgeSets += 1;
        s.bridgeFails = 0;
      } else {
        s.bridgeFails += 1;
        if (s.bridgeFails >= 2) {
          s.bridgeSets -= 1;
          s.bridgeFails = 0;
          back = true;
        }
      }
      if (s.bridgeSets <= 0) {
        s.bridge = false;
        s.loads = List.filled(n, s.w);
        bridgeCancelled = true;
        ev.add(const EngineEvent(EventKind.bridgeCancel));
      } else if (s.bridgeSets >= n) {
        s.bridge = false;
        s.w = s.bridgeW;
        s.loads = List.filled(n, s.w);
        bridgeDone = s.w;
        ev.add(const EngineEvent(EventKind.bridgeDone));
      } else {
        s.loads = [
          ...List.filled(s.bridgeSets, s.bridgeW),
          ...List.filled(n - s.bridgeSets, s.w),
        ];
        s.targets = [
          ...List.filled(s.bridgeSets, cfg.repFloor),
          ...List.filled(n - s.bridgeSets, cfg.repTargetMaxFor(e.id)),
        ];
        s.reason = BridgeStepReason(
          setsAtNew: s.bridgeSets,
          sets: n,
          newLoad: s.bridgeW,
          back: back,
        );
        ev.add(EngineEvent(back ? EventKind.bridgeBack : EventKind.bridgeStep));
        return;
      }
    }

    // (A) increase trigger
    final perSet = cfg.repTargetMaxFor(e.id);
    final total = repsMin.fold(0, (t, r) => t + r);
    final everySet = cfg.trigger == IncreaseTrigger.everySet;
    final bool hit;
    if (everySet) {
      hit = repsMin.every((r) => r >= perSet);
    } else if (e.cls == ExerciseClass.unilateral) {
      hit = sideTotals.every((t) => t >= perSet * n); // each side (§10.1)
    } else {
      hit = total >= perSet * n;
    }
    if (repsMin.length == n && hit && s.loads.toSet().length == 1) {
      _increase(
        s,
        wk,
        day,
        cfg,
        ev,
        totalReps: e.cls == ExerciseClass.unilateral
            ? sideTotals.reduce(math.min)
            : total,
      );
      return;
    }

    // (B) rep progression
    final rStar = cfg.rStar(iso: e.iso);
    final wt = _total(e, s.w, day);
    s.loads = List.filled(n, s.w);
    s.targets = repProgressionTargets(
      eHat: s.eHat,
      gs: gs,
      m: cfg.m,
      totalLoad: wt,
      rStar: rStar,
      repLoss: s.repLoss,
      lastReps: repsMin,
      delta: cfg.floorDelta,
      n: n,
      max: cfg.repTargetMaxFor(e.id),
      k: cfg.epleyK,
    );
    s.reason = ProgressionReason(
      rStar: rStar,
      bridgeDone: bridgeDone,
      bridgeCancelled: bridgeCancelled,
    );

    // (C) miss rule
    if (repsMin.first < cfg.repFloor) {
      s.missCount += 1;
      if (s.missCount >= 2) {
        final d = e.increment;
        s.w = e.cls == ExerciseClass.bodyweight
            ? s.w - d
            : math.max(d, s.w - d);
        final tau = targetAtNewLoad(
          _rHat(s, _total(e, s.w, day), cfg),
          floor: cfg.repFloor,
          max: cfg.repTargetMaxFor(e.id),
        );
        s.loads = List.filled(n, s.w);
        s.targets = stepDownTargets(tau, s.repLoss, n);
        s.missCount = 0;
        s.lastChangeWk = wk;
        s.reason = MissDropReason(d);
        ev.add(const EngineEvent(EventKind.missDrop));
      }
    } else {
      s.missCount = 0;
    }
  }

  double _setPredAndGet(_ExState s, EngineConfig cfg) {
    _setPred(s, cfg);
    return s.gsUsed;
  }

  void _increase(
    _ExState s,
    double wk,
    Day day,
    EngineConfig cfg,
    List<EngineEvent> ev, {
    required int totalReps,
  }) {
    final e = s.def;
    final d = e.increment;
    final n = e.workingSets;
    final rStar = cfg.rStar(iso: e.iso);
    final wt = _total(e, s.w, day);
    final k = increaseSteps(
      eHat: s.eHat,
      totalLoad: wt,
      increment: d,
      rStar: rStar,
      jumpReps: cfg.multiIncrementReps,
      k: cfg.epleyK,
    );
    final wNew = s.w + k * d;
    final rh = _rHat(s, _total(e, wNew, day), cfg);
    s.lastChangeWk = wk;
    s.missCount = 0;
    ev.add(EngineEvent(EventKind.increase, steps: k));
    final reason = IncreaseReason(
      deltaKg: k * d,
      totalReps: totalReps,
      threshold: cfg.repTargetMaxFor(e.id) * n,
      everySet: cfg.trigger == IncreaseTrigger.everySet,
      bridge: rh < cfg.repFloor,
    );
    s.reason = reason;
    if (rh < cfg.repFloor) {
      // §7.2 bridge: one set moves to the new load per successful session
      s.bridge = true;
      s.bridgeW = wNew;
      s.bridgeSets = 1;
      s.bridgeFails = 0;
      s.loads = [wNew, ...List.filled(n - 1, s.w)];
      s.targets = [
        cfg.repFloor,
        ...List.filled(n - 1, cfg.repTargetMaxFor(e.id)),
      ];
      ev.add(const EngineEvent(EventKind.bridgeStart));
      return;
    }
    s.w = wNew;
    s.loads = List.filled(n, wNew);
    final tau = targetAtNewLoad(
      rh,
      floor: cfg.repFloor,
      max: cfg.repTargetMaxFor(e.id),
      minTarget: cfg.mode == Mode.hardcore
          ? cfg.hardcoreMinTargetAfterIncrease
          : null,
    );
    s.targets = stepDownTargets(tau, s.repLoss, n);
  }

  // §10.3: prescription for the carry -------------------------------------------

  void _prescribeT(_ExState s, double wk, List<int> times, EngineConfig cfg) {
    final e = s.def;
    final n = e.workingSets;
    final gs = _setPredAndGet(s, cfg);
    s.loads = List.filled(n, s.w);
    if (times.every((t) => t >= cfg.carryTMax)) {
      final wNew = s.w + e.increment;
      final tNew = carryTimeAfterIncrease(
        seconds: times.first,
        load: s.w,
        newLoad: wNew,
        b: s.b,
        tMin: cfg.carryTMin,
        tMax: cfg.carryTMax,
        rounding: cfg.carryRounding,
      );
      s.w = wNew;
      s.loads = List.filled(n, wNew);
      s.targets = List.filled(n, tNew);
      s.lastChangeWk = wk;
      s.tMinCount = 0;
      s.reason = CarryIncreaseReason(e.increment, cfg.carryTMax);
      return;
    }
    final tn = carryTimeTarget(
      lastSeconds: times.first,
      b: s.b,
      m: cfg.m,
      gs: gs,
      tMin: cfg.carryTMin,
      tMax: cfg.carryTMax,
      rounding: cfg.carryRounding,
    );
    s.targets = List.filled(n, tn);
    s.reason = CarryProgressionReason(tn);
    if (times.reduce(math.min) < cfg.carryTMin) {
      s.tMinCount += 1;
      if (s.tMinCount >= 2) {
        s.w = math.max(e.increment, s.w - e.increment);
        s.loads = List.filled(n, s.w);
        s.tMinCount = 0;
        s.lastChangeWk = wk;
        s.reason = MissDropReason(e.increment, timed: true);
      }
    } else {
      s.tMinCount = 0;
    }
  }

  // §9.2: local reset ---------------------------------------------------------

  void _checkReset(
    _ExState s,
    double wk,
    Day day,
    EngineConfig cfg,
    List<EngineEvent> ev,
  ) {
    final window = cfg.resetWindowWeeks;
    if (wk - s.lastChangeWk < window + 1e-6) return;
    final xs = <double>[], ys = <double>[];
    for (var j = 0; j < s.histT.length; j++) {
      if (s.histT[j] > wk - window - 1e-6) {
        xs.add(s.histT[j]);
        ys.add(s.histY[j]);
      }
    }
    if (xs.length < cfg.resetMinPoints) return;
    final slope = wlsSlope(xs, ys);
    if (slope <= cfg.resetSlope && !_globalDue) {
      final e = s.def;
      final n = e.workingSets;
      final d = e.increment;
      if (e.cls == ExerciseClass.bodyweight) {
        final tot = _total(e, s.w, day);
        s.w = floorTo(cfg.resetFactor * tot - _bwOrThrow(day), d);
      } else {
        s.w = math.max(d, floorTo(cfg.resetFactor * s.w, d));
      }
      s.bridge = false;
      s.loads = List.filled(n, s.w);
      if (e.cls == ExerciseClass.timed) {
        s.targets = List.filled(n, cfg.carryTMin);
      } else {
        final tau = targetAtNewLoad(
          _rHat(s, _total(e, s.w, day), cfg),
          floor: cfg.repFloor,
          max: cfg.repTargetMaxFor(e.id),
        );
        s.targets = stepDownTargets(tau, s.repLoss, n);
      }
      s.lastChangeWk = wk;
      s.reason = const LocalResetReason();
      ev.add(const EngineEvent(EventKind.localReset));
    }
  }

  ExerciseResult _result(
    _ExState s,
    Day day,
    double eObs,
    double? rho,
    List<EngineEvent> events,
  ) => ExerciseResult(
    exerciseId: s.def.id,
    day: day,
    e: eObs,
    eHat: s.eHat,
    slope: s.slope,
    rate: _rate(s.def),
    sessionRate: s.gsUsed,
    repLoss: s.repLoss,
    rho: rho,
    carryExponent: s.def.cls == ExerciseClass.timed ? s.b : null,
    events: events,
    nextLoads: [...s.loads],
    nextTargets: [...s.targets],
    inBridge: s.bridge,
  );
}
