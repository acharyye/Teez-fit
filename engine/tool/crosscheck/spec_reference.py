"""Python reference of the app's algorithm, built on reference/sim.py.

SpecAlgo is sim.Algo (parameters V11 + trigger="total", i.e. spec v1.2) with
the adaptations the app's spec makes. With no options it reproduces v1.2:

* Unilateral trigger on each side's total (spec 01 §10.1).
* Per-exercise calibration on the exercise's own training day.
* v1.2.2 break rule: see SpecAlgo.plan.
* Options for v1.2.1: per-exercise rep range (target ceiling, trigger reps
  per set, execution cap) and a carry time floor of T_min below the trigger.
"""
import math

import numpy as np
import sim
from sim import EX, MODES, NEX, T_MAX, T_MIN, floor_to

# Decision #22 (v1.2.1): the two light cable lifts use 1.25 kg add-on plates.
SMALL_STEP = ("Cable lateral raise", "Rear delt cable fly")
for _i, _e in enumerate(EX):
    if _e[0] in SMALL_STEP:
        EX[_i] = _e[:4] + (1.25,) + _e[5:]

# v1.2.2 (decision #53): return after a break only after a real break.
BREAK_DAYS_EXERCISE = 28

V11_FIXES = dict(fix_rho_reset=True, fix_reset_cooldown=True, fix_carry_pred=True, fix_b_time=True)
V12 = {
    "Normal": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.01, floor_offset=-1, rho_thr=-0.05,
                   sched_every=999, trigger="total"),
    "Hardcore": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.01, floor_offset=0, rho_thr=-0.03,
                     trigger="total"),
}


class SpecAlgo(sim.Algo):
    def __init__(self, mode, params, rep_ranges=None, carry_floor=False):
        super().__init__(mode, params)
        self.rep_ranges = rep_ranges or {}  # {exercise index: (target max, rep cap)}
        self.carry_floor = carry_floor
        self._sides = None
        self.session_days = set()  # days with a session (v1.2.2 break rule)

    def longest_idle(self, frm, to):
        """Longest stretch without a session between frm and to (v1.2.2)."""
        days = sorted(d for d in self.session_days if frm < d < to)
        edges = [frm] + days + [to]
        return max(b - a for a, b in zip(edges, edges[1:]))

    def rmax(self, i):
        return self.rep_ranges[i][0] if i in self.rep_ranges else 10

    def cap(self, i):
        return self.rep_ranges[i][1] if i in self.rep_ranges else self.p["rep_cap"]

    def _tau(self, i, rh):
        return min(self.rmax(i), max(6, math.floor(rh)))

    def log_session(self, i, day, loads, out, deload):
        self.session_days.add(day)
        self._sides = out.get("reps") if EX[i][3] == "U" else None
        try:
            return super().log_session(i, day, loads, out, deload)
        finally:
            self._sides = None

    def init_one(self, i, day):
        e = EX[i]; s = self.st[i]
        s.w = float(e[8]); s.last_day = day
        self.session_days.add(day)
        if e[3] == "T":
            s.hist_raw = [(day / 7.0, s.w, e[9][0])]
            s.hist_t = [day / 7.0]; s.hist_y = self.carry_series(s); s.N = 1
            s.Ehat = s.hist_y[-1]; s.last_reps = list(e[9])
            self._prescribe_T(s, day / 7.0, list(e[9]))
        else:
            reps = list(e[9])
            E = self.total_load(i, s.w, day) * (1 + (reps[0] + e[10]) / 30.0)
            s.Ehat = E; s.N = 1
            s.hist_t = [day / 7.0]; s.hist_y = [math.log(E)]
            s.last_reps = reps; s.loads = [s.w] * e[2]
            self._prescribe_R(s, day / 7.0, reps, day)

    # ---- sim.Algo methods, with 10 → rmax(i) and rep_cap → cap(i) ----------

    def plan(self, i, day, deload):
        s = self.st[i]; e = EX[i]; n = e[2]; wk = day / 7.0
        # v1.2.2: a stretch of > 14 days without any session since the
        # exercise was last done, or the exercise not done for > 28 days.
        if (self.longest_idle(s.last_day, day) > self.p["break_days"]
                or day - s.last_day > BREAK_DAYS_EXERCISE) and not deload:
            if e[3] == "B":
                s.w = floor_to(0.9 * self.total_load(i, s.w, day) - self.bw_bar(day), e[4])
            else:
                s.w = max(e[4], floor_to(0.9 * s.w, e[4]))
            s.bridge = False; s.loads = [s.w] * n
            if e[3] == "T":
                s.targets = [T_MIN] * n
            else:
                tau = self._tau(i, self.rhat(i, s.Ehat, self.total_load(i, s.w, day)))
                s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]
            s.events.append(("break_return", wk)); s.last_change_wk = wk
            self._set_pred(s)
        if deload:
            nd = math.ceil(2 * n / 3)
            loads = [max(e[4], floor_to(0.9 * w, e[4])) if e[3] != "B" else
                     floor_to(0.9 * self.total_load(i, w, day) - self.bw_bar(day), e[4])
                     for w in s.loads[:nd]]
            return loads, None, self.Rstar(i), 10
        return list(s.loads), list(s.targets), self.Rstar(i), self.cap(i)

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
        if rh < 6:
            s.bridge = True; s.bridge_w = w_new; s.bridge_s = 1; s.bridge_fail = 0
            s.bridge_start = wk
            s.loads = [w_new] + [s.w] * (n - 1)
            s.targets = [6] + [self.rmax(i)] * (n - 1)
            return
        s.w = w_new; s.loads = [w_new] * n
        tau = math.floor(rh)
        tau = max(tau, self.mode["r_floor_up"]) if self.modename == "Hardcore" else tau
        tau = min(self.rmax(i), max(6, tau))
        s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]

    def _prescribe_R(self, s, wk, reps_min, day=None):
        i = s.i; e = EX[i]; n = e[2]; R = self.rmax(i)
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
            else:
                s.loads = [s.bridge_w] * s.bridge_s + [s.w] * (n - s.bridge_s)
                s.targets = [6] * s.bridge_s + [R] * (n - s.bridge_s)
                return
        if self.p["trigger"] == "all10":
            hit = all(r >= R for r in reps_min)
        elif self._sides is not None:
            hit = all(sum(side) >= R * n for side in self._sides)
        else:
            hit = sum(reps_min) >= R * n
        if len(reps_min) == n and hit and len(set(s.loads)) == 1:
            self._increase(s, wk, day)
            return
        wt = self.total_load(i, s.w, day)
        Es = s.Ehat * (1 + self.mode["m"] * gs)
        rneed = math.ceil(30.0 * (Es / wt - 1.0) - self.Rstar(i))
        dmin = self.mode["delta_min"]
        tg = []
        for j in range(n):
            lastj = reps_min[j] if j < len(reps_min) else reps_min[-1]
            tg.append(max(1, min(R, max(rneed - math.floor(s.d * j), lastj + dmin + self.p["floor_offset"]))))
        s.loads = [s.w] * n; s.targets = tg
        if reps_min[0] < 6:
            s.miss_cnt += 1
            if s.miss_cnt >= 2:
                s.w = max(e[4], s.w - e[4]) if e[3] != "B" else s.w - e[4]
                tau = self._tau(i, self.rhat(i, s.Ehat, self.total_load(i, s.w, day)))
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
        if self.carry_floor:
            tn = max(T_MIN, tn)
        s.targets = [tn] * n
        if min(times) < T_MIN:
            s.tmin_cnt += 1
            if s.tmin_cnt >= 2:
                s.w = max(e[4], s.w - e[4]); s.loads = [s.w] * n; s.tmin_cnt = 0
                s.last_change_wk = wk
        else:
            s.tmin_cnt = 0

    def _check_plateau(self, s, wk, day):
        W = self.p["plateau_w"] or self.mode["plateau_w"]
        if self.p["fix_reset_cooldown"] and wk - s.last_change_wk < W + 1e-6:
            return
        pts = [(t, y) for t, y in zip(s.hist_t, s.hist_y) if t > wk - W - 1e-6]
        if len(pts) < 3 + self.p["plateau_min_pts"]:
            return
        sl = sim.wls_slope([t for t, _ in pts], [y for _, y in pts])
        if sl <= self.p["plateau_thr"] and not self.global_due:
            e = EX[s.i]; n = e[2]
            if e[3] == "B":
                s.w = floor_to(0.9 * self.total_load(s.i, s.w, day) - self.bw_bar(day), e[4])
            else:
                s.w = max(e[4], floor_to(0.9 * s.w, e[4]))
            s.bridge = False; s.loads = [s.w] * n
            if e[3] == "T":
                s.targets = [T_MIN] * n
            else:
                tau = self._tau(s.i, self.rhat(s.i, s.Ehat, self.total_load(s.i, s.w, day)))
                s.targets = [max(1, tau - math.floor(s.d * j)) for j in range(n)]
            s.last_change_wk = wk
            self.reset_log.append((wk, s.i))


def _after(A, i, rho):
    s = A.st[i]
    return dict(ehat=s.Ehat, w=s.w, d=s.d, rho=rho, gs=s.gs_used, b=s.b_est,
                loads=list(map(float, s.loads)), targets=[int(t) for t in s.targets],
                bridge=bool(s.bridge))


def run_traced(scen, mode, seed, weeks=52, rep_ranges=None, carry_floor=False):
    """sim.run()'s driver loop, recording every input and output.

    Returns (trace, lifter, algo)."""
    rng = np.random.default_rng(seed)
    L = sim.Lifter(rng, scen, 0.08 if mode == "Normal" else 0.11)
    A = SpecAlgo(mode, V12[mode], rep_ranges, carry_floor)
    p = A.p
    for d in range(-7, 0):
        A.bw_log[d] = L.bw_measure(d)
    sessions = []
    for dow in range(5):  # calibration sessions, one per training day
        day = dow - 7
        exs = []
        for i in range(NEX):
            if EX[i][1] != dow:
                continue
            e = EX[i]
            A.init_one(i, day)
            rec = dict(i=i, loads=[float(e[8])] * e[2])
            if e[3] == "T":
                rec["times"] = list(e[9])
            else:
                nsides = 2 if e[3] == "U" else 1
                rec["reps"] = [list(e[9])] * nsides
                rec["rir"] = [[e[10]] * e[2]] * nsides
            rec["after"] = _after(A, i, None)
            exs.append(rec)
        sessions.append(dict(day=day, deload=False, exercises=exs))

    rho_window = []
    deload_next = False
    deload_week = False
    for d in range(weeks * 7):
        wk_idx = d // 7; dow = d % 7
        if dow == 0:
            is_deload = False
            if deload_next:
                is_deload = True; deload_next = False
            elif MODES[mode]["scheduled"] and wk_idx > 0 and (wk_idx + 1) % p["sched_every"] == 0:
                is_deload = True
            deload_week = is_deload
            if is_deload:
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
        if dow < 5 and not off:
            day_rhos = []
            exs = []
            for i in range(NEX):
                if EX[i][1] != dow:
                    continue
                loads, targets, Rs, cap = A.plan(i, d, deload_week)
                rec = dict(i=i, plan=dict(loads=list(map(float, loads)),
                                          targets=None if targets is None else [int(t) for t in targets]))
                out = L.perform(i, d, loads, targets, Rs, cap, deload_week, L.bw_true(d))
                rho = A.log_session(i, d, loads, out, deload_week)
                if rho is not None:
                    day_rhos.append(rho)
                rec["loads"] = list(map(float, loads))
                if EX[i][3] == "T":
                    rec["times"] = [int(t) for t in out["times"]]
                else:
                    rec["reps"] = [[int(r) for r in side] for side in out["reps"]]
                    rec["rir"] = [[int(r) for r in side] for side in out["rir"]]
                if not deload_week:
                    rec["after"] = _after(A, i, rho)
                exs.append(rec)
            sessions.append(dict(day=d, deload=bool(deload_week), exercises=exs))
            if day_rhos and not deload_week:
                rho_window.append(float(np.mean(day_rhos)))
                rw = rho_window[-p["rho_n"]:]
                A.global_due = bool(len(rw) >= p["rho_n"] and np.mean(rw) < p["rho_thr"])
                if A.global_due and not deload_next:
                    deload_next = True
                    A.deload_log.append((wk_idx + 1, "global"))
            elif deload_week:
                A.global_due = False
        L.end_of_day()
    trace = dict(
        scenario=scen, mode=mode, seed=seed, weeks=weeks,
        bodyweights=sorted([[int(k), float(v)] for k, v in A.bw_log.items()]),
        sessions=sessions,
        deload_weeks=[int(w) for (w, kind) in A.deload_log if kind == "global"],
    )
    return trace, L, A
