import argparse
from datetime import datetime
from pathlib import Path
import subprocess

def main() -> None:
    parser = argparse.ArgumentParser(description="Analyze, elaborate, and simulate VHDL with GHDL.")
    parser.add_argument("rtl", help="RTL filename inside rtl/ (e.g. adder_subtractor.vhd)")
    parser.add_argument("tb", help="Testbench filename inside tb/ (e.g. add_sub_TB.vhd)")
    parser.add_argument("top", help="Top-level entity name to elaborate and run")
    parser.add_argument("--std", default="--std=08", help="VHDL standard flag (default: --std=08)")
    parser.add_argument("--stop-time", default="1us", help="Simulation stop time (default: 1us)")
    parser.add_argument("--no-gui", action="store_true", help="Skip launching GTKWave after simulation")
    parser.add_argument("--uvvm", action="store_true", help="Link against precompiled uvvm_util")
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parent.parent
    rtl_path = repo_root / "rtl" / args.rtl
    tb_path = repo_root / "tb" / args.tb

    for path in (rtl_path, tb_path):
        if not path.is_file():
            parser.error(f"File not found: {path}")

    uvvm_dir = repo_root / "lib" / "uvvm_compiled"
    uvvm_flags = []
    if args.uvvm:
        if not (uvvm_dir / "uvvm_util-obj08.cf").is_file():
            parser.error("uvvm_util not compiled. Run: python scripts/compile_uvvm.py")
        uvvm_flags = [f"-P{uvvm_dir}"]

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    run_dir = repo_root / "runs" / f"{args.top}_{timestamp}"
    run_dir.mkdir(parents=True, exist_ok=True)

    rtl_files = sorted(str(p) for p in (repo_root / "rtl").rglob("*.vhd"))
    wave_file = "wave.ghw"
    common = [args.std, "-fsynopsys", "-frelaxed", f"--workdir={run_dir}", *uvvm_flags]

    commands = [
        ["ghdl", "-i", *common, *rtl_files, str(tb_path)],
        ["ghdl", "-m", *common, args.top],
        ["ghdl", "-r", *common, args.top,
         f"--wave={wave_file}", f"--stop-time={args.stop_time}"],
    ]

    for cmd in commands:
        subprocess.run(cmd, cwd=run_dir, check=True)

    print(f"Outputs saved to: {run_dir}")

    if not args.no_gui:
        subprocess.run(["gtkwave", wave_file], cwd=run_dir, check=True)

if __name__ == "__main__":
    main()