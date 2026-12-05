"""Transcribe precisely the R02 cases used in the fourth-layer gap reduction."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import sys
import tempfile
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
PIN = "9f37875d6e275b5a5dd970e5be64353942170b23"
CERT = "26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4"
WITNESS = "79c3585ac9783a13d4a765ee00045651f635e2e71c174a68348fb1496b44bb3e"
APPENDIX = "9ce2e16151909010f67998b8e038263e0a3cdd08c1cd6063911da89bd494e0bb"
SPLITS = [(m, 28-m) for m in range(5, 13)] + [(m, 23-m) for m in range(5, 11)]


def digest(data):
    return sha256(data).hexdigest()


def write(path, content):
    path.write_bytes(content.encode("utf-8"))


def generate(base, out, only=None):
    sys.path.insert(0, str(base / "R06/scripts"))
    from resolution_proofs import emit
    from leaf_proofs import profile
    from certificate_data import seq
    bundle = base / "R02/evidence/finite32-certificates.zip"
    evidence = (ROOT / "review/Green28-R10-gap-witnesses.json").read_bytes()
    if digest(bundle.read_bytes()) != CERT or digest(evidence) != WITNESS:
        raise ValueError("Certificate or supplied witness digest mismatch")
    document = json.loads(evidence)
    if document["certificate_sha256"] != CERT:
        raise ValueError("Witnesses do not refer to the original archive")
    index = {tuple(pair["degrees"]): pair for case in document["cases"].values()
             for pair in case["degree_pairs"]}
    if set(index) != set(SPLITS):
        raise ValueError("Wrong degree coverage")
    if only is not None and only not in index:
        raise ValueError("Unknown split")
    out.mkdir(parents=True, exist_ok=True)
    records = []
    with ZipFile(bundle) as archive, tempfile.TemporaryDirectory(prefix="green28-rup-") as spool:
        for m, n in ([only] if only is not None else SPLITS):
            src = index[m, n]
            ident = f"{m:02}x{n:02}"
            stem = f"{m:02}-{n:02}"
            raw_words = archive.read(stem + ".json")
            raw_rup = archive.read(stem + ".lrat")
            if (digest(raw_words), digest(raw_rup)) != (src["profile_json_sha256"], src["lrat_sha256"]):
                raise ValueError(f"Original data differs for {stem}")
            words = json.loads(raw_words)
            witnesses = src["witnesses"]
            holes = [13, 14] if m+n == 28 else [11]
            original_holes = range(13, 16) if m+n == 28 else range(11, 13)
            if len(words) != len(witnesses):
                raise ValueError(f"Word count differs for {stem}")
            chosen = []
            diagonals = Counter()
            for i, (words_i, witness) in enumerate(zip(words, witnesses)):
                ix, a, b, h = witness
                short, long = words_i
                if not (len(short) == m+1 and len(long) == n+1 and ix == i and 0 <= a <= m and
                        0 <= b <= n and a+b == h and h in holes and short[a] in "1f" and long[b] in "1f"):
                    raise ValueError(f"Invalid witness for {stem}, word {i}")
                chosen.append(f"({a},{b})")
                occupied = [t for t in original_holes
                            if any(short[j] != "0" and long[t-j] != "0"
                                   for j in range(max(0, t-n), min(m, t)+1))]
                diagonals[",".join(map(str, occupied))] += 1
            row = emit(base, archive, m, n, Path(spool))
            if row["rup_additions"] != src["original_rup_additions"] or row["profiles"] != len(words):
                raise ValueError(f"Certificate inventory differs for {stem}")
            original = "Pair" + ident
            pair = "Rup" + ident
            # Separate definitions retain the exact original profile list while keeping
            # the elaborator from expanding up to 88 nested word literals at once.
            word_defs = [f"private def w{i} : Profile := {profile(word)}" for i, word in enumerate(words)]
            word_defs.append("def words : List Profile := " + seq(f"w{i}" for i in range(len(words))))
            numeric = (Path(spool) / (original + ".lean")).read_text(encoding="utf-8")
            signature = f"specification {m} {n} " + seq(profile(w) for w in words)
            if numeric.count(signature) != 2:
                raise ValueError("Unexpected published certificate generator output")
            numeric = numeric.replace(signature, f"specification {m} {n} words")
            numeric = numeric.replace("theorem decoded :", "\n\n".join(word_defs) + "\n\ntheorem decoded :")
            numeric = numeric.replace("namespace Green28R06." + original, "open Green28R06\n\nnamespace Green28R10." + pair)
            numeric = numeric.replace("end Green28R06." + original, "end Green28R10." + pair)
            write(out / (pair + ".lean"), numeric)
            row["module"] = pair
            gap = "Gap" + ident
            body = [
                f"import {pair}\nimport GapWords",
                "set_option maxRecDepth 100000\nset_option maxHeartbeats 0",
                "open Green28 Green28R06",
                f"namespace Green28R10.{gap}",
                f"abbrev words : List Profile := {pair}.words",
                "def witnesses : List (ℕ × ℕ) :=\n  " + seq(chosen),
                "theorem checked_hits : allHits " + seq(holes) + " words witnesses = true := rfl",
                f"theorem solves : GapSolves {m} {n} {seq(holes)} := by\n"
                "  intro A B c da db zero\n"
                f"  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) {pair}.covered",
                f"end Green28R10.{gap}", ""]
            write(out / (gap + ".lean"), "\n\n".join(body))
            records.append(dict(row, zero_indices=holes, occupied_forbidden_diagonals=dict(sorted(diagonals.items())),
                                profile_sha256=digest(raw_words),
                                lrat_sha256=digest(raw_rup), numeric_source_sha256=digest((out / (pair+".lean")).read_bytes()),
                                real_source_sha256=digest((out / (gap+".lean")).read_bytes())))
    return records


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--baseline", required=True, type=Path)
    cli.add_argument("--out", type=Path, default=ROOT / "generated")
    cli.add_argument("--pair", nargs=2, type=int)
    args = cli.parse_args()
    rows = generate(args.baseline.resolve(), args.out, tuple(args.pair) if args.pair else None)
    print(len(rows), "degree splits;", sum(r["rup_additions"] for r in rows), "RUP additions;",
          sum(r["profiles"] for r in rows), "witnesses")
