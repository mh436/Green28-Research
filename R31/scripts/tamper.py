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
    trial(good,"cardinality","lean/Sizes31.lean",
          lambda b:b.replace(b"11",b"10"),"input key")
    trial(good,"old object",v,record(lambda j:j["historical_project_objects"]["Strict29"].update(object="0"*64)),
          "input key")
    trial(good,"slot",v,record(lambda j:j["new_modules"][0].update(limit_bytes=1)),"invalid build")
    trial(good,"proof output","logs/audit.txt",lambda b:b.replace(b"Quot.sound",b"OTHER",1),"compiler output")
    trial(good,"arithmetic","evidence/controls.json",
          record(lambda j:j.update(changed_letters_rejected=0)),"controls differ",True)
    trial(good,"reviewer table","evidence/reviewer/full19.json",lambda b:b+b" ","reviewer bytes")
    trial(good,"rank search","scripts/ranks.c",lambda b:b+b" ","rank source")
    trial(good,"missing size","evidence/coverage.json",record(lambda j:j["cases"].pop()),"target coverage")
    trial(good,"pattern","evidence/patterns.json",record(lambda j:j["links"][0].update(pattern=99)),"generated content",True)
    print("All ten in-memory mutations rejected. Lean processes=0.")


if __name__=="__main__":
    main()
