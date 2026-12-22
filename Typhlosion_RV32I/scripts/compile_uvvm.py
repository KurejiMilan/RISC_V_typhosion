import argparse
import subprocess
import sys
from pathlib import Path

# Exact order from UVVM_Light/script/compile.do
UTIL_ORDER = [
    "types_pkg",
    "adaptations_pkg",
    "string_methods_pkg",
    "protected_types_pkg",
    "global_signals_and_shared_variables_pkg",
    "hierarchy_linked_list_pkg",
    "alert_hierarchy_pkg",
    "license_pkg",
    "methods_pkg",
    "bfm_common_pkg",
    "generic_queue_pkg",
    "data_queue_pkg",
    "data_fifo_pkg",
    "data_stack_pkg",
    "dummy_rand_extension_pkg",
    "rand_pkg",
    "dummy_func_cov_extension_pkg",
    "association_list_pkg",
    "func_cov_pkg",
    "uvvm_util_context",
]

def main() -> None:
    ap = argparse.ArgumentParser(description="Compile UVVM Light into library uvvm_util with GHDL")
    ap.add_argument("--std", default="--std=08")
    ap.add_argument("--clean", action="store_true", help="delete old .cf files first")
    ap.add_argument("--bfm", action="store_true", help="also compile src_bfm/*.vhd")
    args = ap.parse_args()

    root = Path(__file__).resolve().parent.parent
    uvvm = root / "lib" / "UVVM_Light"
    util = uvvm / "src_util"
    bfm = uvvm / "src_bfm"
    out = root / "lib" / "uvvm_compiled"

    files = [util / f"{n}.vhd" for n in UTIL_ORDER]
    missing = [f.name for f in files if not f.is_file()]
    if missing:
        sys.exit(f"Missing in {util}: {missing}\nUVVM_Light version differs from compile.do you showed me.")

    if args.bfm:
        files += sorted(bfm.glob("*.vhd"))   # non-recursive, like compile.do's glob

    out.mkdir(parents=True, exist_ok=True)
    if args.clean:
        for f in out.glob("*.cf"):
            f.unlink()

    for f in files:
        cmd = ["ghdl", "-a", args.std, "-frelaxed", "-fsynopsys",
               "--work=uvvm_util", f"--workdir={out}", str(f)]
        print(f"[{f.name}]")
        subprocess.run(cmd, check=True)

    print(f"\nuvvm_util compiled into: {out}")

if __name__ == "__main__":
    main()