"""Experiment runner for sim.py: Monte Carlo aggregation, fix ablation, parameter sweep."""
import json
import sys
from multiprocessing import Pool

import numpy as np

import sim

KEYS = ["gain", "gain_primary", "gain_press", "gain_squat", "miss_rate", "increases", "resets",
        "false_resets", "global_deloads", "false_deloads", "sched_deloads", "track_err", "g_err",
        "bridge_len", "b_err", "mean_fatigue", "collapse", "load_change", "rel_load"]


def _one(args):
    scen, mode, params, seed = args
    r = sim.run(scen, mode, params, seed)
    return {k: r[k] for k in KEYS}


def evaluate(scen, mode, params, seeds, pool):
    rows = pool.map(_one, [(scen, mode, params, s) for s in seeds])
    agg = {}
    for k in KEYS:
        v = np.array([r[k] for r in rows], float)
        agg[k] = float(np.nanmean(v))
        agg[k + "_sd"] = float(np.nanstd(v))
    return agg


V10 = {}
V11_FIXES = dict(fix_rho_reset=True, fix_reset_cooldown=True, fix_carry_pred=True, fix_b_time=True)

if __name__ == "__main__":
    what = sys.argv[1]
    out = {}
    with Pool(2) as pool:
        if what == "ablation":
            seeds = range(60)
            steps = [
                ("v1.0 literal", {}),
                ("+ readiness reset", dict(fix_rho_reset=True)),
                ("+ reset cooldown", dict(fix_rho_reset=True, fix_reset_cooldown=True)),
                ("+ carry fixes", V11_FIXES),
            ]
            for W in (4, 6, 8):
                steps.append((f"+ plateau window {W} wk", dict(V11_FIXES, plateau_w=W)))
            for thr in (-0.0025, -0.005):
                steps.append((f"+ window 6 wk, slope <= {thr*100:.2f}%/wk", dict(V11_FIXES, plateau_w=6, plateau_thr=thr)))
            for mode in ("Normal", "Hardcore"):
                for name, prm in steps:
                    out[f"{mode}|{name}"] = evaluate("A", mode, prm, seeds, pool)
                    a = out[f"{mode}|{name}"]
                    print(f"{mode:8s} {name:38s} gain {a['gain']*100:5.1f}%  miss {a['miss_rate']*100:4.1f}%  "
                          f"resets/ex {a['resets']:5.2f} (false {a['false_resets']*100:3.0f}%)  "
                          f"gDL {a['global_deloads']:4.1f} (false {a['false_deloads']:3.1f})  sDL {a['sched_deloads']:3.1f}  "
                          f"b_err {a['b_err']:.2f}", flush=True)
        json.dump(out, open(f"results_{what}.json", "w"), indent=1)


# ---------------------------------------------------------------------------
# Parameter sweep (one-at-a-time around the v1.1 base, paired seeds)
# ---------------------------------------------------------------------------
BASE = {
    "Normal": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.005, floor_offset=-1),
    "Hardcore": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.005, floor_offset=0),
}
SWEEP = [
    ("alpha", [0.25, 0.55]),
    ("H", [4.0, 9.0]),
    ("k", [3.0, 12.0]),
    ("g0", [0.003, 0.008]),
    ("g_cap", [0.010, 0.025]),
    ("rho_thr", [-0.04, -0.05, -0.07]),
    ("sched_every", [10, 999]),
    ("plateau", [(8, -0.01), (99, -9)]),
]
SWEEP_SCEN = ("A", "C", "D", "E")


def per_seed(mode, params, seeds, pool):
    args = [(sc, mode, params, s) for sc in SWEEP_SCEN for s in seeds]
    rows = pool.map(_one, args)
    return rows


def summarize(rows):
    g = np.array([r["gain"] for r in rows]); m = np.array([r["miss_rate"] for r in rows])
    dl = np.array([r["global_deloads"] + r["sched_deloads"] for r in rows])
    fd = np.array([r["false_deloads"] for r in rows])
    return g, m, dl, fd


def apply(base, name, val):
    p = dict(base)
    if name == "k":
        p["k"] = val; p["k_primary"] = val / 2
    elif name == "plateau":
        p["plateau_w"], p["plateau_thr"] = val
    else:
        p[name] = val
    return p


def sweep(mode, seeds, pool):
    base = BASE[mode]
    g0_, m0_, dl0_, fd0_ = summarize(per_seed(mode, base, seeds, pool))
    res = {"base": dict(gain=g0_.mean(), miss=m0_.mean(), deload=dl0_.mean(), false_dl=fd0_.mean())}
    print(f"{mode} base: gain {g0_.mean()*100:.2f}%  miss {m0_.mean()*100:.1f}%  deload wks {dl0_.mean():.1f}", flush=True)
    for name, vals in SWEEP:
        if name == "sched_every" and mode == "Hardcore":
            continue
        for v in vals:
            g, m, dl, fd = summarize(per_seed(mode, apply(base, name, v), seeds, pool))
            diff = g - g0_
            se = diff.std(ddof=1) / np.sqrt(len(diff))
            key = f"{name}={v}"
            res[key] = dict(gain=g.mean(), dgain=diff.mean(), se=se, miss=m.mean(), deload=dl.mean(), false_dl=fd.mean())
            print(f"  {key:22s} gain {g.mean()*100:6.2f}%  Δ {diff.mean()*100:+.2f} ± {se*100:.2f} pp  "
                  f"miss {m.mean()*100:4.1f}%  deload wks {dl.mean():4.1f}  false {fd.mean():.2f}", flush=True)
    return res


if __name__ == "__main__" and sys.argv[1] == "sweep":
    allres = {}
    with Pool(2) as pool:
        for mode in ("Normal", "Hardcore"):
            allres[mode] = sweep(mode, range(40), pool)
    json.dump(allres, open("results_sweep.json", "w"), indent=1, default=float)


# ---------------------------------------------------------------------------
# Final evaluation: v1.0 literal vs v1.1 tuned, all scenarios, 200 seeds
# ---------------------------------------------------------------------------
V11 = {
    "Normal": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.01, floor_offset=-1, rho_thr=-0.05, sched_every=999),
    "Hardcore": dict(V11_FIXES, plateau_w=8, plateau_thr=-0.01, floor_offset=0, rho_thr=-0.03),
}

if __name__ == "__main__" and sys.argv[1] == "final":
    final = {}
    with Pool(2) as pool:
        for ver in ("v1.0", "v1.1"):
            for mode in ("Normal", "Hardcore"):
                prm = V10 if ver == "v1.0" else V11[mode]
                for sc in sim.SCENARIOS:
                    a = evaluate(sc, mode, prm, range(200), pool)
                    final[f"{ver}|{mode}|{sc}"] = a
                    print(f"{ver} {mode:8s} {sc} gain {a['gain']*100:5.2f}±{a['gain_sd']*100:.2f}  prim {a['gain_primary']*100:5.2f}  "
                          f"press {a['gain_press']*100:5.2f} squat {a['gain_squat']*100:5.2f}  miss {a['miss_rate']*100:4.1f}%  "
                          f"incr/ex {a['increases']:.1f}  resets/ex {a['resets']:.2f}  gDL {a['global_deloads']:.1f} sDL {a['sched_deloads']:.1f} "
                          f"relload {a['rel_load']*100:.1f}%  falseDL {a['false_deloads']:.2f}  track {a['track_err']*100:.1f}%  g_err {a['g_err']*100:.2f}%/wk  "
                          f"bridge {a['bridge_len']:.1f}  b_err {a['b_err']:.2f}  fatigue {a['mean_fatigue']*100:.1f}%  collapse {a['collapse']:.2f}  load {a['load_change']*100:+.1f}%", flush=True)
    json.dump(final, open("results_final.json", "w"), indent=1)
