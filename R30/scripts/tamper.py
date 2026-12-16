"""Corrupt copies in memory. Each mismatch must be rejected. Does not run Lean."""
import json
from archive import payload, verify


def trial(data,name,key,transform,match,full=False):
    bad = data.copy()
    bad[key] = transform(bad[key])
    if bad[key]==data[key]:
        raise ValueError("mutation did not change data")
    try:
        verify(bad,full)
    except ValueError as exc:
        if match not in str(exc):
            raise
        print(name, "rejected", str(exc))
        return
    raise ValueError(name+" accepted")


def main():
    good = payload()
    verify(good,True)
    def record(fn):
        def change(raw):
            j = json.loads(raw)
            fn(j)
            return json.dumps(j).encode()
        return change
    v = "logs/verification.json"
    trial(good,"sole parent",v,record(lambda j:j.update(parent="0"*40)),"bindings")
    trial(good,"cardinality","lean/TwoPositions30.lean",
          lambda b:b.replace(b"card=2",b"card=3"),"input key")
    trial(good,"old object",v,record(lambda j:j["historical_project_objects"]["TwoEnds27"].update(object="0"*64)),
          "input key")
    trial(good,"slot",v,record(lambda j:j["new_modules"][0].update(limit_bytes=1)),"invalid build")
    trial(good,"proof output","logs/audit.txt",lambda b:b.replace(b"Quot.sound",b"OTHER",1),"compiler output")
    trial(good,"arithmetic","evidence/controls.json",
          record(lambda j:j["prefix"].update(strict_failures_below_budget=0)),"controls differ",True)
    print("All six in-memory mutations rejected. Lean processes=0.")


if __name__=="__main__":
    main()
