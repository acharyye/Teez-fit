/// Pure prescription rules of spec 01. Every function is deterministic and
/// side-effect free. The arithmetic mirrors `reference/sim.py` (class `Algo`)
/// operation for operation, so results match it to floating-point precision.
library;

import 'dart:math' as math;

/// x rounded down to a multiple of [delta] (with sim.py's 1e-9 guard).
double floorTo(double x, double delta) =>
    delta * (x / delta + 1e-9).floorToDouble();

/// Effort-adjusted Epley e1RM (§5.1): E = w (1 + (r + RIR) / k).
double effortE1rm(double load, int reps, int rir, {double k = 30}) =>
    load * (1 + (reps + rir) / k);

/// Predicted reps at total load [w] when stopping at [rStar] (§5.3).
double predictedReps(double eHat, double w, int rStar, {double k = 30}) =>
    k * (eHat / w - 1.0) - rStar;

/// EWMA update (§5.2).
double ewma(double previous, double observation, double alpha) =>
    alpha * observation + (1 - alpha) * previous;

/// Weighted least-squares slope (§8.1). Returns 0 when x has no spread.
double wlsSlope(List<double> x, List<double> y, [List<double>? w]) {
  final n = x.length;
  final wt = w ?? List<double>.filled(n, 1);
  var sw = 0.0, sx = 0.0, sy = 0.0;
  for (var i = 0; i < n; i++) {
    sw += wt[i];
    sx += wt[i] * x[i];
    sy += wt[i] * y[i];
  }
  final xm = sx / sw, ym = sy / sw;
  var den = 0.0, num = 0.0;
  for (var i = 0; i < n; i++) {
    den += wt[i] * (x[i] - xm) * (x[i] - xm);
  }
  if (den <= 1e-12) return 0.0;
  for (var i = 0; i < n; i++) {
    num += wt[i] * (x[i] - xm) * (y[i] - ym);
  }
  return num / den;
}

/// Shrinkage of an estimate toward a prior (§8.2):
/// (N ĝ + k g_prior) / (N + k).
double shrink(double nObs, double estimate, double k, double prior) =>
    (nObs * estimate + k * prior) / (nObs + k);

/// Number of increments k* in a load increase (§7.1): the largest k ≥ 1 with
/// r̂(w + kΔ) ≥ [jumpReps], else 1. [totalLoad] is the current total load.
int increaseSteps({
  required double eHat,
  required double totalLoad,
  required double increment,
  required int rStar,
  int jumpReps = 8,
  double k = 30,
}) {
  var steps = 1;
  while (predictedReps(
            eHat,
            totalLoad + (steps + 1) * increment,
            rStar,
            k: k,
          ) >=
          jumpReps &&
      steps < 20) {
    steps++;
  }
  if (predictedReps(eHat, totalLoad + steps * increment, rStar, k: k) <
      jumpReps) {
    steps = 1;
  }
  return steps;
}

/// Per-set targets τ_j = max(1, τ − ⌊d j⌋) for j = 0..n-1 (§7.1, §7.4).
List<int> stepDownTargets(int tau, double repLoss, int n) => [
  for (var j = 0; j < n; j++) math.max(1, tau - (repLoss * j).floor()),
];

/// Rep target at a new load: clip(⌊r̂⌋, floor, max); Hardcore also raises it
/// to at least [minTarget] (§7.1).
int targetAtNewLoad(
  double rHat, {
  required int floor,
  required int max,
  int? minTarget,
}) {
  var tau = rHat.floor();
  if (minTarget != null) tau = math.max(tau, minTarget);
  return math.min(max, math.max(floor, tau));
}

/// Rep-progression targets (§7.3):
/// τ_j = min(max, max(r_need − ⌊d j⌋, r_last_j + δ)), floored at 1 rep like
/// the other target rules (only reachable after a 1-rep set).
List<int> repProgressionTargets({
  required double eHat,
  required double gs,
  required double m,
  required double totalLoad,
  required int rStar,
  required double repLoss,
  required List<int> lastReps,
  required int delta,
  required int n,
  int max = 10,
  double k = 30,
}) {
  final eTarget = eHat * (1 + m * gs);
  final rNeed = (k * (eTarget / totalLoad - 1.0) - rStar).ceil();
  return [
    for (var j = 0; j < n; j++)
      math.max(
        1,
        math.min(
          max,
          math.max(
            rNeed - (repLoss * j).floor(),
            (j < lastReps.length ? lastReps[j] : lastReps.last) + delta,
          ),
        ),
      ),
  ];
}

/// Carry performance index P = ln w + ln t / b (§10.3).
double carryIndex(double load, num seconds, double b) =>
    math.log(load) + math.log(math.max(seconds, 1)) / b;

/// New time target after a carry load increase (§10.3).
int carryTimeAfterIncrease({
  required num seconds,
  required double load,
  required double newLoad,
  required double b,
  int tMin = 30,
  int tMax = 60,
  int rounding = 5,
}) {
  final t =
      rounding * (seconds * math.pow(load / newLoad, b) / rounding).floor();
  return math.min(tMax, math.max(tMin, t));
}

/// Carry time target below the trigger (§10.3).
/// Never below [tMin] (decision #21, v1.2.1).
int carryTimeTarget({
  required num lastSeconds,
  required double b,
  required double m,
  required double gs,
  int tMin = 30,
  int tMax = 60,
  int rounding = 5,
}) => math.max(
  tMin,
  math.min(tMax, rounding * (lastSeconds * (1 + b * m * gs) / rounding).ceil()),
);

/// Ordinary least squares of y on [1, x1, x2]; returns the x1 coefficient,
/// or null when x1 and x2 are (near) collinear.
double? olsPartialSlope(List<double> x1, List<double> x2, List<double> y) {
  final n = x1.length;
  double mean(List<double> v) => v.reduce((a, b) => a + b) / n;
  final m1 = mean(x1), m2 = mean(x2), my = mean(y);
  var s11 = 0.0, s22 = 0.0, s12 = 0.0, s1y = 0.0, s2y = 0.0;
  for (var i = 0; i < n; i++) {
    final a = x1[i] - m1, c = x2[i] - m2, d = y[i] - my;
    s11 += a * a;
    s22 += c * c;
    s12 += a * c;
    s1y += a * d;
    s2y += c * d;
  }
  // x2 constant: the intercept absorbs it, and the x1 slope is the simple one.
  if (s22 <= 1e-12) return s11 <= 1e-12 ? null : s1y / s11;
  final det = s11 * s22 - s12 * s12;
  if (det.abs() <= 1e-12) return null;
  return (s1y * s22 - s2y * s12) / det;
}
