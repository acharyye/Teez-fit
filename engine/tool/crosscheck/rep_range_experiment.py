"""Simulation behind decision #22 (the stalled light cable lifts).

Note: spec_reference.py now applies the 1.25 kg step (the decision); the
results in 00_decisions_and_index were produced with 2.5 kg before it.

Usage (from the repo root):
    .venv/bin/python -I engine/tool/crosscheck/rep_range_experiment.py reference [small-step]
"""
import os
import sys
from multiprocessing import Pool

sys.path.insert(0, os.path.abspath(sys.argv[1]))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import spec_reference as R  # noqa: E402
from sim import EX, NEX  # noqa: E402

CABLE = [i for i, e in enumerate(EX) if e[0] in ("Cable lateral raise", "Rear delt cable fly")]
# Other lifts whose next increment is a large relative jump (bridge-prone).
LIGHT = [i for i, e in enumerate(EX) if e[3] in "RU" and e[4] / e[8] >= 0.12]
VARIANTS = [
    ("current 10 / cap 12", {}),
    ("12 / cap 15", {i: (12, 15) for i in CABLE}),
    ("15 / cap 15", {i: (15, 15) for i in CABLE}),
    ("15 / cap 20", {i: (15, 20) for i in CABLE}),
    ("20 / cap 20", {i: (20, 20) for i in CABLE}),
    ("20 / cap 25", {i: (20, 25) for i in CABLE}),
    ("15 / cap 20, all light lifts", {i: (15, 20) for i in LIGHT}),
]
SCENS = ("A", "C", "D", "E")
SEEDS = range(10)


def one(args):
    name, ranges, scen, seed, mode = args
    trace, L, A = R.run_traced(scen, mode, seed, 52, ranges, carry_floor=True)
    res = {}
    for group, idx in (("cable", CABLE), ("light", LIGHT)):
        sets = miss = 0
        for s in trace["sessions"]:
            if s["deload"]:
                continue
            for x in s["exercises"]:
                if x["i"] in idx and "plan" in x and x["plan"]["targets"]:
                    for side in x["reps"]:
                        for r, t in zip(side, x["plan"]["targets"]):
                            sets += 1; miss += r < t
        ev = [e[0] for i in idx for e in A.st[i].events]
        res[group] = dict(
            gain=float(np.mean([L.C[i] / L.C0[i] - 1 for i in idx])),
            done=ev.count("bridge_done"), cancel=ev.count("bridge_cancel"),
            miss=miss / max(1, sets),
            load=float(np.mean([A.st[i].w / EX[i][8] - 1 for i in idx])),
        )
    res["all_gain"] = float(np.mean([L.C[i] / L.C0[i] - 1 for i in range(NEX)]))
    return name, res


def variants_main():
    for mode in ("Normal", "Hardcore"):
        jobs = [(n, rr, sc, sd, mode) for n, rr in VARIANTS for sc in SCENS for sd in SEEDS]
        with Pool(3) as pool:
            rows = pool.map(one, jobs)
        print(f"\n{mode}: {len(SCENS)} scenarios x {len(SEEDS)} seeds per variant")
        print(f"{'variant':30s} {'cable gain':>10s} {'bridges done/cancel':>20s} {'cable miss':>10s} "
              f"{'cable load':>10s} {'light gain':>10s} {'light d/c':>10s} {'all gain':>9s}")
        for name, _ in VARIANTS:
            rs = [r for n, r in rows if n == name]
            c = {k: np.mean([r["cable"][k] for r in rs]) for k in ("gain", "miss", "load")}
            cd = sum(r["cable"]["done"] for r in rs); cc = sum(r["cable"]["cancel"] for r in rs)
            lg = np.mean([r["light"]["gain"] for r in rs])
            ld = sum(r["light"]["done"] for r in rs); lc = sum(r["light"]["cancel"] for r in rs)
            ag = np.mean([r["all_gain"] for r in rs]); se = np.std([r["all_gain"] for r in rs]) / np.sqrt(len(rs))
            print(f"{name:30s} {c['gain']*100:9.1f}% {cd:>9d} / {cc:<8d} {c['miss']*100:9.1f}% "
                  f"{c['load']*100:+9.1f}% {lg*100:9.1f}% {ld:>4d}/{lc:<4d} {ag*100:6.2f}±{se*100:.2f}%",
                  flush=True)


# ---- Variant: 1.25 kg increments (add-on plates) for the two cable lifts ----
def one_small_step(args):
    import sim
    for i in CABLE:
        e = list(sim.EX[i]); e[4] = 1.25; sim.EX[i] = tuple(e)
    R.EX[:] = sim.EX
    name, res = one(args)
    return "1.25 kg step, 10 / cap 12", res


def small_step_main():
    for mode in ("Normal", "Hardcore"):
        jobs = [("x", {}, sc, sd, mode) for sc in SCENS for sd in SEEDS]
        with Pool(3) as pool:
            rs = [r for _, r in pool.map(one_small_step, jobs)]
        c = {k: np.mean([r["cable"][k] for r in rs]) for k in ("gain", "miss", "load")}
        cd = sum(r["cable"]["done"] for r in rs); cc = sum(r["cable"]["cancel"] for r in rs)
        ag = np.mean([r["all_gain"] for r in rs])
        print(f"{mode:8s} 1.25 kg step: cable gain {c['gain']*100:.1f}%  bridges {cd}/{cc}  "
              f"miss {c['miss']*100:.1f}%  load {c['load']*100:+.1f}%  all gain {ag*100:.2f}%", flush=True)


if __name__ == "__main__":
    small_step_main() if sys.argv[2:] == ["small-step"] else variants_main()
