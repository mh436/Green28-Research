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
            ("inner product","lean/Gram38.lean","D.support","R.support"),
            ("mixed assumption","lean/Round38.lean","digit q","digit r"),
            ("general interface","lean/Mixed38.lean","LinearBit","Wide"),
            ("reflection control","evidence/inner_product.json","13122","13123"),
            ("gap","lean/Fourth38.lean","n+2","n+1"),
            ("count","lean/Mass38.lean","2*number","3*number"),
            ("negative control","evidence/Rejected38.lean.txt","d+h","d-h"),
            ("row 5","lean/Catalogue38.lean","row05","row04"),
            ("type output","logs/audit.txt","Green28R38.binary05","Modified"),
            ("axiom output","logs/audit.txt","Quot.sound","Unknown"),
            ("initial proof","evidence/first-read.json","CubicTables34","unknown"),
            ("public catalogue","evidence/source.json","row04","row06"),
            ("second frontier","evidence/second.json","6231","6232")]:
        bad(name,path,cover[path].replace(old.encode(),new.encode(),1))
    key = "evidence/controls.json"
    stats = json.loads(cover[key])
    stats["rows"]["5"]["count"] += 1
    bad("exact controls",key,json.dumps(stats).encode(),True)
    return checked


if __name__=="__main__":
    rows = mutations()
    print(json.dumps(rows,indent=2))
