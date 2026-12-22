"""
Gym App — Monte Carlo simulation of the progressive overload algorithm.

A synthetic lifter (hidden "true" strength, fitness-fatigue dynamics, noisy RIR
self-ratings, non-Epley rep curves, bodyweight, carry endurance) trains the
5-day program for 52 weeks. The algorithm only sees the logged data, exactly as
the app would, and prescribes every next session per the specification.

Usage:  python3 sim.py            (quick smoke test)
        import sim; sim.run(...)  (used by experiments.py)
"""
import math
import numpy as np

# --------------------------------------------------------------------------
# Program. Fields: name, day, working sets, class, delta, group, primary, iso,
# start load, start reps per set (last logged session), logged set-1 RIR,
# drop sets (fatigue only)
# Loads: per dumbbell / per hand where applicable. Chin-up load = ADDED kg.
# --------------------------------------------------------------------------
DAYS = ["Push", "Pull", "Legs", "Arms & Shoulders", "Chest & Back"]
EX = [
    # Push
    ("Standing barbell press", 0, 3, "R", 2.0, "front_delts", True, False, 40, [8, 7, 7], 1, 0, True),
    ("Incline barbell bench press", 0, 3, "R", 2.0, "chest", True, False, 60, [9, 8, 7], 1, 0, True),
    ("Pec fly machine", 0, 3, "R", 2.5, "chest", False, True, 65, [8, 7, 7], 1, 0, True),
    ("Dumbbell lateral raise", 0, 4, "R", 2.0, "side_delts", False, True, 12, [10, 10, 10, 9], 1, 0, True),
    ("Chest press machine", 0, 2, "R", 2.5, "chest", False, False, 70, [9, 8], 2, 1, False),
    ("Triceps extension machine", 0, 3, "R", 2.5, "triceps", False, True, 20, [12, 12, 12], 1, 0, True),
    ("Single-arm cable pushdown", 0, 3, "U", 2.5, "triceps", False, True, 15, [10, 9, 9], 2, 1, False),
    # Pull
    ("T-bar row", 1, 3, "R", 2.0, "back", True, False, 50, [9, 8, 8], 2, 0, False),
    ("Lat pulldown", 1, 3, "R", 2.5, "back", True, False, 80, [10, 8, 8], 1, 0, True),
    ("Low row machine", 1, 3, "R", 2.5, "back", False, False, 70, [9, 8, 8], 2, 0, False),
    ("Seated cable row", 1, 3, "R", 2.5, "back", False, False, 65, [9, 8, 8], 2, 0, False),
    ("Rear delt fly machine", 1, 3, "R", 2.5, "rear_delts", False, True, 40, [10, 9, 9], 2, 0, False),
    ("Barbell curl", 1, 3, "R", 2.0, "biceps", False, True, 30, [9, 8, 8], 2, 0, False),
    ("Seated curl machine", 1, 3, "R", 2.5, "biceps", False, True, 35, [9, 8, 8], 2, 0, False),
    ("Dumbbell carry", 1, 3, "T", 2.0, "grip", False, False, 24, [45, 41, 38], 0, 0, False),
    # Legs
    ("Calf raise machine", 2, 3, "R", 2.5, "calves", False, True, 80, [10, 9, 9], 2, 0, False),
    ("Leg extension machine", 2, 3, "R", 2.5, "quads", False, True, 80, [9, 9, 8], 1, 0, True),
    ("Barbell squat", 2, 3, "R", 2.0, "quads", True, False, 70, [9, 8, 8], 1, 0, True),
    ("Hamstring curl machine", 2, 3, "R", 2.5, "hamstrings", False, True, 50, [9, 8, 8], 2, 0, False),
    ("Close-stance leg press", 2, 3, "R", 2.5, "quads", False, False, 140, [9, 8, 8], 2, 0, False),
    ("Weighted lunge", 2, 3, "U", 2.0, "quads", False, False, 14, [9, 8, 8], 2, 0, False),
    # Arms & Shoulders
    ("Seated dumbbell press", 3, 3, "R", 2.0, "front_delts", True, False, 18, [9, 8, 8], 2, 0, False),
    ("Close-grip bench press", 3, 3, "R", 2.0, "triceps", True, False, 50, [8, 7, 7], 2, 0, False),
    ("Chin-up", 3, 3, "B", 2.0, "back", True, False, 0, [8, 7, 6], 1, 0, False),
    ("Cable lateral raise", 3, 4, "R", 2.5, "side_delts", False, True, 7.5, [10, 9, 9, 8], 2, 0, False),
    ("Overhead cable triceps extension", 3, 3, "R", 2.5, "triceps", False, True, 20, [10, 9, 9], 2, 0, False),
    ("Incline dumbbell curl", 3, 3, "R", 2.0, "biceps", False, True, 14, [9, 8, 8], 1, 0, True),
    ("Rear delt cable fly", 3, 4, "R", 2.5, "rear_delts", False, True, 7.5, [10, 9, 9, 8], 2, 0, False),
    ("Skull crusher", 3, 3, "R", 2.0, "triceps", False, True, 25, [9, 8, 8], 2, 0, False),
    ("EZ bar curl", 3, 3, "R", 2.0, "biceps", False, True, 30, [9, 8, 8], 2, 0, False),
    # Chest & Back
    ("Reverse-grip lat pulldown", 4, 3, "R", 2.5, "back", True, False, 70, [9, 8, 8], 2, 0, False),
    ("Incline dumbbell press", 4, 3, "R", 2.0, "chest", True, False, 22, [9, 8, 8], 2, 0, False),
    ("Wide-grip seated row", 4, 3, "R", 2.5, "back", False, False, 60, [9, 8, 8], 2, 0, False),
    ("Cable fly", 4, 3, "R", 2.5, "chest", False, True, 15, [10, 9, 9], 2, 0, False),
    ("Row machine", 4, 3, "R", 2.5, "back", False, False, 65, [9, 8, 8], 2, 0, False),
    ("Incline chest press machine", 4, 3, "R", 2.5, "chest", False, False, 60, [9, 8, 8], 2, 0, False),
]
NEX = len(EX)
BW0 = 62.7
T_MIN, T_MAX = 30.0, 60.0

DEFAULTS = dict(
    alpha=0.4, H=6.0, k=6.0, k_primary=3.0, g0=0.005, g_cap=0.015,
    rho_thr=-0.03, rho_n=5, sched_every=7, break_days=14,
    rep_cap=12, r_jump=8,
    # v1.1 fixes (False = literal v1.0 behaviour)
    fix_rho_reset=False,      # clear readiness window after a deload
    fix_reset_cooldown=False, # no local-reset check within plateau window after a load change
    fix_carry_pred=False,     # P_pred = P_hat + g_s (v1.0 text: P_hat*(1+g_s))
    fix_b_time=False,         # fit carry exponent with a time covariate
    plateau_min_pts=0,        # extra points required for plateau slope (v1.1 tuning)
    plateau_w=None,           # override plateau window (weeks); None = mode default
    plateau_thr=0.0,          # reset if plateau slope <= this (per week)
    floor_offset=0,           # Normal-mode rep floor = last reps + delta_min + floor_offset
    trigger="all10",          # "all10": every working set >= 10 ; "total": sum of reps >= 10*n
)
MODES = {
    "Normal":   dict(R_comp=2, R_iso=1, m=1.0, r_floor_up=6, delta_min=0, plateau_w=3, scheduled=True),
    "Hardcore": dict(R_comp=1, R_iso=0, m=1.5, r_floor_up=8, delta_min=1, plateau_w=4, scheduled=False),
}
SCENARIOS = {
    "A": "Baseline",
    "B": "Poor RIR accuracy",
    "C": "Overreaching spike (week 20)",
    "D": "3-week break (weeks 26-28)",
    "E": "Bulk +4 kg then cut -4 kg",
}


def floor_to(x, d):
    return d * math.floor(x / d + 1e-9)


def wls_slope(x, y, w=None):
    x = np.asarray(x, float); y = np.asarray(y, float)
    w = np.ones_like(x) if w is None else np.asarray(w, float)
    sw = w.sum()
    xm = (w * x).sum() / sw; ym = (w * y).sum() / sw
    den = (w * (x - xm) ** 2).sum()
    if den <= 1e-12:
        return 0.0
    return float((w * (x - xm) * (y - ym)).sum() / den)


# ==========================================================================
# Synthetic lifter (ground truth; hidden from the algorithm)
# ==========================================================================
class Lifter:
    def __init__(self, rng, scen, start_fatigue=0.08):
        self.rng = rng
        self.scen = scen
        self.rir_sigma = 2.0 if scen == "B" else 1.0
        self.rir_bias = 0.40 if scen == "B" else 0.25
        self.G, self.Hc = 0.75 * start_fatigue, 0.25 * start_fatigue  # steady state: lifter already trains
        self.L = np.zeros(NEX)                       # local fatigue
        self.kappa = np.empty(NEX)                   # true reps-vs-load constant (Epley assumes 30)
        self.phi = rng.normal(0.025, 0.005, NEX).clip(0.01, 0.045)  # set-to-set fatigue
        self.C = np.empty(NEX); self.C0 = np.empty(NEX)
        self.side = np.ones(NEX)                     # weaker-side factor for U
        self.b_true = rng.uniform(2.2, 3.0)
        self.gamma = 0.0034
        self.bw_trend = BW0
        for i, e in enumerate(EX):
            cls, iso = e[3], e[7]
            self.kappa[i] = rng.normal(30 * (1.07 if iso else 1.0), 3.0)
            if cls == "U":
                self.side[i] = rng.uniform(0.92, 0.98)
            w0, r0 = e[8], e[9][0]
            rir_true = e[10] / (1 - self.rir_bias)  # logged start RIR carries the same rating bias
            perf_scale = 1.0 - self.G - self.Hc
            if cls == "T":
                q = w0 * (r0 / 60.0) ** (1 / self.b_true)
                self.C[i] = q / perf_scale
            elif cls == "B":
                tot = BW0 + w0
                self.C[i] = tot * (1 + (r0 + rir_true) / self.kappa[i]) / perf_scale
            else:
                self.C[i] = w0 * (1 + (r0 + rir_true) / self.kappa[i]) / perf_scale
        self.C0[:] = self.C
        self.Cmax = 1.30 * self.C0

    # ---- bodyweight -------------------------------------------------------
    def bw_true(self, day):
        wk = day / 7.0
        if self.scen == "E":
            return BW0 + (4.0 * wk / 26 if wk <= 26 else 4.0 - 4.0 * (wk - 26) / 26)
        return BW0 + 1.0 * wk / 52

    def bw_measure(self, day):
        return round(self.bw_true(day) + self.rng.normal(0, 0.5), 1)

    def chin_capacity(self, i, day):
        return self.C[i] + 0.5 * (self.bw_true(day) - BW0)

    # ---- daily dynamics -----------------------------------------------------
    def end_of_day(self):
        self.G *= math.exp(-1 / 6.0)
        self.Hc *= math.exp(-1 / 28.0)
        self.L *= math.exp(-1 / 4.0)

    def shock(self):  # scenario C
        self.G += 0.10
        self.Hc += 0.03

    def detrain_week(self):  # scenario D, per week off (after the first)
        self.C *= 0.996

    def fatigue(self, i):
        return min(0.6, self.L[i] + self.G + self.Hc)

    # ---- one set ------------------------------------------------------------
    def _perceived(self, true_rir, eps):
        return (1 - self.rir_bias) * true_rir + eps

    def rep_set(self, P, w, kap, target, Rstar, cap, deload):
        rtf = max(0, int(kap * (P / w - 1.0)))  # true reps to failure
        eps = self.rng.normal(0, self.rir_sigma)
        stopR = 3 if deload else Rstar
        # smallest r with round(perceived RIR) <= stopR
        s = math.ceil(rtf - (stopR + 0.5 - eps) / (1 - self.rir_bias))
        s = max(s, 1)
        if deload:
            r = min(s, rtf, 10)
        else:
            r = min(max(s, target), rtf, cap)
        r = max(r, 0)
        true_rir = rtf - r
        logged = 0 if true_rir == 0 else int(max(0, round(self._perceived(true_rir, eps))))
        return r, logged, true_rir

    def perform(self, i, day, loads, targets, Rstar, cap, deload, bw_day):
        """Return dict with reps / logged RIR per set (per side for U) or times for T."""
        e = EX[i]; cls = e[3]
        day_noise = self._day_noise
        P0 = (1 - self.fatigue(i)) * (1 + day_noise + self.rng.normal(0, 0.015))
        out = {"reps": [], "rir": [], "true_rir": []}
        stim = 0.0; fat_sets = []
        if cls == "T":
            Q = self.C[i] * P0
            ts = []
            for j, w in enumerate(loads):
                t = 60.0 * (Q / w) ** self.b_true * (1 - 0.08 * j)
                tlog = min(T_MAX, round(t))
                if deload:
                    tlog = min(tlog, round(0.7 * t))
                ts.append(tlog)
                to_fail = t <= T_MAX and not deload
                stim += (1.0 if to_fail else 0.7) * (0.5 if deload else 1.0)
                fat_sets.append(0 if to_fail else 3)
            out["times"] = ts
        else:
            sides = [1.0, self.side[i]] if cls == "U" else [1.0]
            reps_sides, rir_sides, trir_sides = [], [], []
            for sf in sides:
                rs, rl, tr = [], [], []
                for j, w in enumerate(loads):
                    if cls == "B":
                        cap_now = self.chin_capacity(i, day)
                        P = cap_now * sf * P0 * (1 - self.phi[i] * j)
                        wt = bw_day + w  # true total load
                    else:
                        P = self.C[i] * sf * P0 * (1 - self.phi[i] * j)
                        wt = w
                    tgt = targets[j] if targets is not None else 0
                    r, lg, t_r = self.rep_set(P, max(wt, 1.0), self.kappa[i], tgt, Rstar, cap, deload)
                    rs.append(r); rl.append(lg); tr.append(t_r)
                    cref = (self.chin_capacity(i, day) if cls == "B" else self.C[i]) * sf
                    q = min(1.0, max(0.3, (wt / cref - 0.5) / 0.3))
                    p = max(0.0, 1 - 0.08 * t_r - 0.12 * max(0, t_r - 3))
                    stim += p * q / len(sides)
                    if sf == 1.0:
                        fat_sets.append(t_r)
                reps_sides.append(rs); rir_sides.append(rl); trir_sides.append(tr)
            out["reps"], out["rir"], out["true_rir"] = reps_sides, rir_sides, trir_sides
        # drop sets: fatigue only
        fat_sets += [0] * (EX[i][11] if not deload else 0)
        # fatigue inflow
        for t_r in fat_sets:
            ex = max(0, 2 - t_r)
            self.G += 0.0003 * (1 + ex)
            self.Hc += 0.00006 * ex
            self.L[i] += 0.01 * (1 + 0.5 * ex)
        # adaptation
        eff = max(0.0, 1 - (self.G + self.Hc) / 0.25)
        h = max(0.0, (self.Cmax[i] - self.C[i]) / (self.Cmax[i] - self.C0[i]))
        self.C[i] *= 1 + self.gamma * stim * h * eff
        return out


# ==========================================================================
# Algorithm (sees only logged data)
# ==========================================================================
class ExState:
    __slots__ = ("i", "w", "loads", "targets", "Ehat", "hist_t", "hist_y", "hist_raw", "N",
                 "d", "last_reps", "miss_cnt", "bridge", "bridge_w", "bridge_s", "bridge_fail",
                 "bridge_start", "last_day", "slope", "pred", "gs_used", "last_change_wk",
                 "b_est", "tmin_cnt", "events")

    def __init__(self, i):
        self.i = i; self.N = 0; self.d = 1.0; self.miss_cnt = 0
        self.bridge = False; self.bridge_s = 0; self.bridge_fail = 0; self.bridge_start = None
        self.hist_t, self.hist_y, self.hist_raw = [], [], []
        self.slope = None; self.pred = None; self.gs_used = 0.0
        self.last_change_wk = -99; self.b_est = 2.0; self.tmin_cnt = 0
        self.events = []


class Algo:
    def __init__(self, mode, params):
        self.mode = MODES[mode]; self.modename = mode
        self.p = dict(DEFAULTS); self.p.update(params or {})
        self.st = [ExState(i) for i in range(NEX)]
        self.bw_log = {}
        self.rho_hist = []          # per-session readiness residuals (non-deload)
        self.deload_weeks = set()
        self.deload_log = []        # (week, kind)
        self.reset_log = []         # (week, i)
        self.inc_log = []           # (week, i, k)

    # ---- helpers ----------------------------------------------------------
    def Rstar(self, i):
        return self.mode["R_iso"] if EX[i][7] else self.mode["R_comp"]

    def bw_bar(self, day):
        vals = [self.bw_log[d] for d in range(day - 6, day + 1) if d in self.bw_log]
        if len(vals) >= 3:
            return sum(vals) / len(vals)
        past = [d for d in self.bw_log if d <= day]
        return self.bw_log[max(past)] if past else BW0

    def total_load(self, i, w, day):
        return self.bw_bar(day) + w if EX[i][3] == "B" else w

    def rhat(self, i, Eh, w_tot):
        return 30.0 * (Eh / w_tot - 1.0) - self.Rstar(i)

    # ---- progression rate (Sec. 8) ------------------------------------------
    def update_slope(self, s):
        if s.N >= 3:
            ages = s.hist_t[-1] - np.asarray(s.hist_t)
            wts = 2.0 ** (-ages / self.p["H"])
            s.slope = wls_slope(s.hist_t, s.hist_y, wts)
        else:
            s.slope = None

    def g_i(self, i):
        p = self.p
        def pooled(idxs):
            num = den = 0.0
            for j in idxs:
                sj = self.st[j]
                if sj.slope is not None:
                    num += sj.N * sj.slope; den += sj.N
            return (num / den, den) if den > 0 else (0.0, 0.0)
        gh, Ng = pooled(range(NEX))
        g_glob = (Ng * gh + p["k"] * p["g0"]) / (Ng + p["k"])
        grp = EX[i][5]
        gm_hat, Nm = pooled([j for j in range(NEX) if EX[j][5] == grp])
        g_m = (Nm * gm_hat + p["k"] * g_glob) / (Nm + p["k"])
        s = self.st[i]
        k = p["k_primary"] if EX[i][6] else p["k"]
        Ni = s.N if s.slope is not None else 0
        gi = ((Ni * s.slope if Ni else 0.0) + k * g_m) / (Ni + k)
        return gi

    def g_s(self, i):
        return min(max(self.g_i(i), 0.0), self.p["g_cap"]) / 1.0  # f_i = 1

    # ---- carry helpers (Sec. 10.3) ------------------------------------------
    def carry_series(self, s):
        """Recompute P and P_hat from raw history with current b."""
        a = self.p["alpha"]; Ph = None; ys = []
        for (wk, w, t1) in s.hist_raw:
            P = math.log(w) + math.log(max(t1, 1)) / s.b_est
            Ph = P if Ph is None else a * P + (1 - a) * Ph
            ys.append(Ph)
        return ys

    def fit_b(self, s):
        raw = s.hist_raw
        if self.p["fix_b_time"]:
            raw = [r for r in raw if r[2] < T_MAX]
        loads = {round(w, 2) for (_, w, _) in raw}
        if len(loads) < 3:
            return
        lw = np.log([w for (_, w, _) in raw]); lt = np.log([max(t, 1) for (_, _, t) in raw])
        if self.p["fix_b_time"]:
            X = np.column_stack([np.ones_like(lw), lw, [wk for (wk, _, _) in raw]])
            coef, *_ = np.linalg.lstsq(X, lt, rcond=None)
            b = -coef[1]
        else:
            b = -wls_slope(lw, lt)
        s.b_est = float(min(4.0, max(1.0, b)))

    # ---- initialisation from the last logged session ----------------------
    def init_from_log(self, day0):
        for i, e in enumerate(EX):
            s = self.st[i]; cls = e[3]
            s.w = float(e[8]); s.last_day = day0
            if cls == "T":
                s.hist_raw = [(day0 / 7.0, s.w, e[9][0])]
                s.hist_t = [day0 / 7.0]; s.hist_y = self.carry_series(s); s.N = 1
                s.Ehat = s.hist_y[-1]
                s.last_reps = list(e[9])
                self._prescribe_T(s, day0 / 7.0, list(e[9]))
            else:
                reps = list(e[9]); rir1 = e[10]
                wt = self.total_load(i, s.w, day0)
                E = wt * (1 + (reps[0] + rir1) / 30.0)
                s.Ehat = E; s.N = 1
                s.hist_t = [day0 / 7.0]; s.hist_y = [math.log(E)]
                s.last_reps = reps
                s.loads = [s.w] * e[2]
                self._prescribe_R(s, day0 / 7.0, reps)

    # ---- prescription, rep classes (Sec. 7) ----------------------------------
    def _set_pred(self, s):
        gs = self.g_s(s.i); s.gs_used = gs
        if EX[s.i][3] == "T" and not self.p["fix_carry_pred"]:
            s.pred = s.Ehat * (1 + gs)           # literal v1.0 (dimensional bug)
        elif EX[s.i][3] == "T":
            s.pred = s.Ehat + gs
        else:
            s.pred = s.Ehat * (1 + gs)
        return gs

    def _increase(self, s, wk, day):
        i = s.i; e = EX[i]; D = e[4]; n = e[2]
        wt = self.total_load(i, s.w, day)
        k = 1
        while self.rhat(i, s.Ehat, wt + (k + 1) * D) >= self.p["r_jump"] and k < 20:
            k += 1
        if self.rhat(i, s.Ehat, wt + k * D) < self.p["r_jump"]:
            k = 1
        w_new = s.w + k * D
        rh = self.rhat(i, s.Ehat, self.total_load(i, w_new, day))
        self.inc_log.append((wk, i, k))
        s.last_change_wk = wk; s.miss_cnt = 0
        if rh < 6:  # bridge
            s.bridge = True; s.bridge_w = w_new; s.bridge_s = 1; s.bridge_fail = 0
            s.bridge_start = wk
            s.loads = [w_new] + [s.w] * (n - 1)
            s.targets = [6] + [10] * (n - 1)
            return
        s.w = w_new; s.loads = [w_new] * n
        tau = math.floor(rh)
        tau = max(tau, self.mode["r_floor_up"]) if self.modename == "Hardcore" else tau
        tau = min(10, max(6, tau))
        s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]

    def _prescribe_R(self, s, wk, reps_min, day=None):
        i = s.i; e = EX[i]; n = e[2]
        day = day if day is not None else int(wk * 7)
        gs = self._set_pred(s)
        if s.bridge:
            at_new = reps_min[:s.bridge_s]
            if all(r >= 6 for r in at_new):
                s.bridge_s += 1; s.bridge_fail = 0
            else:
                s.bridge_fail += 1
                if s.bridge_fail >= 2:
                    s.bridge_s -= 1; s.bridge_fail = 0
            if s.bridge_s <= 0:
                s.bridge = False; s.loads = [s.w] * n
                s.events.append(("bridge_cancel", wk))
            elif s.bridge_s >= n:
                s.bridge = False; s.w = s.bridge_w; s.loads = [s.w] * n
                s.events.append(("bridge_done", wk, wk - s.bridge_start))
                # continue with rep progression at new load
            else:
                s.loads = [s.bridge_w] * s.bridge_s + [s.w] * (n - s.bridge_s)
                s.targets = [6] * s.bridge_s + [10] * (n - s.bridge_s)
                return
        # (A) trigger
        hit = (all(r >= 10 for r in reps_min) if self.p["trigger"] == "all10" else sum(reps_min) >= 10 * n)
        if len(reps_min) == n and hit and len(set(s.loads)) == 1:
            self._increase(s, wk, day)
            return
        # (B) rep progression
        wt = self.total_load(i, s.w, day)
        Es = s.Ehat * (1 + self.mode["m"] * gs)
        rneed = math.ceil(30.0 * (Es / wt - 1.0) - self.Rstar(i))
        dmin = self.mode["delta_min"]
        tg = []
        for j in range(n):
            lastj = reps_min[j] if j < len(reps_min) else reps_min[-1]
            tg.append(min(10, max(rneed - math.floor(s.d * j), lastj + dmin + self.p["floor_offset"])))
        s.loads = [s.w] * n; s.targets = tg
        # (C) miss rule
        if reps_min[0] < 6:
            s.miss_cnt += 1
            if s.miss_cnt >= 2:
                s.w = max(e[4], s.w - e[4]) if e[3] != "B" else s.w - e[4]
                rh = self.rhat(i, s.Ehat, self.total_load(i, s.w, day))
                tau = min(10, max(6, math.floor(rh)))
                s.loads = [s.w] * n; s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]
                s.miss_cnt = 0; s.last_change_wk = wk
                s.events.append(("miss_drop", wk))
        else:
            s.miss_cnt = 0

    def _prescribe_T(self, s, wk, times):
        e = EX[s.i]; n = e[2]
        gs = self._set_pred(s)
        s.loads = [s.w] * n
        if all(t >= T_MAX for t in times):
            w_new = s.w + e[4]
            t_new = 5 * math.floor(times[0] * (s.w / w_new) ** s.b_est / 5)
            s.w = w_new; s.loads = [w_new] * n
            s.targets = [min(T_MAX, max(T_MIN, t_new))] * n
            self.inc_log.append((wk, s.i, 1)); s.last_change_wk = wk
            s.tmin_cnt = 0
            return
        tn = min(T_MAX, 5 * math.ceil(times[0] * (1 + s.b_est * self.mode["m"] * gs) / 5))
        s.targets = [tn] * n
        if min(times) < T_MIN:
            s.tmin_cnt += 1
            if s.tmin_cnt >= 2:
                s.w = max(e[4], s.w - e[4]); s.loads = [s.w] * n; s.tmin_cnt = 0
                s.last_change_wk = wk
        else:
            s.tmin_cnt = 0

    # ---- session handling ----------------------------------------------------
    def plan(self, i, day, deload):
        """Return (loads, targets, Rstar, cap) for today's session."""
        s = self.st[i]; e = EX[i]; n = e[2]
        wk = day / 7.0
        # return after a break
        if day - s.last_day > self.p["break_days"] and not deload:
            if e[3] == "B":
                tot = self.total_load(i, s.w, day)
                s.w = floor_to(0.9 * tot - self.bw_bar(day), e[4])
            else:
                s.w = max(e[4], floor_to(0.9 * s.w, e[4]))
            s.bridge = False; s.loads = [s.w] * n
            if e[3] == "T":
                s.targets = [T_MIN] * n
            else:
                rh = self.rhat(i, s.Ehat, self.total_load(i, s.w, day))
                tau = min(10, max(6, math.floor(rh)))
                s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]
            s.events.append(("break_return", wk)); s.last_change_wk = wk
            self._set_pred(s)
        if deload:
            nd = math.ceil(2 * n / 3)
            loads = [max(e[4], floor_to(0.9 * w, e[4])) if e[3] != "B" else
                     floor_to(0.9 * self.total_load(i, w, day) - self.bw_bar(day), e[4])
                     for w in s.loads[:nd]]
            return loads, None, self.Rstar(i), 10
        return list(s.loads), list(s.targets), self.Rstar(i), self.p["rep_cap"]

    def log_session(self, i, day, loads, out, deload):
        """Process a logged session; returns readiness residual (or None)."""
        s = self.st[i]; e = EX[i]; cls = e[3]; n = e[2]; wk = day / 7.0
        s.last_day = day
        if deload:
            return None
        a = self.p["alpha"]
        rho = None
        if cls == "T":
            times = out["times"]
            s.hist_raw.append((wk, loads[0], times[0]))
            self.fit_b(s)
            ys = self.carry_series(s)
            P_obs = math.log(loads[0]) + math.log(max(times[0], 1)) / s.b_est
            if s.pred is not None:
                rho = P_obs - s.pred
            s.Ehat = ys[-1]; s.hist_t.append(wk); s.hist_y = ys; s.N += 1
            self.update_slope(s)
            s.last_reps = times
            self._prescribe_T(s, wk, times)
        else:
            reps_sides, rir_sides = out["reps"], out["rir"]
            Es = []
            for rs, rl in zip(reps_sides, rir_sides):
                wt = self.total_load(i, loads[0], day)
                Es.append(wt * (1 + (rs[0] + rl[0]) / 30.0))
            E = min(Es)
            if s.pred is not None:
                rho = math.log(E / s.pred)
            s.Ehat = a * E + (1 - a) * s.Ehat
            s.hist_t.append(wk); s.hist_y.append(math.log(s.Ehat)); s.N += 1
            self.update_slope(s)
            reps_min = [min(col) for col in zip(*reps_sides)]
            if len(set(loads)) == 1 and len(reps_min) > 1:
                drop = sum(reps_min[j] - reps_min[j + 1] for j in range(len(reps_min) - 1)) / (len(reps_min) - 1)
                s.d = a * max(0.0, drop) + (1 - a) * s.d
            s.last_reps = reps_min
            self._prescribe_R(s, wk, reps_min, day)
        # local reset check (Sec. 9.2)
        self._check_plateau(s, wk, day)
        return rho

    def _check_plateau(self, s, wk, day):
        W = self.p["plateau_w"] or self.mode["plateau_w"]
        if self.p["fix_reset_cooldown"] and wk - s.last_change_wk < W + 1e-6:
            return
        pts = [(t, y) for t, y in zip(s.hist_t, s.hist_y) if t > wk - W - 1e-6]
        need = 3 + self.p["plateau_min_pts"]
        if len(pts) < need:
            return
        sl = wls_slope([t for t, _ in pts], [y for _, y in pts])
        if sl <= self.p["plateau_thr"] and not self.global_due:
            e = EX[s.i]; n = e[2]
            if e[3] == "B":
                tot = self.total_load(s.i, s.w, day)
                s.w = floor_to(0.9 * tot - self.bw_bar(day), e[4])
            else:
                s.w = max(e[4], floor_to(0.9 * s.w, e[4]))
            s.bridge = False; s.loads = [s.w] * n
            if e[3] == "T":
                s.targets = [T_MIN] * n
            else:
                rh = self.rhat(s.i, s.Ehat, self.total_load(s.i, s.w, day))
                tau = min(10, max(6, math.floor(rh)))
                s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]
            s.last_change_wk = wk
            self.reset_log.append((wk, s.i))

    global_due = False


# ==========================================================================
# Simulation driver
# ==========================================================================
def run(scen="A", mode="Normal", params=None, seed=0, weeks=52, trace_ids=()):
    rng = np.random.default_rng(seed)
    L = Lifter(rng, scen, 0.08 if mode == "Normal" else 0.11)
    A = Algo(mode, params)
    day0 = -1
    for d in range(-7, 0):
        A.bw_log[d] = L.bw_measure(d)
    A.init_from_log(day0 - 6)  # last logged sessions ~1 week ago
    for i in range(NEX):
        A.st[i].last_day = EX[i][1] - 7
    p = A.p
    stats = dict(sets=0, missed=0, sessions=0)
    trace = {i: [] for i in trace_ids}
    rho_window = []
    rho_log = []
    rel_loads = []
    deload_next = False
    deload_week = None
    fat_hist = []
    false_deloads = 0; trig_deloads = 0; sched_deloads = 0
    C_hist = {i: [] for i in range(NEX)}   # (week, C) for plateau truth
    g_err = []
    for d in range(weeks * 7):
        wk_idx = d // 7; dow = d % 7
        if dow == 0:
            # start of week: decide deload
            is_deload = False
            if deload_next:
                is_deload = True; deload_next = False
            elif MODES[mode]["scheduled"] and wk_idx > 0 and (wk_idx + 1) % p["sched_every"] == 0:
                is_deload = True; sched_deloads += 1
                A.deload_log.append((wk_idx, "scheduled"))
            deload_week = is_deload
            if is_deload and p["fix_rho_reset"]:
                rho_window = []
                A.global_due = False
        if not (np.random.default_rng(seed * 100003 + d).random() < 0.1):
            A.bw_log[d] = L.bw_measure(d)
        L._day_noise = rng.normal(0, 0.03)
        if scen == "C" and d == 20 * 7:
            L.shock()
        off = scen == "D" and 26 * 7 <= d < 29 * 7
        if off and dow == 0 and d > 26 * 7:
            L.detrain_week()
        fat_hist.append(L.G + L.Hc)
        if dow < 5 and not off:
            day_rhos = []
            for i in range(NEX):
                if EX[i][1] != dow:
                    continue
                loads, targets, Rs, cap = A.plan(i, d, deload_week)
                bw_day = L.bw_true(d)
                out = L.perform(i, d, loads, targets, Rs, cap, deload_week, bw_day)
                if not deload_week:
                    stats["sessions"] += 1
                    if EX[i][3] == "T":
                        for t, tg in zip(out["times"], targets):
                            stats["sets"] += 1; stats["missed"] += t < tg
                    else:
                        for side in out["reps"]:
                            for r, tg in zip(side, targets):
                                stats["sets"] += 1; stats["missed"] += r < tg
                s = A.st[i]
                rho = A.log_session(i, d, loads, out, deload_week)
                if rho is not None:
                    day_rhos.append(rho)
                cap_true = L.chin_capacity(i, d) if EX[i][3] == "B" else L.C[i]
                C_hist[i].append((d / 7.0, cap_true))
                if not deload_week and EX[i][3] in "RU":
                    rel_loads.append(loads[0] / cap_true)
                if i in trace:
                    trace[i].append(dict(week=d / 7.0, load=loads[0], loads=list(loads),
                                         C=cap_true, Ehat=s.Ehat, deload=deload_week,
                                         out={k: v for k, v in out.items()},
                                         targets=targets, b_est=s.b_est, bw=A.bw_bar(d)))
                if not deload_week and s.slope is not None and len(C_hist[i]) >= 7 and EX[i][3] != "T":
                    c = C_hist[i]
                    true_g = math.log(c[-1][1] / c[-7][1]) / (c[-1][0] - c[-7][0])
                    g_err.append(abs(A.g_i(i) - true_g))
            if day_rhos and not deload_week:
                rho_window.append(float(np.mean(day_rhos)))
                rho_log.append((d / 7.0, rho_window[-1], float(np.mean(rho_window[-p["rho_n"]:])), L.G + L.Hc))
                rw = rho_window[-p["rho_n"]:]
                A.global_due = len(rw) >= p["rho_n"] and np.mean(rw) < p["rho_thr"]
                if A.global_due and not deload_next:
                    deload_next = True; trig_deloads += 1
                    A.deload_log.append((wk_idx + 1, "global"))
                    med = float(np.median(fat_hist)) if fat_hist else 0
                    if (L.G + L.Hc) <= med * 1.25:
                        false_deloads += 1
            elif deload_week:
                A.global_due = False
        L.end_of_day()
    # ---- metrics -------------------------------------------------------------
    gains = []; prim = []
    for i in range(NEX):
        g = L.C[i] / L.C0[i] - 1
        gains.append(g)
        if EX[i][6]:
            prim.append(g)
    false_resets = 0
    for (wk, i) in A.reset_log:
        Wp = A.p["plateau_w"] or MODES[mode]["plateau_w"]
        c = [v for (t, v) in C_hist[i] if wk - Wp - 0.01 <= t <= wk + 0.01]
        if len(c) >= 2 and c[-1] / c[0] - 1 > 0.005:
            false_resets += 1
    track = []
    for i in range(NEX):
        if EX[i][3] == "T":
            continue
        s = A.st[i]
        cap_true = L.chin_capacity(i, weeks * 7) if EX[i][3] == "B" else L.C[i]
        track.append(abs(math.log(s.Ehat / cap_true)))
    bridges = [ev[2] for s in A.st for ev in s.events if ev[0] == "bridge_done"]
    carry = A.st[[i for i in range(NEX) if EX[i][3] == "T"][0]]
    res = dict(
        gain=float(np.mean(gains)), gain_primary=float(np.mean(prim)),
        gain_press=float(gains[0]), gain_squat=float(gains[17]),
        miss_rate=stats["missed"] / max(1, stats["sets"]),
        increases=len(A.inc_log) / NEX,
        resets=len(A.reset_log) / NEX, false_resets=false_resets / max(1, len(A.reset_log)),
        resets_total=len(A.reset_log),
        global_deloads=trig_deloads, false_deloads=false_deloads, sched_deloads=sched_deloads,
        track_err=float(np.median(track)), g_err=float(np.median(g_err)) if g_err else float("nan"),
        bridge_len=float(np.mean(bridges)) if bridges else float("nan"), n_bridges=len(bridges),
        b_err=abs(carry.b_est - L.b_true), b_true=L.b_true, b_est=carry.b_est,
        mean_fatigue=float(np.mean(fat_hist)),
        rel_load=float(np.mean(rel_loads)),
        collapse=sum(1 for i in range(NEX) if EX[i][3] in "RU" and A.st[i].w < 0.5 * EX[i][8]),
        load_change=float(np.mean([A.st[i].w / EX[i][8] - 1 for i in range(NEX) if EX[i][3] in "RU"])),
    )
    if trace_ids:
        res["trace"] = trace
        res["deload_log"] = A.deload_log
        res["reset_log"] = A.reset_log
        res["rho_log"] = rho_log
    return res


if __name__ == "__main__":
    import time
    for mode in MODES:
        t0 = time.time()
        r = run("A", mode, seed=1)
        print(mode, f"{time.time()-t0:.2f}s", {k: (round(v, 4) if isinstance(v, float) else v) for k, v in r.items()})
