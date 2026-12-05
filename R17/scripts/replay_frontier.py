"""Replay the cap-17 metric enumeration and optionally record its portable summaries."""
import argparse
import gzip
import json

from check import ROOT, require, save
from frontier import encode, enumerate_tables


def replay(record=False):
    cert = json.loads(gzip.decompress((ROOT/"evidence/frontier17.json.gz").read_bytes()))
    actual, replayed = enumerate_tables(ROOT/"baseline/R16", cert)
    require(encode(replayed)==encode(cert),"Exact terminal evidence differs from the transcript")
    expected=json.loads((ROOT/"evidence/frontier-summary.json").read_bytes())
    require(json.loads(json.dumps(actual))==expected,"Flag or integer-sum tables differ")
    report={"python":"standard library","solver_calls":0,"factor_sizes":len(actual["sizes"]),
            "terminal_systems":len(replayed),"realizable_signed_tables":len(actual["tables"]),
            "summary_matches":True}
    if record:save(ROOT/"logs/frontier-replay.json",report)
    print(json.dumps(report,sort_keys=True))


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--record",action="store_true")
    replay(p.parse_args().record)
