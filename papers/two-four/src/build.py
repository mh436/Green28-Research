"""Typeset a local copy of the article. Only the previously built figure is needed."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

def main():
    cmd = argparse.ArgumentParser(description=__doc__)
    cmd.add_argument("--engine", choices=["tectonic", "xelatex"], default="tectonic")
    cmd.add_argument("--offline", action="store_true", help="Use Tectonic's local bundle cache only.")
    args = cmd.parse_args()
    here = Path(__file__).resolve().parent
    program = shutil.which(args.engine)
    if not program:
        cmd.error(f"Install {args.engine} or choose --engine xelatex.")
    files = ["paper.tex", "intro.tex", "setting.tex", "projection.tex", "main-proof.tex",
             "degree.tex", "prefix.tex", "deviation.tex", "extensions.tex",
             "verification.tex", "references.tex", "beyond.tex", "spacing.tex", "chinese.tex", "shift.pdf"]
    with tempfile.TemporaryDirectory(prefix="typeset-", dir=here) as tmp:
        temp = Path(tmp)
        for name in files:
            shutil.copyfile(here / name, temp / name)
        if os.name == "nt":
            fonts = Path(os.environ.get("WINDIR", "C:/Windows")) / "Fonts"
            if all((fonts / f).is_file() for f in ("Deng.ttf", "Dengb.ttf")):
                for f in ("Deng.ttf", "Dengb.ttf"):
                    shutil.copyfile(fonts / f, temp / f)
        if args.engine == "tectonic":
            command = [program, "--keep-logs"]
            if args.offline:
                command.append("--only-cached")
            subprocess.run(command+["paper.tex"], cwd=temp, check=True)
        else:
            for _ in range(3):
                subprocess.run([program, "-halt-on-error", "-no-shell-escape",
                                "-interaction=nonstopmode", "paper.tex"], cwd=temp, check=True)
        log = (temp / "paper.log").read_text(encoding="utf-8", errors="replace")
        for marker in ("Overfull", "Missing character", "undefined references",
                       "undefined citations", "multiply defined"):
            if marker in log:
                print("Inspect layout or references:",marker)
        shutil.copyfile(temp / "paper.pdf", here / "paper.pdf")
    print("PDF written to",here / "paper.pdf")

if __name__=="__main__":
    main()
