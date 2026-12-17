"""Negative archive tests in memory. No writes, network, compiler or solver."""
import json
from archive import payload,verify
from check import require


def mutations():
    cover = payload()
    verify(cover,False)
    checked = []

    def bad(name,path,changed,full=False):
        data = dict(cover)
        require(changed != data[path],"unchanged test "+name)
        data[path] = changed
        try:
            verify(data,full)
        except ValueError as error:
            checked.append([name,str(error)])
            return
        raise ValueError("Accepted mutation "+name)

    key = "logs/verification.json"
    for name,field,value in (("parent","parent","0"*40),("parallel","work_threads",2),
                             ("history","historical_modules_recompiled",1)):
        v = json.loads(cover[key])
        v[field] = value
        bad(name,key,json.dumps(v).encode())
    for name,field in (("slot","limit_bytes"),("memory","slot_peak_commit_bytes")):
        v = json.loads(cover[key])
        v["new_modules"][0][field] = 16*2**30
        bad(name,key,json.dumps(v).encode())
    v = json.loads(cover[key])
    v["historical_project_objects"]["Prefix34"]["object"] = "1"*64
    bad("inherited digest",key,json.dumps(v).encode())
    for name,path,old,new in [
            ("shift","lean/Project40.lean","n-y","n+y"),
            ("cofactor","lean/Shape40.lean","digit r","digit q"),
            ("cubic relation","lean/CubicReduction40.lean","m*a+l","m*a-l"),
            ("gap","lean/Read40.lean","j+1","j+2"),
            ("last pre-read","lean/Finish40.lean","6*b.p","5*b.p"),
            ("negative control","evidence/Rejected40.lean.txt","z≤2","z≤1"),
            ("type output","logs/audit.txt","Green28R40.binary_quadratic_bit","Modified"),
            ("axiom output","logs/audit.txt","Quot.sound","Unknown"),
            ("initial proof","evidence/first-read.md","2p","3p")]:
        bad(name,path,cover[path].replace(old.encode(),new.encode(),1))
    key = "evidence/controls.json"
    stats = json.loads(cover[key])
    stats["projected"] += 1
    bad("exact controls",key,json.dumps(stats).encode(),True)
    return checked


if __name__=="__main__":
    rows = mutations()
    print(json.dumps(rows,indent=2))
