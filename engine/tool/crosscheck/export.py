"""Export random training histories with the Python reference's outputs.

The Dart engine replays each history and must match (engine/test/
crosscheck_test.dart). The reference is reference/sim.py's Algo with the
app's spec adaptations, see spec_reference.py.

Usage (from the repo root):
    .venv/bin/python -I engine/tool/crosscheck/export.py reference engine/test/fixtures
"""
import gzip
import json
import os
import sys

sys.path.insert(0, os.path.abspath(sys.argv[1]))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import spec_reference as R  # noqa: E402
from sim import EX  # noqa: E402

# Engine ids in program order (engine/lib/src/program.dart).
CABLE = {"Cable lateral raise": "cable_lateral_raise", "Rear delt cable fly": "rear_delt_cable_fly"}

if __name__ == "__main__":
    out_dir = sys.argv[2]
    for old in os.listdir(out_dir):
        if old.startswith("crosscheck_") and old.endswith(".json.gz"):
            os.remove(os.path.join(out_dir, old))
    wide = {i: (15, 20) for i, e in enumerate(EX) if e[0] in CABLE}
    runs = [("A", "Normal", 1, None), ("B", "Normal", 2, None), ("C", "Normal", 3, None),
            ("D", "Normal", 4, None), ("E", "Normal", 5, None), ("A", "Hardcore", 6, None),
            ("C", "Hardcore", 7, None), ("E", "Hardcore", 8, None),
            ("A", "Normal", 9, wide), ("C", "Hardcore", 10, wide)]
    for scen, mode, seed, ranges in runs:
        data, _, _ = R.run_traced(scen, mode, seed, 52, ranges, carry_floor=True)
        data["rep_ranges"] = {CABLE[EX[i][0]]: {"targetMax": a, "cap": b} for i, (a, b) in (ranges or {}).items()}
        tag = "_reprange" if ranges else ""
        path = os.path.join(out_dir, f"crosscheck_{scen}_{mode.lower()}_{seed}{tag}.json.gz")
        with gzip.open(path, "wt") as f:
            json.dump(data, f)
        n_ex = sum(len(s["exercises"]) for s in data["sessions"])
        print(f"{os.path.basename(path)}: {n_ex} exercise-sessions, deloads at weeks {data['deload_weeks']}")
