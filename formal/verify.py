"""Clean build, dependency audit and kernel replay for the scoped Lean proofs."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
CONFIG = ("lean-toolchain", "lakefile.toml", "lake-manifest.json", "Audit.lean.in")
MUST_HAVE = set("""Sun.Examples.four_rows Sun.Resultant.corrected_test
Sun.Resultant.mod_five_counterexample Sun.Short.sieve_le_prime
Sun.Short.finite_sieve Sun.Short.Prefix.unique_split Sun.Short.Factorials.words_factorial
Sun.Short.Exponents.uniform_transfer Sun.Short.Exponents.endpoints_385
Sun.Transfer.three_percent Sun.Chain.Plan.recurrence Sun.Chain.Plan.branching
Sun.Chain.Plan.continuation Sun.Chain.Plan.adaptive Sun.Chain.linked_rows
Sun.Chain.Plan.Data.reduce_to_counts Sun.Chain.Plan.Data.linked_from_counts
Sun.Chain.Obstruction.divisor_bound Sun.Endpoint.weight_bound Sun.Endpoint.linked_from_discrepancy
Sun.Short.all_four_pointwise Sun.Short.sieve_prime Sun.Short.mass_eq_divisorSum
Sun.Short.roughness_exact Sun.Short.truncation_forces_square Sun.Short.Grid.cell_enclosure
Sun.Support.frequency_window Sun.Support.omitted_term
Sun.Chain.Population.dyadic_lower Sun.Chain.Plan.population_lower
Sun.Chain.Plan.Data.population_bound_at Sun.Chain.Conductor.costs
Sun.Chain.Scales.graph_scale Sun.Chain.Scales.missing_uniform Sun.Chain.Scales.retained
Sun.Chain.Scales.tenth_root Sun.Chain.Scales.square_paths Sun.Chain.Scales.eventual_saving
Sun.Chain.Bridge.shift_count Sun.Chain.Bridge.budget_one
Sun.Chain.Bridge.single_to_infinite Sun.Chain.Bridge.linked_chains
Sun.Chain.Bridge.interval_to_supply Sun.Chain.Bridge.mixed_from_intervals
Sun.Chain.Bridge.linked_from_intervals Sun.Chain.Bridge.menu_from_intervals
Sun.Compare.Cut.ordered Sun.Compare.weight_expand Sun.Compare.decompose
Sun.Compare.comparison Sun.Compare.signed_identity Sun.Compare.linked_from_forms
Sun.Compare.count_with_tail Sun.Compare.meanSquare_of_gram
Sun.Compare.meanSquare_of_repetitions Sun.Compare.stageOfBlocks_estimates
Sun.Determinant.reduction Sun.Determinant.representative Sun.Determinant.largePair_iff
Sun.Determinant.local_density Sun.Determinant.local_bounds Sun.Determinant.semiprime_bound
Sun.Determinant.linear_density Sun.Determinant.charge_bound
Sun.Progression.root_mean Sun.Progression.weighted_bound Sun.Progression.average_bound
Sun.Progression.progression_error Sun.Progression.linear Sun.Chain.Analytic.Comparisons.full
Sun.Chain.Analytic.Tests.control Sun.Chain.Analytic.linked_from_local_tests""".split())

def require(ok, reason):
    if not ok:
        raise SystemExit(reason)

def run(path, *args):
    print("Running", *args, flush=True)
    env = dict(os.environ)
    for name in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "LEAN_OPTS"):
        env.pop(name, None)
    env["LEAN_NUM_THREADS"] = "1" if "leanchecker" in args else "2"
    res = subprocess.run(args, cwd=path, env=env, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, text=True, encoding="utf-8")
    if res.returncode:
        raise SystemExit(f"{args} failed with exit {res.returncode}\n{res.stdout}")
    return res.stdout

def main():
    for name in ("lean", "lake"):
        require(shutil.which(name) is not None, f"{name} not found on PATH")
    sources = sorted((ROOT/"Sun").rglob("*.lean"), key=lambda x: x.name)
    modules = [p.relative_to(ROOT).with_suffix("").as_posix().replace("/", ".") for p in sources]
    require(len(modules) > 0, "Empty formal library")
    require(all(re.fullmatch(r"Sun\.[A-Za-z0-9_]+", m) for m in modules), "Unexpected module name")
    require(not json.loads((ROOT/"lake-manifest.json").read_text(encoding="utf8"))["packages"],"Unexpected packages")
    version = (ROOT/"lean-toolchain").read_text().strip().split(":v")[-1]
    lines = ["Sun mathematical library · checked scope only",
             "Neither paper's analytic main theorem is formalized in full.",
             "Toolchain " + version, "New project axioms allowed: none.",
             "Foundation allowlist: propext, Classical.choice, Quot.sound.", ""]
    with tempfile.TemporaryDirectory(prefix="sun-lean-") as tmp:
        work = Path(tmp)
        (work/"Sun").mkdir()
        for source in [ROOT/f for f in CONFIG] + sources:
            raw = source.read_bytes().replace(b"\r\n",b"\n")
            name = source.relative_to(ROOT)
            if source in sources:
                blocked = re.search(rb'\b(?:admit|sorry|sorryAx|axiom|native_decide|implemented_by|unsafe|extern|run_tac|ofReduceBool|ofReduceNat)\b',raw)
                require(blocked is None, f"Prohibited token in {name}: {blocked}")
            (work/name).write_bytes(raw)
            lines.append(hashlib.sha256(raw).hexdigest()+"  "+name.as_posix())
        tool = run(work,"lean","--version")
        require(f"version {version}," in tool, "Expected Lean "+version+"; got "+tool)
        build = run(work,"lake","--wfail","build")
        require("warning:" not in build.lower(),"Unexpected warning\n"+build)
        print(build.strip(),flush=True)
        for m in modules:
            require((work/".lake/build/lib/lean"/(m.replace(".","/")+".olean")).is_file(),m+" not built")
        audit = (work/"Audit.lean.in").read_text(encoding="utf8")
        (work/"Audit.lean").write_text(audit.replace("-- IMPORTS","\n".join("import "+m for m in modules)),encoding="utf8")
        output = run(work,"lake","env","lean","-DwarningAsError=true","Audit.lean")
        rows = output.splitlines()
        modrows = sorted(s for s in rows if s.startswith("MODULE "))
        found = {s.split()[1] for s in modrows}
        require(found==set(modules), "Missing or extra module in dependency audit\n"+output)
        thms = sorted(s for s in rows if s.startswith("THEOREM "))
        names = {s.split()[1] for s in thms}
        require(MUST_HAVE <= names, "Missing checked theorems: "+str(MUST_HAVE-names))
        for s in modrows: print(s,flush=True)
        for m in modules:
            replay = run(work,"lake","env","leanchecker","--verbose",m)
            require(re.search(r'\breplaying '+re.escape(m)+r'\b',replay,re.I) is not None, "Missing replay "+m+"\n"+replay)
        lines.extend(["", "Clean build, dependency audit and Lean kernel replay passed.",
                      f"{len(modrows)} modules and {len(names)} named theorem declarations.",
                      "Some declarations are auxiliary results or generated equations.",
                      "",*modrows,"",*thms])
    report = "\n".join(lines)+"\n"
    if sys.argv[1:]==["--record"]:
        (ROOT/"verification.txt").write_text(report,encoding="utf-8",newline="\n")
    elif sys.argv[1:]:
        raise SystemExit("Usage: python verify.py [--record]")
    elif (ROOT/"verification.txt").exists():
        require(report==(ROOT/"verification.txt").read_text(encoding="utf8"),
                "Computed audit differs from the checked-in report. Inspect the diff before recording.")
    print("Verified the scoped results. See README.md for open proof obligations.")

if __name__=="__main__":
    main()
