"""Replay all four rounds in a fresh project build and audit the transitive axioms."""
from graphlib import TopologicalSorter
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2]
R04 = ROOT / "R04" / "lean"
spec = spec_from_file_location("r03_replay", ROOT / "R03" / "repro" / "check_lean.py")
replay = module_from_spec(spec)
spec.loader.exec_module(replay)


def main():
    files = sorted(R04.glob("*.lean"))
    sources = {f.stem: f.read_text(encoding="utf8") for f in files if not f.stem.endswith("Audit")}
    if not sources:
        raise RuntimeError("Missing R04 sources")
    graph = {name: [module for module in re.findall(r"^import (\S+)$", source, re.MULTILINE)
                    if module in sources] for name, source in sources.items()}
    replay.LAYERS.append((R04, list(TopologicalSorter(graph).static_order())))
    audits = [f for f in files if f.stem.endswith("Audit")]
    names = [name for f in audits for name in re.findall(r"^#print axioms (\S+)$",
                                                          f.read_text(encoding="utf8"), re.MULTILINE)]
    if len(names) != len(set(names)) or not {
        "Green28R04.second_layer_two_blocks_either", "Green28R04.second_layer_transfer_either",
        "Green28R04.eighteen_ten", "Green28R04.band_sparse_two_blocks_either",
        "Green28R04.unequal_width_two", "Green28R04.central_finite",
        "Green28R04.band_central_finite_seven"
    }.issubset(names):
        raise ValueError("Incomplete or repeated R04 principal axiom queries")
    replay.AUDITS.extend(audits)

    def log(message, *extra, **kwargs):
        # Keep the original verifier and its diagnostics; the old summary named three rounds.
        print(str(message).replace("across three rounds", "across four rounds"), *extra, **kwargs)

    replay.print = log
    replay.main()
    print(f"{len(names)} distinct R04 declarations including auxiliary lemmas.")


if __name__ == "__main__":
    main()
