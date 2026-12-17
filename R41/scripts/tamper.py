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
            ("shift","lean/Real41.lean","down A","down B"),
            ("cofactor","lean/Final41.lean","g.s<4","g.s<3"),
            ("constant","lean/Rows41.lean","t.l*x.v","t.k*x.v"),
            ("gap","lean/Deviation41.lean","j≠2","j≠3"),
            ("defect","lean/Gram41.lean","loss t j","loss t 1"),
            ("negative control","evidence/Rejected41.lean.txt","3≤p","2≤p"),
            ("type output","logs/audit.txt","Green28R41.necessary","Modified"),
            ("axiom output","logs/audit.txt","Quot.sound","Unknown"),
            ("initial proof","evidence/first-read.md","2p","3p")]:
        bad(name,path,cover[path].replace(old.encode(),new.encode(),1))
    key = "evidence/controls.json"
    stats = json.loads(cover[key])
    stats["gaps"] += 1
    bad("exact controls",key,json.dumps(stats).encode(),True)
    return checked


if __name__=="__main__":
    rows = mutations()
    print(json.dumps(rows,indent=2))
